#!/usr/bin/env python3
# Static-safe emulation of Dezuboh's config/string decryptor.
# We run `main` under Unicorn ONLY to let the binary derive its own keys and
# call CCKeyDerivationPBKDF / CCCrypt; we implement those (and libc helpers) in
# Python and log every plaintext. The target binary code never touches a real OS.
import json, struct, sys, hashlib
from unicorn import *
from unicorn.x86_const import *
from Crypto.Cipher import DES3, AES, DES, ARC4
import capstone
from capstone import x86 as csx86

FAT_OFF = 0x4000                      # x86_64 slice offset inside the fat file
DATA = open("Dezuboh.bin","rb").read()
SLICE = DATA[FAT_OFF:]
stubmap = {int(k,16):v for k,v in json.load(open("stubmap.json")).items()}

# ---- memory layout ----
IMAGE_BASE = 0x100000000
SEGMENTS = [  # (vmaddr, vmsize, fileoff, filesize)  -- slice-relative fileoff
    (0x100000000, 0x47000, 0,      290816),
    (0x100047000, 0x1000,  290816, 4096),
    (0x100048000, 0x3000,  294912, 12288),
]
STACK_BASE = 0x7ff000000000
STACK_SIZE = 0x200000
HEAP_BASE  = 0x200000000
HEAP_SIZE  = 0x10000000

uc = Uc(UC_ARCH_X86, UC_MODE_64)
try:
    uc.ctl_set_cpu_model(UC_CPU_X86_ICELAKE_SERVER)   # enable AVX2/AVX-512 (YMM/ZMM)
except Exception as e:
    print("cpu model set failed:", e)
# image
uc.mem_map(IMAGE_BASE, 0x50000)
for vmaddr,vmsize,foff,fsize in SEGMENTS:
    uc.mem_write(vmaddr, SLICE[foff:foff+fsize])
# stack
uc.mem_map(STACK_BASE, STACK_SIZE)
# heap
uc.mem_map(HEAP_BASE, HEAP_SIZE)
heap_ptr = [HEAP_BASE + 0x1000]
def halloc(n):
    n = (n + 15) & ~15
    p = heap_ptr[0]; heap_ptr[0] += n + 16
    return p

RSP0 = STACK_BASE + STACK_SIZE - 0x10000
uc.reg_write(UC_X86_REG_RSP, RSP0)
uc.reg_write(UC_X86_REG_RBP, RSP0)

# fake struct passwd with pw_dir at offset 48 -> "/Users/victim"
_home = halloc(32); uc.mem_write(_home, b"/Users/victim\x00")
_name = halloc(16); uc.mem_write(_name, b"victim\x00")
PASSWD = halloc(80)
uc.mem_write(PASSWD, b"\x00"*80)
uc.mem_write(PASSWD+0,  struct.pack("<Q",_name))   # pw_name
uc.mem_write(PASSWD+48, struct.pack("<Q",_home))   # pw_dir

def rd(a,n): return uc.mem_read(a,n)
def rdu64(a): return struct.unpack("<Q",uc.mem_read(a,8))[0]
def rdu32(a): return struct.unpack("<I",uc.mem_read(a,4))[0]
def wr(a,b): uc.mem_write(a,bytes(b))
def reg(r): return uc.reg_read(r)

def cstr(a, maxn=4096):
    out=b""
    while len(out)<maxn:
        c=uc.mem_read(a+len(out),1)
        if c==b"\x00": break
        out+=c
    return out

ARG_REGS=[UC_X86_REG_RDI,UC_X86_REG_RSI,UC_X86_REG_RDX,UC_X86_REG_RCX,UC_X86_REG_R8,UC_X86_REG_R9]
def arg(i):
    if i<6: return reg(ARG_REGS[i])
    # stack args: after the call, [rsp+0]=retaddr, stack arg k(>=6) at rsp+8+8*(k-6)
    rsp=reg(UC_X86_REG_RSP)
    return rdu64(rsp + 8 + 8*(i-6))

pbkdf_log=[]
cc_log=[]
unimpl=set()
instr_count=[0]

PRF={1:'sha1',2:'sha224',3:'sha256',4:'sha384',5:'sha512'}

