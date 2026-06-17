#!/usr/bin/env python3
"""
Standalone decryptor for the 'macos-stealer-v2' embedded configuration.

The config lives in the global `_g_serialized_build_info` (in __DATA) as:
    [ key:    8 bytes  (little-endian u64) ]
    [ length: 4 bytes  (little-endian u32) ]   (+4 pad)
    [ payload: <length> bytes  (rolling-XOR encrypted) ]

Layer-1 decryption (recovered from build_info_t::build_info_t):
    key = u64(first 8 bytes)
    for i in range(length):
        payload[i] ^= key.to_bytes(8,'little')[i & 7]
        key = ror64(key, 1)            # rotate-right 1 bit each byte

The decrypted payload is a length-prefixed record:
    u32 field0, u32 field1, str name,
    list<str> c2, list<str> extensions, list<str> (unused),
    str dlg1_title, str dlg1_body, str dlg2_title, str dlg2_body,
    trailing feature flags.
Strings are u16-length-prefixed; lists are u16-count then that many strings.

Usage: python3 decode_config.py <macho>      (auto-locates the global)
"""
import struct, subprocess, re, sys, json

def ror64(x, n=1): return ((x >> n) | (x << (64 - n))) & ((1 << 64) - 1)

def locate_global(binpath):
    asm = subprocess.check_output(
        ["llvm-objdump","-d","--macho","--arch=x86_64","--no-show-raw-insn",binpath], text=True)
    m = re.search(r'^([0-9a-f]+):\s+movq\s+_g_serialized_build_info\(%rip\), %rax', asm, re.M)
    if not m: raise SystemExit("could not find _g_serialized_build_info reference")
    iva = int(m.group(1), 16)
    SL = open(binpath, "rb").read()[0x4000:]          # x86_64 slice
    b = SL[iva-0x100000000: iva-0x100000000+7]         # 48 8b 05 disp32
    disp = struct.unpack("<i", b[3:7])[0]
    g = iva + 7 + disp
    return g - 0x100000000, SL

def decrypt(binpath):
    go, SL = locate_global(binpath)
    key   = struct.unpack("<Q", SL[go:go+8])[0]
    count = struct.unpack("<I", SL[go+8:go+12])[0]
    pay   = bytearray(SL[go+16:go+16+count])
    for i in range(count):
        pay[i] ^= key.to_bytes(8, "little")[i & 7]
        key = ror64(key, 1)
    return bytes(pay)

def parse(p):
    o = [8]
    def u16():
        v = struct.unpack("<H", p[o[0]:o[0]+2])[0]; o[0]+=2; return v
    def s():
        n = u16(); v = p[o[0]:o[0]+n]; o[0]+=n; return v.decode("latin1")
    def lst():
        return [s() for _ in range(u16())]
    out = {"field0": struct.unpack("<I",p[0:4])[0], "field1": struct.unpack("<I",p[4:8])[0]}
    out["name"]=s(); out["c2"]=lst(); out["extensions"]=lst(); out["unused_list"]=lst()
    out["dlg1_title"]=s(); out["dlg1_body"]=s(); out["dlg2_title"]=s(); out["dlg2_body"]=s()
    out["trailing_flags"]=p[o[0]:].hex()
    return out

if __name__ == "__main__":
    path = sys.argv[1] if len(sys.argv) > 1 else "Dezuboh.bin"
    print(json.dumps(parse(decrypt(path)), indent=2, ensure_ascii=False))
