# Static Analysis — `stage2/agnt.bin` (the hidden `.agnt` second-stage agent)

Sample: MioLab / "Nova" macOS infostealer MaaS, family "Dezuboh".
Agent dropped by the stealer as hidden `.agnt`, persisted via `com.hlpr.agent` LaunchAgent.
Static analysis ONLY (no native execution). Tools: llvm-objdump, llvm-nm, strings, python3.

- File: `stage2/agnt.bin`  (330,032 bytes)
- SHA-256: `4e2c0396e96e3e5d763fdcba313ace876ca45333c7683a087698768ff2ea277f`
- Downloaded as `filename="agent"`, `Content-Type: application/octet-stream` (see `agnt.hdr`).
- Type: Mach-O **universal** (fat) binary, 2 archs (PIE executables, not a dylib).

## 1. Code signature (SuperBlob magic 0xfade0cc0)

Parsed with a custom python struct parser (same technique as prior `codesig.bin` work). BOTH slices:

| field | value |
|---|---|
| SuperBlob magic | `0xfade0cc0` (5 sub-blobs: CodeDir, Requirements, Entitlements, DER-ents, CMS) |
| CodeDirectory magic | `0xfade0c02`, version `0x20400`, hashType 2 (SHA-256) |
| **flags** | **`0x2` -> AD-HOC (flags & 2 = True)** |
| **identifier** | **`macos-agent-555549449eb8e9e655a0340a9c3ccc269e59dd6c`** |
| teamID | none / empty |
| CMS slot | `0xfade0b01` empty (= ad-hoc, no real CA signature) |

**Identifier comparison (same build pipeline as the stealer):**
- agnt:            `macos-agent-` + `555549449eb8e9e655a0340a9c3ccc269e59dd6c`
- Dezuboh (x86):   `macos-stealer-v2-` + `555549447c37d273301e3c5f9cf8d1155034eb89`
- Dezuboh (arm64): `Dezuboh`

Both reuse the SAME operator/builder prefix **`55554944`** followed by a 40-hex tag. So the agent does NOT reuse the literal `macos-stealer-v2-...` identifier — it uses a sibling naming scheme `macos-agent-<tag>` from the **same toolchain/builder**. The agent's 40-hex tag (`9eb8e9e655a0340a9c3ccc269e59dd6c`) is its own arm64 LC_UUID with dashes stripped — confirming the identifier is auto-derived from the build UUID by the same packer used for the stealer.

**Embedded entitlements** (decoded from the `0xfade7171` blob) — impersonates Apple test infrastructure to gain broad FS + mach-lookup access while ad-hoc signed:
```
com.apple.application-identifier = ""
com.apple.security.temporary-exception.files.absolute-path.read-only = [ "/" ]   (read all files)
com.apple.security.temporary-exception.mach-lookup.global-name = [
    com.apple.testmanagerd, com.apple.dt.testmanagerd.runner, com.apple.coresymbolicationd ]
```

## 2. Mach-O facts

| | x86_64 | arm64 |
|---|---|---|
| LC_UUID | `2A76B9DA-16F1-3F5C-B0BB-7D4F0111F5F1` | `9EB8E9E6-55A0-340A-9C3C-CC269E59DD6C` |
| LC_BUILD_VERSION | platform macOS, **minos 11.5, sdk 26.0**, tool ld 1221.4 | minos 11.5, sdk 26.0, ld 1221.4 |
| slice offset/size | 16384 / 139424 | 163840 / 166192 |

**vs Dezuboh.bin:** UUID `C2965308-721D-3B5C-A50A-CD490B8B848F` (different — distinct binary), but **identical minos 11.5 / sdk 26.0 / linker 1221.4** and identical ad-hoc/CD-v0x20400/SHA-256 signing + the `55554944` identifier convention => **same build pipeline / same operator**, different program.

## 3. Linked dylibs + imported-symbol surface (capability inference)

Dylibs (both arches): **AppKit, Foundation, libobjc.A, libc++.1, libSystem.B**.
(AppKit is the tell — a background agent has no UI reason for AppKit except NSPasteboard.)

157 undefined symbols (`llvm-nm -u`); operationally relevant imports:

- **Networking (raw sockets):** `_socket`, `_connect`, `_getaddrinfo`, `_freeaddrinfo`, `_close`. NO CFNetwork/NSURLSession — hand-rolled TCP.
- **Process exec / reverse shell:** `_fork`, `_setsid`, `_dup2` (x3), `_execve`, `_kill`, `_wait4`, `_popen`/`_pclose`, `_sigaction`, `_setpwuid`/`_getuid`/`_getpwuid`.
- **CLIPBOARD / clipper:** AppKit `_NSPasteboardTypeString`, `_OBJC_CLASS_$_NSPasteboard`, Foundation `_OBJC_CLASS_$_NSString`, `_objc_msgSend`. ObjC selectors present: `generalPasteboard`, `stringForType:`, `UTF8String`, `clearContents`, `stringWithUTF8String:`, `setString:forType:` (the full read+overwrite set).
- **Threading:** `pthread_create`, `std::thread`, `this_thread::sleep_for` (polling loops).
- **File I/O / FS:** `_fopen/_fread/_fwrite/_fseeko/_ftello`, `std::filesystem __rename` + `__permissions` (file drop/replace + chmod-equivalent).
- **Crypto:** **NONE** (no CommonCrypto). String/argv obfuscation is inline XOR, not a crypto lib.