def do_ret(retval=None):
    rsp=reg(UC_X86_REG_RSP)
    ret=rdu64(rsp)
    uc.reg_write(UC_X86_REG_RSP, rsp+8)
    uc.reg_write(UC_X86_REG_RIP, ret)
    if retval is not None:
        uc.reg_write(UC_X86_REG_RAX, retval & 0xffffffffffffffff)

def impl_pbkdf():
    algorithm=arg(0); pw=arg(1); pwlen=arg(2); salt=arg(3); saltlen=arg(4); prf=arg(5)
    rounds=arg(6); dk=arg(7); dklen=arg(8)
    pw_b=bytes(rd(pw,pwlen)) if pwlen else b""
    salt_b=bytes(rd(salt,saltlen)) if saltlen else b""
    h=PRF.get(prf,'sha1')
    key=hashlib.pbkdf2_hmac(h, pw_b, salt_b, rounds, dklen)
    wr(dk,key)
    pbkdf_log.append(dict(pw=pw_b, salt=salt_b.hex(), rounds=rounds, prf=h, dklen=dklen, key=key.hex()))
    print(f"[PBKDF2] prf={h} rounds={rounds} dklen={dklen}")
    print(f"         password = {pw_b!r}")
    print(f"         salt     = {salt_b.hex()}")
    print(f"         -> key   = {key.hex()}")
    do_ret(0)

def pkcs7_unpad(b):
    if not b: return b
    p=b[-1]
    if 1<=p<=16 and b[-p:]==bytes([p])*p: return b[:-p]
    return b

def impl_cccrypt():
    op=arg(0); alg=arg(1); opts=arg(2); key=arg(3); keylen=arg(4); iv=arg(5)
    din=arg(6); dinlen=arg(7); dout=arg(8); doutavail=arg(9); doutmoved=arg(10)
    key_b=bytes(rd(key,keylen)); ct=bytes(rd(din,dinlen))
    iv_b=bytes(rd(iv,8 if alg in (1,2) else 16)) if iv else None
    ecb = bool(opts & 2); pad = bool(opts & 1)
    pt=None; algn={0:'AES',1:'DES',2:'3DES',4:'RC4'}.get(alg,str(alg))
    try:
        if alg==2:
            c=DES3.new(key_b, DES3.MODE_ECB if ecb else DES3.MODE_CBC, **({} if ecb else {'iv':iv_b}))
        elif alg==0:
            c=AES.new(key_b, AES.MODE_ECB if ecb else AES.MODE_CBC, **({} if ecb else {'iv':iv_b}))
        elif alg==1:
            c=DES.new(key_b, DES.MODE_ECB if ecb else DES.MODE_CBC, **({} if ecb else {'iv':iv_b}))
        elif alg==4:
            c=ARC4.new(key_b)
        else:
            raise ValueError("alg %d"%alg)
        raw = c.decrypt(ct) if op==1 else c.encrypt(ct)
        pt = pkcs7_unpad(raw) if (pad and op==1) else raw
    except Exception as e:
        pt=b""; print("  [CCCrypt error]",e)
    if dout and pt is not None:
        wr(dout, pt[:doutavail] if doutavail else pt)
    if doutmoved:
        wr(doutmoved, struct.pack("<Q", len(pt) if pt else 0))
    rec=dict(op=op,alg=algn,opts=opts,key=key_b.hex(),iv=(iv_b.hex() if iv_b else None),
             ct=ct.hex(),pt=pt)
    cc_log.append(rec)
    print(f"[CCCrypt] {'DEC' if op==1 else 'ENC'} alg={algn} ecb={ecb} pad={pad} keylen={keylen} ctlen={dinlen}")
    print(f"          key={key_b.hex()} iv={iv_b.hex() if iv_b else None}")
    print(f"          PLAINTEXT({len(pt) if pt else 0}) = {pt!r}")
    do_ret(0)

