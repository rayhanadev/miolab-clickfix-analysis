#!/usr/bin/env bash
#
# check-miolab-clickfix.sh
# ---------------------------------------------------------------------------
# Read-only self-check for the MioLab / "Dezuboh" macOS ClickFix campaign
# (AMOS-class infostealer delivered via a fake Google Meet "troubleshoot audio"
# page + a pasted curl|bash one-liner). It looks for this campaign's on-host
# artifacts and prints what it finds.
#
# SAFETY: this script is STRICTLY READ-ONLY. It does NOT:
#   - make any network connection (no curl/wget/nc/dig/host)
#   - use sudo, write/delete/modify any file, change any setting
#   - execute, chmod, xattr, quarantine, load/unload, or kill anything
#   - run any binary it finds — it only inspects them with `file` / `codesign -d`
# Every command below is an inspection (ls/test/grep/find/stat/codesign -d/
# defaults read/PlistBuddy Print/launchctl list). You can read the whole thing
# before running it. Run it on the Mac you want to check:
#
#     bash check-miolab-clickfix.sh
#
# Exit code: 0 = no strong indicators found, 1 = strong indicator(s) found.
# A "weak" finding alone is informational and still exits 0.
#
# IOCs are from the public reverse-engineering writeup of this campaign.
# ---------------------------------------------------------------------------

set -u

# ---- presentation -----------------------------------------------------------
if [ -t 1 ]; then
  R=$'\033[31m'; Y=$'\033[33m'; G=$'\033[32m'; B=$'\033[1m'; D=$'\033[2m'; N=$'\033[0m'
else
  R=""; Y=""; G=""; B=""; D=""; N=""
fi

STRONG=0
WEAK=0

section() { printf '\n%s== %s ==%s\n' "$B" "$1" "$N"; }
strong()  { STRONG=$((STRONG+1)); printf '%s[!!] %s%s\n' "$R" "$1" "$N"; }
weak()    { WEAK=$((WEAK+1));     printf '%s[? ] %s%s\n' "$Y" "$1" "$N"; }
clean()   { printf '%s[ok] %s%s\n' "$G" "$1" "$N"; }
info()    { printf '%s     %s%s\n' "$D" "$1" "$N"; }

HOME_DIR="${HOME:-$(cd ~ && pwd)}"
USER_NAME="$(id -un 2>/dev/null || echo "${USER:-unknown}")"

printf '%sMioLab / ClickFix read-only self-check%s\n' "$B" "$N"
printf '%suser=%s  home=%s  (no changes will be made, no network calls)%s\n' \
  "$D" "$USER_NAME" "$HOME_DIR" "$N"

# ---- 1. hidden ~/.hlpr keystore --------------------------------------------
section "1. Hidden ~/.hlpr keystore (captured password + harvested keys)"
if [ -d "$HOME_DIR/.hlpr" ]; then
  strong "FOUND directory: $HOME_DIR/.hlpr  — this is the stealer's loot/keystore dir"
  for f in .ownrid .pass .keys; do
    if [ -e "$HOME_DIR/.hlpr/$f" ]; then
      info "contains: ~/.hlpr/$f"
    fi
  done
else
  clean "no ~/.hlpr directory"
fi

# ---- 2. com.hlpr.agent LaunchAgent persistence ------------------------------
section "2. com.hlpr.agent persistence (LaunchAgent / LaunchDaemon)"
PLIST_HITS=0
for p in \
  "$HOME_DIR/Library/LaunchAgents/com.hlpr.agent.plist" \
  "/Library/LaunchAgents/com.hlpr.agent.plist" \
  "/Library/LaunchDaemons/com.hlpr.agent.plist"; do
  if [ -e "$p" ]; then
    strong "FOUND persistence plist: $p"
    PLIST_HITS=$((PLIST_HITS+1))
  fi
done
if command -v launchctl >/dev/null 2>&1; then
  LC="$(launchctl list 2>/dev/null | grep -i 'hlpr' || true)"
  if [ -n "$LC" ]; then
    strong "launchctl lists an 'hlpr' job:"
    printf '%s\n' "$LC" | while IFS= read -r line; do info "$line"; done
    PLIST_HITS=$((PLIST_HITS+1))
  fi
fi
[ "$PLIST_HITS" -eq 0 ] && clean "no com.hlpr.agent LaunchAgent/Daemon and no 'hlpr' launchctl job"

# ---- 3. hidden .agnt second-stage RAT --------------------------------------
section "3. Hidden .agnt second-stage RAT"
if [ -e "$HOME_DIR/.agnt" ]; then
  strong "FOUND: $HOME_DIR/.agnt  — hidden second-stage agent"
  if command -v file >/dev/null 2>&1; then
    info "file: $(file -b "$HOME_DIR/.agnt" 2>/dev/null)"   # inspect only; never run it
  fi