NOT present (capabilities this agent does NOT have): **CGEventTap / CGEvent / IOHIDManager / NSEvent (NO keylogging); CGDisplayCreateImage / CGWindowListCreateImage (NO screenshot); no osascript string, no CFNetwork.**

## 4. Obfuscation

Same posture as the stealer: `__cstring` is **tiny** and contains only C++ runtime literals — `basic_string`, `vector`, `invalid task type`, fopen mode strings (`w r a r+ w+ a+ wb ab rb r+b w+b a+b`), `thread constructor failed`. **No cleartext URLs, IPs, file paths, command strings, or plist labels.**

All operational strings are **built on the stack as 32-bit immediates and XOR-decoded at runtime** (`movaps`/`xorps` two-block XOR), e.g. the reverse-shell argv (decoded below) and both `_popen` command buffers (`0x1000019aa`, `0x10000373b` — these buffers are assembled from *runtime registers*, i.e. the command is supplied by the C2 task, not hardcoded).

No `com.hlpr.agent` / LaunchAgent / launchctl / `.agnt` strings inside the agent itself — persistence is performed by the *stealer*, not self-installed by the agent.

## 5. What this agent IS

A **remote-access backdoor (RAT) with a clipboard-hijacking (crypto clipper) module**, driven by a C2 **task dispatcher**:

- The dispatcher (function ending at `0x1000050d8`) reads a byte opcode, branches (`cmpl $1,...`), and on an unknown opcode throws `std::runtime_error("invalid task type")` (`0x1000050e6`) — a classic tasking loop.
- Task handlers observed: (a) `popen`-based shell-command execution with output capture (`0x1000019aa`, `0x10000373b`); (b) a **TCP reverse shell**; (c) **clipboard read** (`+[NSPasteboard generalPasteboard] stringForType:NSPasteboardTypeString` -> `UTF8String`, fn @ `0x1000009bd`); (d) **clipboard write/replace** (`generalPasteboard`/`clearContents`; `+[NSString stringWithUTF8String:]` -> `setString:forType:NSPasteboardTypeString`, fn @ `0x100000a80`) — i.e. it can overwrite the pasteboard, the exact primitive a crypto clipper uses to swap wallet addresses.

## HIGHEST-CONFIDENCE CAPABILITY CONCLUSION

**`agnt.bin` is a TCP reverse shell / remote backdoor** — highest confidence because the full canonical reverse-shell syscall chain is present, contiguous, and the spawned command was recovered verbatim.

Evidence — function at `0x1000042aa`–`0x100004506` (x86_64), in source order:
```
getaddrinfo(host,port)                  0x1000042dc
socket(AF, SOCK_STREAM=1, IPPROTO_TCP=6) 0x100004367   (esi=1, edx=6)
connect(fd, sa, salen)                   0x100004381
fork()                                   0x1000043be
setsid()                                 0x1000043ff   (detach session)
dup2(fd, 0) ; dup2(fd, 1) ; dup2(fd, 2)  0x100004412 / 0x100004428 / 0x10000443e
execve(path, argv, environ)              0x1000044fc
kill(pid, 9) + wait4()  on teardown      0x1000042b6 / 0x1000042cb
```
The `execve` path+argv are XOR-obfuscated stack immediates; decoding the two `xorps` blocks yields:
- argv[0] / path  (`-144(%rbp)`): immediates `[4258884075,2341234328,1551962722,1823022309] XOR [2477788100,3825147063,1551962722,1823022309]` = **`/bin/zsh`**
- argv[1]         (`-128(%rbp)`): = **`-i`**
- argv = `["/bin/zsh","-i",NULL]`, envp = `environ`.

=> `execve("/bin/zsh", {"/bin/zsh","-i"}, environ)` with stdin/stdout/stderr dup2'd onto a connected TCP socket = an **interactive reverse shell**. The C2 host/port for `getaddrinfo` arrive as task data (not embedded), consistent with the C2 at `hxxp://196.251.107[.]171:3000` / `fewfwfwfwfwf[.]info`.

Secondary high-confidence finding: **crypto clipper** — `setString:forType:` + `clearContents` on `generalPasteboard` with `NSPasteboardTypeString` (selref table `__DATA,__objc_selrefs` @ `0x100016340`) is the clipboard-overwrite primitive used to hijack copied wallet addresses.
