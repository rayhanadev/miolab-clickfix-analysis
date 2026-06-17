# MioLab / "Nova" (Dezuboh build) — Config feature-flag decode

Static analysis only (no native execution). Target: `Dezuboh.bin` (macOS infostealer,
"MioLab"/"Nova" MaaS). Disassembly: `Dezuboh.x86.asm` (x86_64 slice, address-ordered).

## 1. Config layout recap

`decode_config.py` output (rolling-XOR-decrypted `_g_serialized_build_info`):

```
field0=134      (exfil user_id, confirmed)
field1=256      (UNKNOWN -> resolved below)
name="Dezuboh"  (build_tag)
c2=[hxxps://fewfwfwfwfwf[.]info, hxxp://196.251.107[.]171:3000]
extensions=[pdf,txt,rtf]
unused_list=[]   (parsed into a std::set, never read)
dlg1_title/body, dlg2_title/body
trailing_flags = 01 01 01 00 01 01 00 00   (8 bytes)
```

## 2. build_info_t object layout (from constructor)

Constructor `__ZN12build_info_tC2ER23serialized_build_info_t` @ `0x10003fcdc`
parses the decrypted blob and stores fields at `(%r14)+offset`:

| obj offset | field | store site |
|---|---|---|
| +0   | field0 (u32, user_id=134)       | `0x10003fe5a movl %esi,(%r14)` |
| +4   | field1 (u32, =256)              | `0x10003fe75 movl %esi,4(%r14)` |
| +8   | name "Dezuboh" (std::string)    | `0x10003fed8` |
| +32  | c2 list (vector<string>)        | `0x10003ffdf` |
| +56  | extensions (vector<string>)     | `0x100040108` |
| +80  | unused (std::set<string>)       | `0x100040288` |
| +104 | dlg1_title                      | `0x10004034d` |
| +128 | dlg1_body                       | `0x1000403d1` |
| +152 | dlg2_title                      | `0x100040453` |
| +176 | dlg2_body                       | `0x1000404d5` |
| +200 | flag[0]                         | `0x10004050a setne 200(%r14)` |
| +201 | flag[1]                         | `0x100040529 setne 201(%r14)` |
| +202 | flag[2]                         | `0x100040549 setne 202(%r14)` |
| +203 | flag[3]                         | `0x100040568 setne 203(%r14)` |
| +204 | flag[4]                         | `0x100040588 setne 204(%r14)` |
| +205 | flag[5]                         | `0x1000405a7 setne 205(%r14)` |
| +206 | flag[6]                         | `0x1000405c6 movb %dl,206(%r14)` |
| +207 | flag[7]                         | `0x1000405da movb %al,207(%r14)` |

Note: flags[0..5] are stored via `setne` (normalised to 0/1 from any nonzero byte);
flags[6..7] are stored as raw bytes. The constructor reads them from the serialized
blob right after `dlg2_body` (`cmpb $0, 16(%rax,%r12); setne ...`).

In `main` (entry `0x10000358b`) the object lives at `rbp-18136`, so:

| flag | obj off | rbp offset | config value |
|---|---|---|---|
| field1 | +4   | rbp-18132 | 256 |
| flag[0] | +200 | rbp-17936 | 01 |
| flag[1] | +201 | rbp-17935 | 01 |
| flag[2] | +202 | rbp-17934 | 01 |
| flag[3] | +203 | rbp-17933 | 00 |
| flag[4] | +204 | rbp-17932 | 01 |
| flag[5] | +205 | rbp-17931 | 01 |
| flag[6] | +206 | rbp-17930 | 00 |
| flag[7] | +207 | rbp-17929 | 00 |

## 3. String de-obfuscation key

Gated feature blocks build command/argument strings on the stack as XOR-encrypted
16-byte chunks, then `vpxor` against a fixed 16-byte key set once at main start
(`0x10000363c`-`0x100003677`):

```
key dwords = [4042068353, 1556858394, 3561611895, 718884840]  (little-endian)
plaintext = ciphertext XOR key  (key repeats per 16-byte block)
```

This key decoded every gated string cleanly (see below), confirming the mapping.

## 4. Flag -> capability mapping