else
  clean "no ~/.agnt"
fi

# ---- 4. trojanized hardware-wallet apps in /Applications -------------------
section "4. Trojanized Ledger / Trezor apps in /Applications"
HAVE_CODESIGN=0; command -v codesign >/dev/null 2>&1 && HAVE_CODESIGN=1
PLISTBUDDY="/usr/libexec/PlistBuddy"
WALLET_HITS=0

# 4a. Ledger: ad-hoc signature or an auto-update feed that isn't ledger.com
for app in "Ledger Live" "Ledger Wallet"; do
  appdir="/Applications/$app.app"
  [ -d "$appdir" ] || continue
  info "inspecting: $appdir"
  if [ "$app" = "Ledger Wallet" ]; then
    weak "'Ledger Wallet.app' present; the trojan masquerades under this name (genuine app is 'Ledger Live')"
    WALLET_HITS=$((WALLET_HITS+1))
  fi
  if [ "$HAVE_CODESIGN" -eq 1 ]; then
    cs="$(codesign -dvvv "$appdir" 2>&1 || true)"   # read-only display of the signature
    if printf '%s' "$cs" | grep -q 'Signature=adhoc'; then
      strong "$app is AD-HOC signed (genuine Ledger Live is Developer-ID signed by Ledger SAS)"
      WALLET_HITS=$((WALLET_HITS+1))
    elif ! printf '%s' "$cs" | grep -q '^Authority='; then
      weak "$app has no Authority chain in its signature — verify it's a genuine signed build"
      WALLET_HITS=$((WALLET_HITS+1))
    fi
  fi
  yml="$appdir/Contents/Resources/app-update.yml"
  if [ -f "$yml" ]; then
    url_line="$(grep -E '^[[:space:]]*url:' "$yml" 2>/dev/null | head -1 || true)"
    if [ -n "$url_line" ] && ! printf '%s' "$url_line" | grep -qi 'ledger\.com'; then
      strong "$app auto-updater repointed away from Ledger: ${url_line# } (in $yml)"
      WALLET_HITS=$((WALLET_HITS+1))
    fi
  fi
done

# 4b. Trezor: the .dev bundle id / unsigned substitution
trez="/Applications/Trezor Suite.app"
if [ -d "$trez" ]; then
  info "inspecting: $trez"
  bid=""
  if [ -x "$PLISTBUDDY" ] && [ -f "$trez/Contents/Info.plist" ]; then
    bid="$("$PLISTBUDDY" -c "Print :CFBundleIdentifier" "$trez/Contents/Info.plist" 2>/dev/null || true)"
  fi
  if [ "$bid" = "io.trezor.TrezorSuite.dev" ]; then
    strong "Trezor Suite has bundle id 'io.trezor.TrezorSuite.dev' — the trojan .dev variant (genuine = io.trezor.TrezorSuite)"
    WALLET_HITS=$((WALLET_HITS+1))
  fi
  if [ "$HAVE_CODESIGN" -eq 1 ]; then
    cs="$(codesign -dvvv "$trez" 2>&1 || true)"
    if printf '%s' "$cs" | grep -q 'Signature=adhoc'; then
      strong "Trezor Suite is AD-HOC signed (genuine is SatoshiLabs Developer-ID + notarized)"
      WALLET_HITS=$((WALLET_HITS+1))
    elif printf '%s' "$cs" | grep -qi 'code object is not signed'; then
      strong "Trezor Suite is UNSIGNED (genuine is SatoshiLabs Developer-ID + notarized)"
      WALLET_HITS=$((WALLET_HITS+1))
    fi
  fi
fi
[ "$WALLET_HITS" -eq 0 ] && clean "no trojanized Ledger/Trezor signals (or apps not installed)"

# ---- 5. malware code-signing identifiers ------------------------------------
section "5. MioLab ad-hoc signing identifiers (macos-stealer-v2 / macos-agent)"
ID_RE='macos-stealer-v2-[0-9a-f]{40}|macos-agent-[0-9a-f]{40}'
ID_HITS=0
if [ "$HAVE_CODESIGN" -eq 1 ]; then
  # check the wallet apps + the hidden .agnt agent (inspection only, never run).
  scan_paths=()
  for c in "/Applications/Ledger Live.app" "/Applications/Ledger Wallet.app" \
           "/Applications/Trezor Suite.app" "$HOME_DIR/.agnt"; do
    [ -e "$c" ] && scan_paths+=("$c")
  done
  for c in "${scan_paths[@]:-}"; do
    [ -n "$c" ] || continue
    cs="$(codesign -dvvv "$c" 2>&1 || true)"
    m="$(printf '%s' "$cs" | grep -oE "$ID_RE" | head -1 || true)"
    if [ -n "$m" ]; then
      strong "code-sign identifier '$m' on: $c"
      ID_HITS=$((ID_HITS+1))
    fi
  done
  [ "$ID_HITS" -eq 0 ] && clean "no macos-stealer-v2 / macos-agent identifier on the inspected paths"
