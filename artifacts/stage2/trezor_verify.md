# Adversarial verification — trezor-suite.zip (trojanized "Trezor Suite")

Verifier: independent re-derivation against prior analyst's claims. Static only.

## File under test
- `stage2/trezor-suite.zip`  sha256 `5c965649890d39cd889b23287e759e62bfa4fcada54fe2c852645aa0c3dfb9b8`
- Zip: STORE method, single `Trezor Suite.app`, **874 entries** (confirmed via python zipfile).

## VERDICT: PARTIALLY CONFIRMED
The core thesis is correct: this is a malicious **drop-in replacement** — an unsigned, x86_64-only,
non-notarized, integrity-mismatched repack of the Trezor Suite *dev* build, with **no self-contained
seed-grabber / no injected C2 in this captured copy** (injection vector = clean NEGATIVE, independently
reproduced). However the prior report overstated two specifics that I had to correct.

## What I personally verified (CONFIRMED)
1. **Zero code-signature directory entries**: 0 `_CodeSignature/` or `CodeResources` members across all 874 zip entries.
2. **Main executable is unsigned + single-arch x86_64**:
   - `Trezor Suite.app/Contents/MacOS/Trezor Suite`
   - `file` -> `Mach-O 64-bit x86_64 executable` (PIE). LC_CODE_SIGNATURE count = **0** (llvm-objdump --private-headers).
   - links only `@rpath/Electron Framework` + `libSystem` (clean Electron stub).
3. **Bundle identity = .dev variant**: Info.plist `CFBundleIdentifier = io.trezor.TrezorSuite.dev`,
   version 26.3.3; package.json inside asar = `@trezor/suite-desktop-dev`, `main: dist/app.js`.
   Copyright SatoshiLabs. (A genuine *release* would be `io.trezor.TrezorSuite`, universal, Developer-ID
   signed + notarized.)
4. **app.asar integrity hash MISMATCH** (recomputed myself by streaming the 69 MB asar):
   - actual SHA256 = `05ca25705ce7acffc20bbbf74ed4ec9fcd0b9a19307cb08f46e2d73d53b8802b`
   - declared in Info.plist `ElectronAsarIntegrity` = `4c951c21fdcb31a14cb25dc2ed8b6fc2f2c765798ff8854a7621d31e40aef357`
   - => Electron's fuse-based asar integrity check would FAIL on a signed/Gatekept system; only runnable
     because the running stealer pre-clears quarantine + the app is unsigned (integrity not enforced).
5. **Git LFS pointer tell — CONFIRMED and strong.** Every firmware `.bin` AND `bin/tor/tor` are 130-132-byte
   text files of form `version https://git-lfs.github.com/spec/v1 \n oid sha256:... \n size N`.
   Examples: `bin/tor/tor` -> 132 B pointer, real size 9,320,176 (oid 652e30a5...);
   `bin/firmware/t3t1/trezor-t3t1-2.9.1.bin` -> 132 B pointer (real size 1,561,088). ~28 such pointers.
   Proves attacker built from a *source checkout where LFS objects were never pulled* (no `git lfs pull`),
   then electron-packaged on an Intel box. A genuine release ships the real multi-MB blobs.
6. **Injected-payload hunt = NEGATIVE (independently reproduced):**
   - Raw-byte IOC scan of the FULL 69 MB asar: `196.251.107[.]171`, `fewfwfwfwfwf[.]info`,
     `api/reports/upload`, `Dezuboh`, `macos-stealer`, `com.hlpr`, `.agnt`, `user_id=134`, `osascript`,
     `DYLD_INSERT_LIBRARIES`, `dscl .` -> **all 0**.
   - Same IOC set across all **19 Mach-O** binaries -> **all 0**.
   - Parsed asar index = **3703 entries** (matches). dist/ has the expected 30 standard modules;
     `dist/app.js` (1.87 MB) main process scanned: no IOCs. `child_process/execSync/spawnSync` uses are
     legit (`execSync("scutil --get ComputerName")`, Squirrel sudo auto-updater). The single `eval(` is
     the verbatim protobuf.js `inquire()` lazy-require shim, not malware.
   - All external hosts in app.js are legit: `*.trezor.io`, blockbook backends, stellar.org, json-schema.org,
     github. No C2.
   - node_modules top-level packages = exactly Trezor's native deps (blake-hash, openpgp, usb, node-gyp-build,
     node-addon-api, readable-stream, safe-buffer, etc.) — **no foreign package**.
   - entitlements.mac.inherit.plist = standard Electron set (allow-jit, unsigned-exec-mem, dyld-env-vars,
     camera, bluetooth). No login-item/SMLoginItem keys. Helper Info.plists: `LSUIElement=true` is STANDARD
     for Electron helpers (not an IOC); bundle ids are correct `io.trezor.TrezorSuite.dev.helper.*`.
   - Only `killall`/`ditto` string hits in JS are FALSE POSITIVES: `/build/4690...js` is a zxcvbn-style
     password wordlist ("...geordie,killall,tommy123..." / "...ditton,wavefunction..."); stellar-worker.js
     `ditto` is the mime-db entry `application/vnd.eclipse.ditto+json`. No shell commands.

## CORRECTIONS to the prior analysis (why PARTIALLY, not fully, confirmed)
- **WRONG: "every one of the 19 Mach-O files has NO LC_CODE_SIGNATURE."** Two are signed:
  - `Resources/bin/coinjoin/WalletWasabi.WabiSabiClientLibrary` — signed, **vendor** signature,
    Team ID `C3P22XVH2C` (zkSNACKs/Wasabi), identifier `WalletWasabi`. LC_CODE_SIGNATURE present (datasize 295856).
  - `Resources/.../usb/prebuilds/darwin-x64+arm64/node.napi.node` — **FAT/universal** (x86_64+arm64);
    the **arm64 slice IS signed** (ad-hoc, identifier `usb_bindings.node`, sig size 2400). x86_64 slice unsigned.
  These are pre-signed third-party prebuilts copied in verbatim; their signatures are NOT the attacker's and
  do not legitimize the app. Correct statement: 17/19 Mach-O unsigned; the outer SatoshiLabs Developer-ID
  signature + notarization (the thing that matters for Gatekeeper) is entirely absent.
- **IMPRECISE: "x86_64-only".** The repacked Electron app + helpers + framework are indeed x86_64-only and
  unsigned, but the vendored `usb` prebuilt is genuinely universal (x86_64+arm64). Minor, but the blanket
  "x86_64-only" is not literally true of all 19 binaries.
- Everything else in the prior report (hashes, bundle id, LFS tell, clean-asar negative, theft-mechanism
  assessment) is accurate and was reproduced.

## Theft mechanism (validated assessment)
No seed-phrase grabber is embedded in THIS copy. The malice is the substitution itself: the Dezuboh stealer
kills the real signed `/Applications/Trezor Suite.app` and `ditto`-overwrites it with this signature-stripped,
integrity-mismatched clone (quarantine pre-cleared, Gatekeeper bypassed). It becomes a trusted-looking launch
surface for the dropped `.agnt` second stage and/or future operator-served tampered builds. The seed-theft
capability is delivered out-of-band (operator-controlled), not baked into this captured bundle. Conclusion:
genuinely trojanized by replacement; the in-band injected-JS/C2 vector is a clean negative.
