# Adversarial verification — `stage2/agnt.bin` (the `.agnt` second-stage agent)

Independent re-derivation of the prior analyst's highest-confidence claim
(TCP reverse shell) and the signing claim (ad-hoc / shared `macos-stealer-v2`
builder identifier). All facts below were personally re-parsed from the binary,
not taken from the prior writeup. Static analysis only.

## VERDICT: CONFIRMED (with one wording correction on the identifier derivation)

The agent IS a C2-tasked remote-access backdoor whose single highest-confidence
capability is an **interactive TCP reverse shell** (`execve("/bin/zsh",{"/bin/zsh","-i"})`
with stdin/stdout/stderr dup2'd onto a connected socket). It is **ad-hoc signed**
on both slices and shares the same builder identifier convention as the Dezuboh
stealer — it does NOT carry the literal `macos-stealer-v2-...` identifier (it uses
the sibling scheme `macos-agent-...`), exactly as the prior analyst stated.

## Identity facts I re-verified

- SHA-256 `4e2c0396e96e3e5d763fdcba313ace876ca45333c7683a087698768ff2ea277f`, 330,032 bytes. MATCH.
- Fat Mach-O: x86_64 @off 16384 size 139424; arm64 @off 163840 size 166192. Both PIE executables.
  - slice sha256: x86 `91be7b31...`, arm64 `d345669c...`
- UUIDs: x86 `2A76B9DA-16F1-3F5C-B0BB-7D4F0111F5F1`; arm64 `9EB8E9E6-55A0-340A-9C3C-CC269E59DD6C`. MATCH.
- LC_BUILD_VERSION both slices: minos 11.5, sdk 26.0, ld 1221.4. MATCH (same as Dezuboh.bin).

## Code signature — re-parsed SuperBlob on BOTH slices

- SuperBlob magic 0xfade0cc0, 5 sub-blobs. CodeDirectory magic 0xfade0c02, version 0x20400, hashType 2 (SHA-256).
- **flags = 0x2 (kSecCodeSignatureAdhoc)** on BOTH x86 and arm64. CONFIRMED ad-hoc.
- CMS slot (0xfade0b01) length = **8 bytes = EMPTY** on both. CONFIRMED ad-hoc (no CA signature).
- teamIDOffset = 0 -> **no Team ID**. The only "Apple" string in the entire CS blob is the
  `-//Apple//DTD PLIST 1.0//EN` DOCTYPE inside the entitlements XML — NOT a certificate.
  => no false-positive: this is not a legitimately-signed vendor binary.
- Identifier (both slices): `macos-agent-555549449eb8e9e655a0340a9c3ccc269e59dd6c`. CONFIRMED.

### Identifier derivation — CORRECTION to prior wording
- Prior said: "the 40-hex tag is the agent's own arm64 UUID with dashes stripped."
  That is IMPRECISE. The 40-hex tag = `55554944` (8 hex) + `9eb8e9e655a0340a9c3ccc269e59dd6c` (32 hex).
  The 32-hex suffix IS the arm64 UUID with dashes stripped; the 8-hex `55554944` is a PREFIX
  prepended to it. So tag == `55554944` + (arm64 UUID nodash) — verified programmatically.
- New insight: `55554944` is the ASCII string **"UUID"** rendered as hex (bytes.fromhex('55554944') == b'UUID').
  Dezuboh's identifier `macos-stealer-v2-55554944 7c37d273301e3c5f9cf8d1155034eb89` uses the IDENTICAL
  `macos-<role>-` + hex("UUID") + <own-UUID-nodash> scheme. So the shared "operator prefix 55554944"
  is real and confirms the SAME builder, but it is literally the hex of "UUID", not an opaque operator token.
  This strengthens (does not weaken) the "same build pipeline" conclusion.

## Entitlements (re-extracted from 0xfade7171) — CONFIRMED verbatim
- com.apple.application-identifier = "" (empty)
- com.apple.security.temporary-exception.files.absolute-path.read-only = ["/"]   (read every file)
- com.apple.security.temporary-exception.mach-lookup.global-name =
    [com.apple.testmanagerd, com.apple.dt.testmanagerd.runner, com.apple.coresymbolicationd]
- Impersonates Apple test infrastructure while ad-hoc signed. CONFIRMED.

## Imports / capability surface (llvm-nm -u, x86 slice) — CONFIRMED
- Net: socket, connect, getaddrinfo, freeaddrinfo, close (hand-rolled TCP; no CFNetwork/NSURLSession).
- Exec: fork, setsid, dup2, execve, kill, wait4, popen, pclose, sigaction, getuid, getpwuid.
- Clipboard: NSPasteboard, NSPasteboardTypeString, NSString, objc_msgSend; selectors
  generalPasteboard / stringForType: / UTF8String / clearContents / stringWithUTF8String: / setString:forType:.
- FS: fopen/fread/fwrite/fseeko/ftello, std::filesystem __rename + __permissions.
- Threads: pthread_create, std::thread, this_thread::sleep_for.
- NEGATIVES re-checked and CONFIRMED ABSENT: CGEventTap/IOHIDManager/NSEvent (no keylog),
  CGDisplay/CGWindowList (no screenshot), CommonCrypto/CCCrypt (no crypto lib). No osascript string.
- arm64 slice independently checked: socket/connect/fork/setsid/dup2(x3)/execve/getaddrinfo/kill/wait4
  + popen/pclose ALL present. The RAT feature set exists in BOTH architectures (genuine universal binary).

## Obfuscation — CONFIRMED
- __TEXT,__cstring is tiny: only C++ runtime literals (basic_string, vector, invalid task type,
  thread constructor failed) and fopen modes (w a r r+ w+ a+ wb ab rb r+b w+b a+b). No cleartext
  URLs/IPs/paths/commands/plist labels.
- __objc_selrefs @ 0x100016340 (CONFIRMED address) holds exactly:
  generalPasteboard, stringForType:, UTF8String, clearContents, stringWithUTF8String:, setString:forType:.

## Dispatcher / tasking loop — CONFIRMED
- `lea rsi, "invalid task type"` at **0x1000050e6** (CONFIRMED address), wrapped by
  ___cxa_allocate_exception(16) -> std::runtime_error ctor -> ___cxa_throw. This is the default
  branch for an unrecognized task opcode. Surrounding code uses vtable dispatch (call [rax+16]) on a
  polymorphic task object inside a cxa_begin_catch/end_catch frame = C2 task dispatcher.
- popen used at TWO sites (0x1000019aa, 0x10000373b) with pclose cleanup = shell-command exec with
  output capture. Both popen mode/command buffers are assembled by movaps/xorps from RUNTIME values
  (e.g. [rbp-188]/[rbp-180]) -> commands arrive from the C2 task, not hardcoded. CONFIRMED.

## HIGHEST-CONFIDENCE CAPABILITY: TCP REVERSE SHELL — CONFIRMED by my own disasm

Function 0x1000042aa..0x100004506 (x86_64), syscall chain at the EXACT addresses claimed:
- getaddrinfo  @ 0x1000042dc
- socket       @ 0x100004367   with esi=1 (SOCK_STREAM), edx=6 (IPPROTO_TCP), edi=ai_family from getaddrinfo;
                 caller also validates [r12+8]==1 and [r12+12]==6 (socktype/proto). CONFIRMED.
- connect      @ 0x100004381
- fork         @ 0x1000043be
- setsid       @ 0x1000043ff
- dup2(fd,0)   @ 0x100004412 (esi xor'd to 0)
- dup2(fd,1)   @ 0x100004428 (esi=1)
- dup2(fd,2)   @ 0x10000443e (esi=2)   -- stdin/stdout/stderr -> socket fd (r15d). CONFIRMED.
- execve       @ 0x1000044fc   with rdi=path, rsi=argv array (r9), rdx=*environ
- teardown kill(pid,9) @ 0x1000042b6, wait4 @ 0x1000042cb

### execve argv — I DECODED THE XOR MYSELF (little-endian dwords)
From the actual instruction immediates:
- block A (rdi,[rbp-144]) ct = [4258884075,2341234328,1551962722,1823022309]
- key block (r9/r10,[rbp-96]/[rbp-64]) = [2477788100,3825147063,1551962722,1823022309]
- block B (rcx,[rbp-128]) ct = [2477810409,3825147063,1551962722,1823022309]

  argv[0] = A XOR key = b'/bin/zsh\x00...'  -> "/bin/zsh"
  argv[1] = B XOR key = b'-i\x00...'        -> "-i"
  [r9+0]=argv0 ptr (0x44c2), [r9+8]=argv1 ptr (0x44e2), [r9+16]=NULL (0x44e6), envp=*environ (0x44ee).

  => execve("/bin/zsh", {"/bin/zsh","-i", NULL}, environ). CONFIRMED VERBATIM.

With the socket fd dup2'd onto fds 0/1/2 + an interactive zsh, this is a textbook interactive
reverse shell. The C2 host/port feed getaddrinfo as task data (not embedded), consistent with the
known C2 196.251.107[.]171:3000 / fewfwfwfwfwf[.]info.

NOTE: prior writeup wrote the argv[0] key immediate as 2477788100 in the prose ("[...2477788100...]")
and elsewhere referenced 2477810409 for block B's first word — I confirm block A key word = 2477788100,
block B ct first word = 2477810409, and both blocks XOR against the SAME key
[2477788100,3825147063,1551962722,1823022309]. Decoding is correct; result "/bin/zsh"/"-i" stands.

## SECONDARY: crypto clipper — CONFIRMED
clearContents + setString:forType: with NSPasteboardTypeString on generalPasteboard
(selrefs @ 0x100016340) = pasteboard read+overwrite primitive for swapping copied wallet
addresses. Imports and selref table verified.
