# Handling the Referenced Samples

The macOS binaries and trojanized wallet bundles are not in this repository. They are referenced by
SHA-256 in [samples/README.md](samples/README.md) and [iocs/IOCs.csv](iocs/IOCs.csv) and are
available on MalwareBazaar / VirusTotal. Treat them as live, weaponized macOS malware.

## Rules

1. **Isolated environment only.** Use a disposable analysis VM with no host folder sharing, no
   credentials, no wallets, and no or filtered network. Do not handle samples on a primary
   workstation.
2. **Do not execute.** No `chmod +x`, `open`, double-click, or run. The family defeats Gatekeeper
   via `xattr -c`; a single launch detonates the full chain (password phishing, Keychain / browser /
   wallet theft, wallet-application substitution, persistent RAT).
3. **Prefer static and emulated analysis on Linux.** The Mach-O samples can be fully triaged with
   `llvm-objdump`, the included Python tooling, and Unicorn emulation without a macOS host.
4. **Keep archives encrypted until use.** Password-protected sample archives use the password
   `infected`. Decrypt only inside the isolated VM.
5. **The wallet bundles are the highest-risk artifacts.** The ~390 MB trojanized Ledger Live /
   Trezor Suite applications are functional drainers; they are excluded from this repository.
6. **Keep indicators defanged outside the VM.** Refang a host only inside the sandbox, only to
   retrieve to a file (`curl -o`); never pipe a download to a shell; never open a campaign URL in a
   browser.
7. **Dispose securely.** Delete samples and staged output and tear down the VM snapshot on
   completion.

## Why no binaries are committed

- GitHub's Acceptable Use Policies prohibit hosting active malware; a committed Mach-O risks
  takedown, and git history makes removal difficult.
- A live binary in a clone is an accidental-execution and AV-quarantine hazard.
- Samples are re-retrievable by hash from MalwareBazaar / VirusTotal.