def hook_code(uc, address, size, user):
    instr_count[0]+=1
    sym=stubmap.get(address)
    if sym is None:
        return
    # dispatch
    if sym=="_CCKeyDerivationPBKDF": impl_pbkdf(); return
    if sym=="_CCCrypt": impl_cccrypt(); return
    if sym in ("__Znwm","__Znam"):
        do_ret(halloc(arg(0) or 16)); return
    if sym in ("__ZdlPv","__ZdaPv","__ZdaPvm","__ZdlPvm"):
        do_ret(0); return
    if sym=="_memcpy" or sym=="_memmove":
        d,s,n=arg(0),arg(1),arg(2)
        if n: wr(d, rd(s,n))
        do_ret(d); return
    if sym=="_memset":
        d,c,n=arg(0),arg(1),arg(2)
        if n: wr(d, bytes([c&0xff])*n)
        do_ret(d); return
    if sym=="___bzero":
        d,n=arg(0),arg(1)
        if n: wr(d, b"\x00"*n)
        do_ret(0); return
    if sym=="_memcmp":
        a,b,n=arg(0),arg(1),arg(2); x=bytes(rd(a,n)); y=bytes(rd(b,n))
        do_ret(0 if x==y else (1 if x>y else (1<<64)-1)); return
    if sym=="_memchr":
        s,c,n=arg(0),arg(1),arg(2); buf=bytes(rd(s,n)); i=buf.find(c&0xff)
        do_ret(s+i if i>=0 else 0); return
    if sym=="_strlen":
        do_ret(len(cstr(arg(0)))); return
    if sym=="____chkstk_darwin":
        do_ret(); return   # stack already mapped; preserve regs
    if sym=="___stack_chk_fail":
        print("  [stack_chk_fail] ignoring"); do_ret(0); return
    if sym=="_system":
        cmd=cstr(arg(0)); print(f"  [system] {cmd!r}"); do_ret(0); return
    if sym=="_popen":
        cmd=cstr(arg(0)); print(f"  [popen ] {cmd!r}"); do_ret(0x600000000); return  # fake FILE*
    if sym in ("_fgets","_fread"): do_ret(0); return     # EOF: empty command output
    if sym in ("_pclose","_fclose","_fflush","_fseek","_fseeko","_ftello","_setbuf","_close"): do_ret(0); return
    if sym=="_fopen": do_ret(0x600000000); return        # fake FILE*
    if sym=="_fwrite": do_ret(arg(2)); return
    if sym=="_open": do_ret(7); return                   # fake fd
    if sym=="_fork": do_ret(0); return                   # we are the child
    if sym=="_setsid": do_ret(0); return
    if sym=="_getuid": do_ret(501); return
    if sym=="_getpwuid":
        do_ret(PASSWD); return
    if sym in ("___cxa_allocate_exception",): do_ret(halloc(arg(0) or 128)); return
    if sym in ("___cxa_free_exception","___cxa_begin_catch","___cxa_end_catch"): do_ret(0); return
    if sym=="__ZNSt3__115system_categoryEv": do_ret(HEAP_BASE+0x800); return
    if sym=="__ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc": do_ret(0); return
    if sym in ("___cxa_throw","__Unwind_Resume","___cxa_rethrow","__ZSt9terminatev"):
        print(f"  [!! {sym} reached @ icount {instr_count[0]} -- aborting flow]"); uc.emu_stop(); do_ret(0); return
    if sym in ("___error",):
        # return pointer to a dummy errno
        do_ret(HEAP_BASE); return
    if sym=="__ZNSt3__113random_deviceclEv":
        do_ret(0x9e3779b9); return
    # unimplemented: log, return 0, attempt to continue
    if sym not in unimpl:
        unimpl.add(sym)
        print(f"  [UNIMPL] {sym} @ ret -> 0")
    do_ret(0)

def hook_unmapped(uc, access, address, size, value, user):
    print(f"  [UNMAPPED] access={access} addr={hex(address)} size={size} rip={hex(reg(UC_X86_REG_RIP))} icount={instr_count[0]}")
    # map a scratch page and continue
    try:
        base=address & ~0xfff
        uc.mem_map(base, 0x4000)
        return True
    except Exception as e:
        print("   remap failed",e); return False

uc.hook_add(UC_HOOK_CODE, hook_code)
uc.hook_add(UC_HOOK_MEM_READ_UNMAPPED|UC_HOOK_MEM_WRITE_UNMAPPED|UC_HOOK_MEM_FETCH_UNMAPPED, hook_unmapped)

# ---- AVX-256 trap-and-emulate (Unicorn TCG lacks 256-bit exec; only vmovups/vmovdqu used) ----
md=capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64); md.detail=True
# capstone YMM reg id -> unicorn reg id
def cs_ymm_to_uc(creg):
    return UC_X86_REG_YMM0 + (creg - csx86.X86_REG_YMM0)