| flag | val | gate (addr / branch) | enclosing feature | evidence (decoded strings) | confidence |
|---|---|---|---|---|---|
| **flag[0]** | 1=ON | `0x100020477 cmpb $1,-17936; jne 0x237bf` | **Filegrabber** (AppleScript). The block immediately reads field1 (`0x10002050c movl -18132(%rbp)`) as the maxFilesSize. | block decodes to `osascript -e 'on` (= the `on mkdir`/`filegrabber` AppleScript in behavior.json) | HIGH |
| **flag[1]** | 1=ON | `0x10002e231 cmpb $1,-17935; jne 0x2fecd` (then `0x10002fecd` same flag) | **Ledger wallet hijack** (download + replace Ledger Live in /Applications) | `Ledger Live`, `Ledger Wallet`, `ledger-wallet`, `/Applications/`, `.app`, `&arch=`, `x86_64` | HIGH |
| **flag[2]** | 1=ON | `0x100031b5c cmpb $1,-17934; jne 0x337ed` | **Trezor wallet hijack** (download trojanized Trezor Suite, strip quarantine) | `Trezor Suite`, `.zip`, `/api/download/`, `&user_id=`, `xattr -c '`, `Failed to download` | HIGH |
| **flag[3]** | 0=OFF | `0x1000237bf cmpb $1,-17933; jne 0x23d22` (and `0x100023d22` same flag) | **Apple Notes + Safari grabber** (Group Containers data theft) | `Apple Notes`, `Safari`, `Library/Group Co[ntainers]` | HIGH |
| **flag[4]** | 1 | no conditional gate. Raw byte copied into command-arg structs: `0x1000062cc movb -17932 -> -16620` (inside a filesystem-path build, "Chromium" nearby) and `0x1000243b3 movb -17932 -> -16260` (Trezor block) | **Sub-option / boolean argument** carried into the filegrabber+wallet command builders (e.g. a "replace/with-replacing" or "include browser data" toggle). Not a top-level gate. | MEDIUM (it is a behavior parameter, exact semantic uncertain) |
| **flag[5]** | 1=ON | `0x1000367b7 cmpb $1,-17931; jne 0x36d24` | **osascript fake-password `display dialog`** (the credential-prompt UI) | `osascript -e 'di`, `" with title "` (matches dlg1/dlg2 title/body usage) | HIGH |
| **flag[6]** | 0 | no conditional gate. Raw byte read at `0x100004994 movzbl -17930 -> -16088` and passed as an argument into an early `osascript display dialog` command builder (same `osascript -e 'di` string family as flag[5]) | **Dialog behavior parameter** (likely "loop until valid password" / "give-up icon" toggle, or which dialog variant). Carried as a value, not a gate. | MEDIUM (parameter; exact meaning uncertain) |
| **flag[7]** | 0 | **no references anywhere** (`grep -17929(%rbp)` = empty) | **Reserved / unused** in this build. | HIGH (that it is unused) |

### field1 = 256  ->  RESOLVED

`field1` is the **filegrabber maximum total bytes, expressed in MiB**. The
filegrabber AppleScript (behavior.json) is invoked as:

```
filegrabber("/tmp/.../User Files", {"pdf","txt","rtf"}, 256 * 1024 * 1024)
```

i.e. config `field1` (256) is multiplied by `1024*1024` and passed as `maxFilesSize`
(the running `bankSize` cap that stops collection). It is read only inside the
flag[0] filegrabber block (`0x10002050c`). Confidence: HIGH.

## 5. Notes on gated blocks NOT tied to a trailing flag

The Do-Not-Disturb / NotificationCenter manipulation, the `.agnt` second-stage
download + `com.hlpr.agent` LaunchAgent persistence, and the curl multipart exfil
to `/api/reports/upload` were observed in emulation (emu2 logs / behavior.json) but
their entry blocks are **not** gated by any of the eight trailing flag bytes — they
run unconditionally (no `cmpb ...,-179xx(%rbp)` guards exist for them; only the six
flag offsets -17936/-17935/-17934/-17933/-17931 are tested as gates, plus -17932 /
-17930 used as parameters, and -17929 unused). So in this build those capabilities
are always-on regardless of the operator's flag settings.

## 6. Summary table (operator-facing meaning)

```
field1 = 256        -> filegrabber size cap = 256 MiB
flag[0] = 1  ON     -> document filegrabber (pdf/txt/rtf from Desktop/Documents/Downloads)
flag[1] = 1  ON     -> Ledger Live wallet hijack
flag[2] = 1  ON     -> Trezor Suite wallet hijack
flag[3] = 0  OFF    -> Apple Notes + Safari data grabber (DISABLED in this build)
flag[4] = 1         -> sub-parameter for grabber/wallet command builders (semantic uncertain)
flag[5] = 1  ON     -> fake macOS password display-dialog prompt
flag[6] = 0         -> password-dialog behavior parameter (semantic uncertain)
flag[7] = 0         -> reserved / unused
```
