# Dezuboh (MioLab / "Nova") — C++ data-collection path recovered via emu2.py

Static analysis only. All paths/strings below were recovered by driving the
malware's own `std::filesystem` walking logic under Unicorn (no native
execution). The literals are runtime XOR-decrypted, so they are invisible to
`strings` and only appear during emulation.

## How it was recovered (emu2.py changes)

1. Ported `CCCrypt` + `CCKeyDerivationPBKDF` handlers from emu.py (log
   op/alg/key/iv/ct/pt and PBKDF2 pw/salt/rounds/prf/key).
2. Replaced the directory_iterator / recursive_directory_iterator stubs (which
   previously returned an empty 'end' iterator) with a synthetic in-memory FS
   driver that yields a small, plausible listing per opened directory so the
   walk loops actually iterate. Keyed by the iterator's `__imp_` pointer
   (this[0]) because libc++ copies the iterator (shared_ptr) around.
   - directory_entry layout emulated: path string @+0, cached `file_type`
     byte @+72, cache-state byte @+73 (set so the loop trusts +72 and skips
     `__status`). file_type: regular=1, directory=2.
   - Implemented `path::__filename/__extension/__parent_path/__root_directory`
     (return string_view {rax=ptr, rdx=len}), `operator/`, `relative()`,
     `__status()` (returns dir/file by extension heuristic).
3. Hooked `open`/`fopen`/`stat`/`basic_ifstream` ctor to PRINT the path arg.
4. Added `--swallow` mode (swallow C++ throws) to push past failed file reads.

Run: `python3 -u emu2.py 80000000` → ic ~408k, 35 directories walked,
22 file open/read targets, full browser/wallet/keychain target list below.

---

## THEFT TARGETS (observed path strings)

