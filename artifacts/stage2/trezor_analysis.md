# Trezor Suite trojanized bundle analysis (`stage2/trezor-suite.zip`)

Static analysis only. Archive is store-compressed; specific entries extracted to `/tmp/tz` via python `zipfile`. Nothing executed.

## 1. Archive layout
- ZIP size: 157,128,705 bytes. Total entries: **874**. Single top-level bundle: **`Trezor Suite.app`** (Electron app).
- `Contents/`:
  - `MacOS/Trezor Suite` (13,076 B) — Electron launcher stub
  - `Info.plist` (4,445 B)
  - `PkgInfo`
  - `Frameworks/` — Electron Framework.framework, Mantle, ReactiveObjC, Squirrel, + 4 Helper `.app`s (GPU/Plugin/Renderer/main)
  - `Resources/app.asar` (69 MB), `app.asar.unpacked/` (usb + blake-hash native addons), `bin/` (bluetooth, coinjoin, firmware, tor)
  - **`_CodeSignature/` directory present but EMPTY (0 files), and there are ZERO `_CodeSignature` entries anywhere in the entire 874-entry archive.**
- Structure otherwise matches a real Electron-packaged Trezor Suite (dev build).

## 2. Main executable — UNSIGNED + single-arch (key tell)
`Contents/MacOS/Trezor Suite`:
- Mach-O 64-bit **x86_64 only** (`MH_MAGIC_64`, single `cffaedfe` slice). Genuine Trezor Suite ships a **universal** (arm64+x86_64) binary.
- Load commands: 15 total. **NO `LC_CODE_SIGNATURE`** load command → completely **unsigned**.
- It is a stock Electron launcher (strings: `_ElectronMain`, `ELECTRON_RUN_AS_NODE`, `@rpath/Electron Framework.framework/Electron Framework`). Not patched with injected code; it's the normal thin stub.

Genuine Trezor Suite is Developer-ID signed and **notarized by SatoshiLabs s.r.o.** Every Mach-O here (main stub, all 4 Helper apps, Electron Framework, Squirrel/ShipIt/Mantle/ReactiveObjC, trezor-bluetooth, WabiSabiClientLibrary) is **x86_64-only and has NO `LC_CODE_SIGNATURE`** — the signature was stripped and the whole app re-packaged unsigned. 19 Mach-O files total; **none foreign** — every one is an expected Electron/Trezor component. No extra/injected dylib or helper binary anywhere.

## 3. Info.plist anomalies
- `CFBundleIdentifier` = **`io.trezor.TrezorSuite.dev`** (release app is `io.trezor.TrezorSuite`; `.dev` = the dev variant — easy to build/repack without the signing identity).
- `LSEnvironment` contains only benign `MallocNanoZone=0`. **No `DYLD_INSERT_LIBRARIES`, no `LSUIElement`, no login-item keys.**
- `ElectronAsarIntegrity` declares expected `Resources/app.asar` SHA256 = `4c951c21fdcb31a14cb25dc2ed8b6fc2f2c765798ff8854a7621d31e40aef357`.
  - **Actual app.asar SHA256 = `05ca25705ce7acffc20bbbf74ed4ec9fcd0b9a19307cb08f46e2d73d53b8802b` → MISMATCH.** Proves the asar/plist do not correspond to an intact official build. (Moot at runtime because the app is unsigned, so the Electron fuse/integrity check is not enforced.)
- `package.json` inside asar: `@trezor/suite-desktop-dev`, version `26.3.3`, `main: dist/app.js` — consistent with the `.dev` bundle id.

## 4. Hunt for injected payload — RESULT: NONE FOUND in JS or binaries
Examined all four required vectors:

(a) **Foreign Mach-O / dylibs / helpers:** none. All 19 Mach-O are stock components.

(b) **Info.plist env/login-item injection:** none (see §3).