# capstone GP/other reg id -> unicorn reg value
CS2UC={}
for nm in dir(csx86):
    if nm.startswith("X86_REG_"):
        cid=getattr(csx86,nm); ucname="UC_"+nm
        if hasattr(sys.modules['unicorn.x86_const'], ucname):
            CS2UC[cid]=getattr(sys.modules['unicorn.x86_const'], ucname)
def cregval(cid):
    if cid==0: return 0
    return uc.reg_read(CS2UC[cid])
def mem_ea(insn, m):
    addr=0
    if m.base!=0:
        if m.base==csx86.X86_REG_RIP: addr += insn.address + insn.size
        else: addr += cregval(m.base)
    if m.index!=0: addr += cregval(m.index)*m.scale
    addr += m.disp
    return addr & 0xffffffffffffffff
def ymm_get(creg):
    return uc.reg_read(cs_ymm_to_uc(creg)).to_bytes(32,'little')
def ymm_set(creg, b):
    uc.reg_write(cs_ymm_to_uc(creg), int.from_bytes(b[:32],'little'))
def emulate_avx(rip):
    code=bytes(uc.mem_read(rip,16))
    insn=next(md.disasm(code, rip))
    if insn.mnemonic not in ("vmovups","vmovdqu","vmovdqa","vmovaps","vmovupd","vmovdqa64"):
        raise RuntimeError(f"unsupported AVX insn @ {hex(rip)}: {insn.mnemonic} {insn.op_str}")
    dst,src=insn.operands[0],insn.operands[1]
    # source value (32 bytes)
    if src.type==csx86.X86_OP_REG: val=ymm_get(src.reg)
    else: val=bytes(uc.mem_read(mem_ea(insn,src.mem),32))
    if dst.type==csx86.X86_OP_REG: ymm_set(dst.reg,val)
    else: uc.mem_write(mem_ea(insn,dst.mem), val)
    return rip+insn.size

ENTRY=0x10000358b
# set up argc/argv-ish (main(argc,argv)): rdi=1, rsi->argv
argv=halloc(64); pname=halloc(16); wr(pname,b"./Dezuboh\x00"); wr(argv,struct.pack("<Q",pname)); wr(argv+8,struct.pack("<Q",0))
uc.reg_write(UC_X86_REG_RDI,1); uc.reg_write(UC_X86_REG_RSI,argv)
# push a fake return address (sentinel) so a final ret stops cleanly
SENT=0xdead0000
uc.mem_write(reg(UC_X86_REG_RSP), struct.pack("<Q",SENT))

MAXI=int(sys.argv[1]) if len(sys.argv)>1 else 8_000_000
STOP_AFTER_CC=int(sys.argv[2]) if len(sys.argv)>2 else 0   # stop after N CCCrypt calls (0=disabled)
print(f"=== emulating main @ {hex(ENTRY)} (max {MAXI} instr) ===")
rip=ENTRY
avx_count=[0]
while True:
    if instr_count[0]>=MAXI: print("** instr budget hit"); break
    try:
        uc.emu_start(rip, SENT, count=MAXI-instr_count[0])
        print("** emulation reached stop/sentinel"); break
    except UcError as e:
        cur=reg(UC_X86_REG_RIP)
        if e.errno==UC_ERR_INSN_INVALID:
            try:
                rip=emulate_avx(cur); avx_count[0]+=1; continue
            except Exception as ex:
                print("AVX-emulate failed:",ex); break
        print("UcError:",e,"rip=",hex(cur),"icount=",instr_count[0]); break
    except Exception as e:
        print("Err:",e,"rip=",hex(reg(UC_X86_REG_RIP)),"icount=",instr_count[0]); break
print(f"(avx moves emulated: {avx_count[0]})")

print(f"\n=== done. instr={instr_count[0]} PBKDF={len(pbkdf_log)} CCCrypt={len(cc_log)} ===")
json.dump({"pbkdf":pbkdf_log,"cccrypt":[{**r,"pt":(r["pt"].hex() if r["pt"] else None)} for r in cc_log]},
          open("decrypt_results.json","w"), indent=1)
print("unimplemented:", sorted(unimpl))