### Staging / output root
The stealer creates a per-victim staging tree under `/tmp` named with a
32-char token (emulator's synthetic build id `8888...`), then `ditto`-zips it
and POSTs to `/api/reports/upload` (user_id=134, build_tag=Dezuboh):

- `/tmp/<id>/User Name.txt`
- `/tmp/<id>/System Information.txt`           (from `system_profiler ...`)
- `/tmp/<id>/User Password.txt`                (from osascript dialog + dscl authonly loop)
- `/tmp/<id>/Browsers/Chromium/Safe Storage/<Browser> Safe Storage.txt`

### Local intermediate keystore (hidden, in victim HOME)
The stealer keeps a hidden `~/.hlpr/` working dir (same `hlpr` brand as the
`com.hlpr.agent` LaunchAgent / `.agnt` second stage):

- `/Users/victim/.hlpr/.ownrid`   (victim/build id)
- `/Users/victim/.hlpr/.pass`     (captured login password)
- `/Users/victim/.hlpr/.keys/<Browser> Safe Storage.txt`  (per-browser Chromium "Safe Storage" AES key, pulled from Keychain)

### Browsers walked (std::filesystem recursive copy into the staging tree)
Chromium family — for each it walks `Default` + `Profile N` and copies
`Login Data`, `Cookies`, `Web Data`, `Local Extension Settings`, `IndexedDB`,
`Local Storage/leveldb`, plus `Local State` (which holds the encrypted
`os_crypt` key, decrypted with the Keychain "Safe Storage" entry):

- `~/Library/Application Support/Arc/User Data`
- `~/Library/Application Support/BraveSoftware/Brave-Browser`
- `~/Library/Application Support/Google/Chrome` (+ Beta / Canary / Dev / for Testing)
- `~/Library/Application Support/Chromium`
- `~/Library/Application Support/CocCoc/Browser`
- `~/Library/Application Support/Microsoft Edge`
- `~/Library/Application Support/com.operasoftware.Opera`
- `~/Library/Application Support/com.operasoftware.OperaGX`
- `~/Library/Application Support/Vivaldi`
- `~/Library/Application Support/Yandex/YandexBrowser`

Gecko family — walks `<profile>/Profiles` for `key4.db`, `logins.json`,
`cookies.sqlite`, `cert9.db`:

- `~/Library/Application Support/Firefox/Profiles`
- `~/Library/Application Support/librewolf/Profiles`
- `~/Library/Application Support/SeaMonkey/Profiles`
- `~/Library/Application Support/TorBrowser-Data/Browser`
- `~/Library/Application Support/Waterfox/Profiles`
- `~/Library/Application Support/zen/Profiles`

### Browser wallet EXTENSIONS (Chromium "Local Extension Settings/<id>")
The walk descends into specific extension IDs (recursive copy of each
extension's leveldb), confirmed dynamically:

- `nkbihfbeogaeaoehlefnkodbefgpgknn`  — MetaMask
- `fhbohimaelbohpjbbldcngcnapndodjp`  — Binance Wallet
- `hnfanknocfeofbddgcijnmhnfnkdnaad`  — Coinbase Wallet
- `bfnaelmomeimhlpmgjnjophhpkkoljpa`  — Phantom
- `egjidjbpglichdcondbcbdnbeeppgdph`  — Trust Wallet
  (plus the synthetic ids we fed; the real binary enumerates a longer hardcoded list)

### Desktop wallet apps (data dirs, recursive copy)
Targeted under `~/Library/Application Support` (Exodus, Electrum, Coinbase
fed synthetically; real binary also reaches Telegram):

- `~/Library/Application Support/Exodus` (exodus.wallet)
- `~/Library/Application Support/Electrum/wallets`
- `~/Library/Application Support/Coinbase`
- `~/Library/Application Support/Telegram Desktop/tdata`  (Telegram session theft)

### macOS Keychain
- `open("/Users/victim/Library/Keychains/login.keychain-db")`  — read raw and parsed in-process (see 3DES below). Keychain magic `kych` is XOR-built at runtime (`kychu` fragment leaks in strings).

### Apple Notes (fed synthetically; group container walked)
- `~/Library/Group Containers/group.com.apple.notes/NoteStore.sqlite`

---

## What the 3DES `CCCrypt` routine actually does — DEFINITIVE

The CCCrypt routine could not be reached dynamically (it sits behind the
Keychain-file parser, which bails/throws a `runtime_error` because our stubbed
`fread` returns empty data — synthesizing a valid `login.keychain-db` blob was
out of scope). However the parameters are hard-coded as immediates at the call
sites and are unambiguous:

`CCKeyDerivationPBKDF` @ 0x1000372b0:
- algorithm = 2  (`kCCPBKDF2`)
- passwordLen = 24, saltLen = 20 (salt read from offset +68 of the keychain record)
- rounds = 1000
- prf = 1  (`kCCPRFHmacAlgSHA1`)
- derivedKeyLen = 24

`CCCrypt` @ 0x10003733f:
- op  = 1  (`kCCDecrypt`)
- alg = 2  (`kCCAlgorithm3DES`)
- options = 1  (`kCCOptionPKCS7Padding`)  -> CBC mode (no ECB bit)
- key = the 24-byte PBKDF2 output, keyLength = 24  (Triple-DES EDE3)
- output then checked for length == 44 (`cmpq $44, %rax`)

=> **This is the Apple macOS Keychain master/DB-key unwrap algorithm.** The
classic `login.keychain[-db]` format derives a 24-byte 3DES key with
PBKDF2-HMAC-SHA1, 1000 iterations, 20-byte salt, then 3DES-CBC + PKCS7
decrypts the wrapped DB master key (the 44-byte expected blob). With the user
login password (captured earlier via the fake `display dialog` +
`dscl . -authonly` validation loop, saved to `~/.hlpr/.pass`), the stealer
decrypts the Keychain entirely offline/in-process — in particular the
per-browser **"<Browser> Safe Storage"** entries, which are the AES keys used
to decrypt Chromium `Login Data` (saved passwords), `Cookies`, and `Web Data`.
Those recovered Safe Storage keys are written to `~/.hlpr/.keys/*.txt` and
copied into `/tmp/<id>/Browsers/Chromium/Safe Storage/*.txt` for exfil.

So the 3DES routine is NOT generic config crypto — it is the **offline Keychain
decryptor that unlocks the browser password-encryption keys** (and any other
Keychain secrets), enabling cleartext theft of saved browser credentials.

---

## New popen/system commands

NONE beyond the already-known set. The directory-walk path uses C++
`std::filesystem` copy + `ofstream` writes (in-process), not shell commands.
The only popen seen on this path is the existing osascript `filegrabber`
(mkdir + Finder file enumeration) and `system_profiler`/`dscl`. The
wallet-hijack curl/ditto/killall/launchctl/defaults commands are unchanged
from the prior trace (behavior.json).