(c) **app.asar (Electron JS):** parsed asar header (16-byte prefix + 982,539-byte pickled JSON directory; data base offset 982,555). 3,703 files. Extracted & scanned:
  - **Main process** `dist/app.js` (1.87 MB) — normal webpack UMD wrapper at head, normal webpack runtime + `sourceMappingURL` at tail; **no injected IIFE/appended payload**. All URLs are legit Trezor/vendor hosts (`*.trezor.io`, `connect.trezor.io`, `data.trezor.io`, s3, dropbox oauth). The only `localhost:3000` is the dev server.
  - All other `dist/*.js`: `544.js` = viem ENS offchain-lookup (benign); `939.js` = `ws` WebSocket lib (benign); workers/threads/api-index files all genuine.
  - **205 renderer `build/*.js` chunks**: all network endpoints are legit (WalletConnect relay, Ripple/XRPL, Cardano, evoluhq, 127.0.0.1). No C2.
  - `node_modules` in asar: only `blake-hash, openpgp, usb` + their normal deps — **no foreign package**.
  - File types in asar: svg/png/js/json/wasm/node etc. — **no shell scripts, no `.command`**, one benign `entitlements.mac.inherit.plist` (standard Electron entitlements).
  - **Hard-IOC raw byte scan of the whole 69 MB asar** for `196.251.107[.]171`, `fewfwfwfwfwf[.]info`, `api/reports/upload`, `Dezuboh`, `macos-stealer-v2`, `com.hlpr`, `.agnt` → **0 hits.**
  - Same hard-IOC stream-scan across **all 19 native Mach-O** → **0 hits.**

(d) **postinstall / .command / shell snippets:** none present.

(e) **Code-signature integrity:** entirely absent (no `_CodeSignature/CodeResources` anywhere), and the asar integrity hash mismatches the plist (§3).

### Bonus forensic signature: Git LFS pointer "stubs"
Several large binary assets are **131–132-byte Git LFS pointer files**, not the real binaries:
- `Resources/bin/tor/tor` → `version https://git-lfs.github.com/spec/v1 ... oid sha256:652e30a5...e33 size 9320176`
- `Resources/bin/firmware/.../trezor-*.bin` (all of them) → LFS pointers (e.g. t2t1-2.9.1 `size 1614848`)
- `Resources/bin/devkit/firmware/...` → LFS pointers

This means the bundle was **assembled from a checked-out Trezor Suite source/build tree where Git LFS objects were never pulled** (firmware + tor left as pointers), then Electron-packaged. The attacker rebuilt the app from the repo on an Intel (x86_64) machine and never possessed the SatoshiLabs signing identity — which is exactly why the entire bundle is unsigned and single-arch. (WabiSabiClientLibrary 36 MB and trezor-bluetooth 2 MB were real, so the build wasn't fully LFS-empty — partial checkout.)

## 5. What actually makes it malicious / the theft mechanism
The application **code is genuine, clean Trezor Suite** — there is no seed-phrase-capture or private-key-exfil code injected into the asar or any binary. The malice is **at the deployment / substitution layer**, executed by the Dezuboh stealer (per prior emulation):

1. Stealer kills the real `Trezor Suite` process and `ditto`-extracts THIS bundle into `/Applications`, **overwriting the user's legitimate, Developer-ID-signed Trezor Suite with this unsigned clone**.
2. Because it is delivered by an already-running stealer that has cleared the quarantine bit / Gatekeeper context, the unsigned app launches without the normal "unidentified developer" block.
3. The user, trusting their "Trezor Suite," connects their device and enters their PIN / interacts normally. The danger model for these MaaS wallet-replacement trojans is that the operator either (a) ships a *follow-up* tampered asar build (the panel can serve updated bundles), or (b) pairs this clone with the dropped `.agnt` second stage / clipboard & UI hooks to harvest the recovery seed when the victim is prompted to "re-verify"/"restore" their wallet.

In THIS specific captured sample, the asar payload is a verbatim clean Trezor Suite — so the trojanization is realized as: **a notarization/signature-stripped, repackaged drop-in replacement** that (i) defeats the user's trust in their installed wallet app and (ii) serves as the delivery vehicle/launch surface for the stealer's second stage, rather than as a JS-injected seed grabber on its own.

## STRONGEST single piece of evidence (trojanization proof)
The genuine Trezor Suite is universal + Developer-ID signed + notarized by SatoshiLabs. This bundle's main executable proves it is a tampered re-pack:

- File: `Trezor Suite.app/Contents/MacOS/Trezor Suite`
- `file`: `Mach-O 64-bit x86_64 executable` (single-arch; genuine = universal)
- `llvm-objdump --macho --private-headers` load-command set contains **NO `LC_CODE_SIGNATURE`** → unsigned.
- Corroborating: **zero `_CodeSignature` entries in all 874 archive members**, and the **app.asar SHA256 `05ca2570…8802b` ≠ Info.plist `ElectronAsarIntegrity` `4c951c21…aef357`**, plus Git-LFS-pointer firmware/tor stubs.

A normally Developer-ID-signed, notarized, universal app arriving as an unsigned, x86_64-only, signature-stripped, integrity-mismatched repack is conclusive proof of trojanization/substitution. No injected JS C2 payload was found despite exhaustive scanning (negative result on that vector, stated explicitly).