else
  weak "codesign not available — skipped signing-identifier scan"
fi

# ---- 6. stray executable in TMPDIR / per-user temp --------------------------
section "6. Stray Mach-O in \$TMPDIR / /var/folders (where the loader stages the payload)"
TMP_HITS=0
if command -v file >/dev/null 2>&1; then
  search_roots=()
  [ -n "${TMPDIR:-}" ] && [ -d "${TMPDIR:-}" ] && search_roots+=("$TMPDIR")
  for d in /var/folders/*/*/T; do [ -d "$d" ] && search_roots+=("$d"); done
  if [ "${#search_roots[@]}" -gt 0 ]; then
    # regular, user-executable files; inspect (file) only — never run.
    while IFS= read -r f; do
      [ -n "$f" ] || continue
      ftype="$(file -b "$f" 2>/dev/null || true)"
      if printf '%s' "$ftype" | grep -q 'Mach-O'; then
        weak "executable Mach-O staged in temp: $f"
        info "  ($ftype)"
        TMP_HITS=$((TMP_HITS+1))
        [ "$TMP_HITS" -ge 25 ] && { info "  (stopping after 25; rerun with a narrower search if needed)"; break; }
      fi
    done < <(find "${search_roots[@]}" -maxdepth 3 -type f -perm -u+x 2>/dev/null)
  fi
  if [ "$TMP_HITS" -eq 0 ]; then
    clean "no executable Mach-O found in temp dirs"
  else
    info "A Mach-O in TMPDIR may be benign (build output, installers); treat as a lead, not proof."
  fi
else
  weak "'file' not available — skipped temp scan"
fi

# ---- 7. delivery traces in shell history -----------------------------------
section "7. Delivery traces in your shell history"
HIST_HITS=0
DELIVERY_RE='bash -c "\$\(curl|209\.99\.191|196\.251\.107|/troubleshoot|audiotroubleshooting|fewfwfwfwfwf|xattr -c'
for h in "$HOME_DIR/.zsh_history" "$HOME_DIR/.bash_history" "$HOME_DIR/.zhistory" "$HOME_DIR/.sh_history"; do
  [ -f "$h" ] || continue
  m="$(grep -aE "$DELIVERY_RE" "$h" 2>/dev/null || true)"
  if [ -n "$m" ]; then
    strong "history file $h contains delivery-pattern command(s):"
    printf '%s\n' "$m" | sed 's/^/       /' | head -10
    HIST_HITS=$((HIST_HITS+1))
  fi
done
[ "$HIST_HITS" -eq 0 ] && clean "no curl|bash / staging-host / xattr -c delivery pattern in shell history"

# ---- 8. forced Do-Not-Disturb (weak / informational) -----------------------
section "8. Forced Do-Not-Disturb (weak signal — the stealer silences alerts)"
if command -v defaults >/dev/null 2>&1; then
  dnd="$(defaults -currentHost read com.apple.notificationcenterui doNotDisturb 2>/dev/null || true)"
  if [ "$dnd" = "1" ]; then
    weak "Do-Not-Disturb is ON (also set legitimately; meaningful only alongside a strong finding)"
  else
    clean "Do-Not-Disturb not forced via the legacy notificationcenterui key"
  fi
else
  info "defaults not available — skipped DND check"
fi

# ---- summary ----------------------------------------------------------------
section "Summary"
printf 'strong indicators: %s%s%s   weak/informational: %s%s%s\n' \
  "$B" "$STRONG" "$N" "$B" "$WEAK" "$N"
if [ "$STRONG" -gt 0 ]; then
  printf '%s%s\n' "$R$B" "RESULT: strong indicator(s) of the MioLab ClickFix compromise found.$N"
  cat <<'EOF'

What to do now (from a SEPARATE, clean device):
  - Assume your macOS Keychain, all browser passwords/cookies, and any crypto wallets
    are compromised. Treat any seed phrase you ever typed as exposed.
  - Rotate every password and revoke browser / 2FA / SSH / token sessions.
  - Move crypto funds using a known-good device.
  - Reinstall Ledger Live / Trezor Suite from the vendor (delete the /Applications copy).
  - Strongly consider reimaging the affected Mac.
EOF
  exit 1
else
  if [ "$WEAK" -gt 0 ]; then
    printf '%sRESULT: no strong indicators; some weak/informational signals above are worth a look.%s\n' "$Y" "$N"
  else
    printf '%sRESULT: no indicators of this campaign found.%s\n' "$G" "$N"
  fi
  exit 0
fi
