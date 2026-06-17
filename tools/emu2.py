#!/usr/bin/env python3
# Deeper emulation of Dezuboh (MioLab) to capture runtime behaviour:
# every system()/popen() command, file writes, AppleScript, and the exfil URL.
# Implements libc + a libc++ std::string/iostream/filesystem model in Python.
import json, struct, sys, hashlib
from unicorn import *
from unicorn.x86_const import *
from Crypto.Cipher import DES3, AES, DES, ARC4
import capstone
from capstone import x86 as csx86

FAT=0x4000
DATA=open("Dezuboh.bin","rb").read(); SL=DATA[FAT:]
stubmap={int(k,16):v for k,v in json.load(open("stubmap.json")).items()}

IMAGE=0x100000000
SEGS=[(0x100000000,0x47000,0,290816),(0x100047000,0x1000,290816,4096),(0x100048000,0x3000,294912,12288)]
STACK=0x7ff000000000; STKSZ=0x400000
HEAP=0x200000000; HEAPSZ=0x40000000

uc=Uc(UC_ARCH_X86,UC_MODE_64)
uc.ctl_set_cpu_model(UC_CPU_X86_ICELAKE_SERVER)
uc.mem_map(IMAGE,0x50000)
for va,vs,fo,fs in SEGS: uc.mem_write(va,SL[fo:fo+fs])
uc.mem_map(STACK,STKSZ); uc.mem_map(HEAP,HEAPSZ)
hp=[HEAP+0x1000]
def halloc(n):
    n=(n+15)&~15; p=hp[0]; hp[0]+=n+32; return p
RSP0=STACK+STKSZ-0x40000
uc.reg_write(UC_X86_REG_RSP,RSP0); uc.reg_write(UC_X86_REG_RBP,RSP0)
uc.reg_write(UC_X86_REG_CR4, uc.reg_read(UC_X86_REG_CR4)|(1<<18)|(1<<9)|(1<<10))

def rd(a,n):
    try: return bytes(uc.mem_read(a,n))
    except UcError: return b"\x00"*n      # fast: unmapped reads -> zeros
def u64(a): return struct.unpack("<Q",rd(a,8))[0]
def u32(a): return struct.unpack("<I",rd(a,4))[0]
def wr(a,b):
    b=bytes(b)
    try: uc.mem_write(a,b)
    except UcError:
        try: uc.mem_map((a&~0xfff),((len(b)+0xfff)&~0xfff)+0x1000); uc.mem_write(a,b)
        except UcError: pass
def w64(a,v): wr(a,struct.pack("<Q",v&0xffffffffffffffff))
def reg(r): return uc.reg_read(r)
def cstr(a,m=8192):
    o=b""
    while len(o)<m:
        c=rd(a+len(o),1)
        if c==b"\x00": break
        o+=c
    return o

# fake home/passwd/env
HOME=b"/Users/victim"
_home=halloc(64); wr(_home,HOME+b"\x00")
_user=halloc(16); wr(_user,b"victim\x00")
_tmp=halloc(16); wr(_tmp,b"/tmp\x00")
PASSWD=halloc(96); wr(PASSWD,b"\x00"*96); w64(PASSWD,_user); w64(PASSWD+48,_home)
ERRNO=halloc(8); w64(ERRNO,0)
FACET=halloc(64); wr(FACET,b"\x00"*64)
# Sentinel "virtual no-op": any virtual call lands here -> hook returns 0.
SENTINEL=0x100049900
# fake vtable: slots all point to SENTINEL; negative offsets (offset-to-top, typeinfo) = 0
VT=halloc(512); wr(VT,b"\x00"*512); VTPTR=VT+64
for k in range(0, 512-64, 8): w64(VTPTR+k, SENTINEL)
w64(VTPTR-24,0); w64(VTPTR-16,0); w64(VTPTR-8,0)
w64(FACET, VTPTR)  # dummy facet's vtable -> all virtual calls hit SENTINEL (return 0)

ARGR=[UC_X86_REG_RDI,UC_X86_REG_RSI,UC_X86_REG_RDX,UC_X86_REG_RCX,UC_X86_REG_R8,UC_X86_REG_R9]
def arg(i):
    if i<6: return reg(ARGR[i])
    return u64(reg(UC_X86_REG_RSP)+8+8*(i-6))
def do_ret(v=None):
    rsp=reg(UC_X86_REG_RSP); ret=u64(rsp)
    uc.reg_write(UC_X86_REG_RSP,rsp+8); uc.reg_write(UC_X86_REG_RIP,ret)
    if v is not None: uc.reg_write(UC_X86_REG_RAX,v&0xffffffffffffffff)

# ---- libc++ std::string model: flag@byte0 bit0; long{cap@0|1,size@8,data@16}; short{size=b0>>1,data@+1}
def str_read(a):
    b0=rd(a,1)[0]
    if b0&1:
        size=u64(a+8); data=u64(a+16); return rd(data,size) if size else b""
    return rd(a+1,b0>>1)
def str_write(a,data):
    n=len(data)
    if n<=22:
        wr(a,bytes([n<<1])+data+b"\x00");
    else:
        cap=max(n+1,4096); buf=halloc(cap); wr(buf,data+b"\x00")
        w64(a,(cap)|1); w64(a+8,n); w64(a+16,buf)
def str_uninit(a,n):
    if n<=22: wr(a,bytes([n<<1])+b"\x00"*23)
    else:
        cap=max(n+1,4096); buf=halloc(cap); wr(buf,b"\x00"*(n+1))
        w64(a,cap|1); w64(a+8,n); w64(a+16,buf)

ofbufs={}   # ofstream object base -> bytearray
POUT={}     # popen FILE* -> [data, cursor]
behavior={"system":[],"popen":[],"files_written":[],"osascript":[],"throws":[],
          "opened":[],"dir_roots":[],"pbkdf":[],"cccrypt":[]}
icount=[0]; unimpl={}

# ---- crypto logging (ported from emu.py) ----
PRF={1:'sha1',2:'sha224',3:'sha256',4:'sha384',5:'sha512'}
def pkcs7_unpad(b):
    if not b: return b
    p=b[-1]
    if 1<=p<=16 and b[-p:]==bytes([p])*p: return b[:-p]
    return b
def impl_pbkdf():
    algorithm=arg(0); pw=arg(1); pwlen=arg(2); salt=arg(3); saltlen=arg(4); prf=arg(5)
    rounds=arg(6); dk=arg(7); dklen=arg(8)
    pw_b=rd(pw,pwlen) if pwlen else b""
    salt_b=rd(salt,saltlen) if saltlen else b""
    h=PRF.get(prf,'sha1')
    try: key=hashlib.pbkdf2_hmac(h,pw_b,salt_b,rounds or 1,dklen or 16)
    except Exception as e: key=b""; print("  [PBKDF2 error]",e)
    if dk and key: wr(dk,key)
    rec=dict(pw=pw_b.decode('latin1','replace'),salt=salt_b.hex(),rounds=rounds,prf=h,dklen=dklen,key=key.hex())
    behavior["pbkdf"].append(rec)
    print(f"  [PBKDF2] prf={h} rounds={rounds} dklen={dklen} pw={pw_b!r} salt={salt_b.hex()} -> key={key.hex()}")
    do_ret(0)
def impl_cccrypt():
    op=arg(0); alg=arg(1); opts=arg(2); key=arg(3); keylen=arg(4); iv=arg(5)
    din=arg(6); dinlen=arg(7); dout=arg(8); doutavail=arg(9); doutmoved=arg(10)
    key_b=rd(key,keylen) if (key and keylen) else b""
    ct=rd(din,dinlen) if (din and dinlen) else b""
    iv_b=rd(iv,8 if alg in(1,2) else 16) if iv else None
    ecb=bool(opts&2); pad=bool(opts&1)
    pt=None; algn={0:'AES',1:'DES',2:'3DES',4:'RC4'}.get(alg,str(alg))
    try:
        if alg==2:   c=DES3.new(key_b,DES3.MODE_ECB if ecb else DES3.MODE_CBC,**({} if ecb else {'iv':iv_b}))
        elif alg==0: c=AES.new(key_b,AES.MODE_ECB if ecb else AES.MODE_CBC,**({} if ecb else {'iv':iv_b}))
        elif alg==1: c=DES.new(key_b,DES.MODE_ECB if ecb else DES.MODE_CBC,**({} if ecb else {'iv':iv_b}))
        elif alg==4: c=ARC4.new(key_b)
        else: raise ValueError("alg %d"%alg)
        raw=c.decrypt(ct) if op==1 else c.encrypt(ct)
        pt=pkcs7_unpad(raw) if (pad and op==1) else raw
    except Exception as e:
        pt=b""; print("  [CCCrypt error]",e)
    if dout and pt is not None: wr(dout, pt[:doutavail] if doutavail else pt)
    if doutmoved: w64(doutmoved, len(pt) if pt else 0)
    rec=dict(op=op,alg=algn,opts=opts,key=key_b.hex(),iv=(iv_b.hex() if iv_b else None),
             ct=ct.hex(),pt=(pt.decode('latin1','replace') if pt else None))
    behavior["cccrypt"].append(rec)
    print(f"  [CCCrypt] {'DEC' if op==1 else 'ENC'} alg={algn} ecb={ecb} pad={pad} keylen={keylen} ctlen={dinlen}")
    print(f"            key={key_b.hex()} iv={iv_b.hex() if iv_b else None}")
    print(f"            PLAINTEXT({len(pt) if pt else 0}) = {pt!r}")
    do_ret(0)

# ---- synthetic filesystem for directory_iterator driving ----
# libc++ file_type: regular=1, directory=2. directory_entry layout we emulate:
#   +0 : path (std::string, full path)
#   +72: cached file_type byte
#   +73: cache-state byte (must have a bit in mask 0x53=={0,1,4,6} set so the
#        loop uses the cached +72 type instead of calling __status).
# We hand back a small synthetic listing per opened directory so the malware's
# browser/wallet/Keychain walking loops actually iterate.
SYNTH={
 # browser roots under ~/Library/Application Support
 b"/Users/victim/Library/Application Support/Google/Chrome/Default":
    [(b"Login Data",1),(b"Cookies",1),(b"Web Data",1),(b"Local Storage",2),
     (b"Local Extension Settings",2)],
 b"/Users/victim/Library/Application Support/Google/Chrome":
    [(b"Default",2),(b"Profile 1",2),(b"Local State",1)],
 b"/Users/victim/Library/Application Support/BraveSoftware/Brave-Browser/Default":
    [(b"Login Data",1),(b"Cookies",1),(b"Web Data",1),(b"Local Extension Settings",2)],
 b"/Users/victim/Library/Application Support/BraveSoftware/Brave-Browser":
    [(b"Default",2),(b"Local State",1)],
 # Chrome/Brave per-extension dirs (MetaMask + other wallet extension ids)
 b"/Users/victim/Library/Application Support/Google/Chrome/Default/Local Extension Settings":
    [(b"nkbihfbeogaeaoehlefnkodbefgpgknn",2),   # MetaMask
     (b"fhbohimaelbohpjbbldcngcnapndodjp",2),   # Binance
     (b"hnfanknocfeofbddgcijnmhnfnkdnaad",2),   # Coinbase Wallet
     (b"bfnaelmomeimhlpmgjnjophhpkkoljpa",2),   # Phantom
     (b"egjidjbpglichdcondbcbdnbeeppgdph",2)],  # Trust Wallet
 b"/Users/victim/Library/Application Support/Google/Chrome/Default/Local Extension Settings/nkbihfbeogaeaoehlefnkodbefgpgknn":
    [(b"000003.log",1),(b"CURRENT",1),(b"LOCK",1),(b"MANIFEST-000001",1)],
 # Firefox profiles
 b"/Users/victim/Library/Application Support/Firefox/Profiles":
    [(b"abcd1234.default-release",2),(b"wxyz5678.default",2)],
 b"/Users/victim/Library/Application Support/Firefox/Profiles/abcd1234.default-release":
    [(b"key4.db",1),(b"logins.json",1),(b"cookies.sqlite",1),(b"cert9.db",1)],
 # desktop wallet apps
 b"/Users/victim/Library/Application Support/Exodus":
    [(b"exodus.wallet",2),(b"window-state.json",1)],
 b"/Users/victim/Library/Application Support/Exodus/exodus.wallet":
    [(b"passphrase.json",1),(b"seed.seco",1),(b"info.seco",1)],
 b"/Users/victim/Library/Application Support/Electrum":
    [(b"wallets",2),(b"config",1)],
 b"/Users/victim/Library/Application Support/Electrum/wallets":
    [(b"default_wallet",1)],
 b"/Users/victim/Library/Application Support/Coinbase":
    [(b"wallets",2)],
 # Keychains
 b"/Users/victim/Library/Keychains":
    [(b"login.keychain-db",1),(b"login.keychain",1),
     (b"3F8A2B1C-0000-0000-0000-000000000000",2)],
 # Apple Notes
 b"/Users/victim/Library/Group Containers/group.com.apple.notes":
    [(b"NoteStore.sqlite",1),(b"NoteStore.sqlite-wal",1),(b"NoteStore.sqlite-shm",1),(b"Accounts",2)],
}
def list_dir(root):
    # exact match, else generic 2-entry listing so any walk makes progress
    ents=SYNTH.get(root)
    if ents is None:
        ents=[(b"file1.dat",1),(b"subdir",2)]
    return ents
# Iterators are copied around (shared_ptr), so we key state by the IMPL POINTER
# stored in this[0] (the iterator's __imp_), not by the object's address.
# impl id -> {"root":bytes,"entries":[(name,type)],"idx":int,"entry":addr}
ITERS={}; _iid=[0x700000000]
def make_entry(full,ftype):
    # allocate a directory_entry: path string @+0, type@+72, cache-state@+73
    base=halloc(128); wr(base,b"\x00"*128)
    str_write(base, full)            # +0 path (string)
    wr(base+72, bytes([ftype&0xff])) # cached file_type
    wr(base+73, bytes([0x02]))       # cache-state: bit1 set (in mask 0x53) -> use cached +72
    return base
def iter_open(this, root):
    root=root.rstrip(b"/")
    if not root: root=b"/Users/victim"
    behavior["dir_roots"].append(root)
    print(f"  [DIR-ITER] open {root.decode('latin1','replace')}")
    iid=_iid[0]; _iid[0]+=0x1000
    st={"root":root,"entries":list_dir(root),"idx":-1,"id":iid}
    ITERS[iid]=st
    wr(this,b"\x00"*24)            # clear __imp_/shared_count/state byte
    w64(this,iid); w64(this+8,0)   # __imp_=iid, shared_count=0 (skip refcount path)
    _set_current(st)               # point idx at first entry
    # if dir is empty, mark end
    if st["idx"]>=len(st["entries"]): w64(this,0)
def _set_current(st):
    st["idx"]+=1
    if st["idx"]<len(st["entries"]):
        name,ftype=st["entries"][st["idx"]]
        st["entry"]=make_entry(st["root"]+b"/"+name, ftype)
def iter_deref(this):
    iid=u64(this); st=ITERS.get(iid)
    if st is None or "entry" not in st:
        e=make_entry(b"/Users/victim/_end_",1); return e
    return st["entry"]
def iter_advance(this):
    iid=u64(this); st=ITERS.get(iid)
    if st is None: w64(this,0); return
    _set_current(st)
    if st["idx"]>=len(st["entries"]):
        w64(this,0)   # __imp_ = 0 -> 'end' iterator, loop terminates
        ITERS.pop(iid,None)

def note_cmd(kind,cmd):
    behavior[kind].append(cmd)
    tag="osascript" if b"osascript" in cmd else kind
    print(f"  [{kind}] {cmd.decode('latin1','replace')[:400]}")
    if b"osascript" in cmd: behavior["osascript"].append(cmd.decode('latin1','replace'))

hist=[]
def hook(uc,address,size,user):
    icount[0]+=1
    if icount[0]%4000000==0:
        print(f"  .. ic={icount[0]} rip={hex(address)} popen={len(behavior['popen'])}",flush=True)
    if icount[0]>MAXI: uc.emu_stop(); return
    if address==SENTINEL: do_ret(0); return
    # derail detection: legit code only in __text [IMAGE,IMAGE+0x47000)
    if not (IMAGE<=address<IMAGE+0x47000):
        print(f"  [DERAIL] off-image rip={hex(address)} ic={icount[0]}")
        print("   last in-image RIPs:", [hex(x) for x in hist[-16:]])
        uc.emu_stop(); return
    hist.append(address)
    if len(hist)>32: hist.pop(0)
    sym=stubmap.get(address)
    if sym is None: return
    s=sym
    # ---- crypto (CommonCrypto) ----
    if s=="_CCKeyDerivationPBKDF": impl_pbkdf(); return
    if s=="_CCCrypt": impl_cccrypt(); return
    # ---- memory / libc ----
    if s in("__Znwm","__Znam"): do_ret(halloc(arg(0) or 32)); return
    if s in("__ZdlPv","__ZdaPv","__ZdlPvm","__ZdaPvm"): do_ret(0); return
    if s in("_memcpy","_memmove"):
        d,sr,n=arg(0),arg(1),min(arg(2),0x4000000)
        try:
            if n: wr(d,rd(sr,n))
        except Exception: pass
        do_ret(d); return
    if s=="_memset":
        d,c,n=arg(0),arg(1),min(arg(2),0x4000000)
        try:
            if n: wr(d,bytes([c&0xff])*n)
        except Exception: pass
        do_ret(d); return
    if s=="___bzero":
        d,n=arg(0),min(arg(1),0x4000000)
        try:
            if n: wr(d,b"\x00"*n)
        except Exception: pass
        do_ret(0); return
    if s=="_mmap":
        ln=min(arg(1) or 0x1000,0x4000000); p=halloc(ln); wr(p,b"\x00"*ln); do_ret(p); return
    if s=="_munmap": do_ret(0); return
    if s=="_fstat$INODE64" or s=="_fstat" or s=="_stat$INODE64" or s=="_lstat$INODE64":
        if not s.startswith("_fstat"):
            try:
                p=cstr(arg(0))
                if p: behavior["opened"].append(p); print(f"  [stat] {p.decode('latin1','replace')}")
            except Exception: pass
        sb=arg(1)
        try: wr(sb, b"\x00"*144)   # zeroed stat -> st_size 0
        except Exception: pass
        do_ret(0); return
    if s=="_memcmp":
        x=rd(arg(0),arg(2)); y=rd(arg(1),arg(2)); do_ret(0 if x==y else(1 if x>y else (1<<64)-1)); return
    if s=="_memchr":
        b=rd(arg(0),arg(2)); i=b.find(arg(1)&0xff); do_ret(arg(0)+i if i>=0 else 0); return
    if s=="_strlen": do_ret(len(cstr(arg(0)))); return
    if s=="____chkstk_darwin": do_ret(); return
    if s=="___stack_chk_fail": do_ret(0); return
    if s=="___error": do_ret(ERRNO); return
    if s=="_getenv":
        nm=cstr(arg(0))
        do_ret({b"HOME":_home,b"TMPDIR":_tmp,b"USER":_user,b"LOGNAME":_user}.get(nm,0)); return
    # ---- process / io ----
    if s=="_fork": do_ret(0); return
    if s=="_setsid": do_ret(0); return
    if s=="_getuid": do_ret(501); return
    if s=="_getpwuid": do_ret(PASSWD); return
    if s=="_system": note_cmd("system",cstr(arg(0))); do_ret(0); return
    if s=="_popen":
        cmd=cstr(arg(0)); note_cmd("popen",cmd)
        fp=0x600000000+len(behavior["popen"])
        # canned output so loops (password nag, validation, reads) terminate
        low=cmd.lower()
        if b"display dialog" in low or b"osascript" in low:
            out=b"FakeUserPassw0rd!\n"
        elif b"dscl" in low or b"authonly" in low or b"dsexport" in low:
            out=b""                      # auth success (no error text)
        elif b"system_profiler" in low:
            out=b"Model Name: MacBook Pro\nSerial Number: C02FAKE0XXXX\nmacOS: 15.0\n"
        elif b"whoami" in low:
            out=b"victim\n"
        else:
            out=b""
        POUT[fp]=[bytearray(out),0]
        do_ret(fp); return
    if s=="_fgets":
        sbuf,size,fp=arg(0),arg(1),arg(2); st=POUT.get(fp)
        if not st or st[1]>=len(st[0]): do_ret(0); return
        data,pos=st; nl=data.find(b"\n",pos)
        end=(nl+1) if nl>=0 else len(data); end=min(end,pos+size-1)
        chunk=bytes(data[pos:end]); st[1]=end; wr(sbuf,chunk+b"\x00"); do_ret(sbuf); return
    if s=="_fread":
        ptr,sz,nm,fp=arg(0),arg(1),arg(2),arg(3); st=POUT.get(fp); tot=sz*nm
        if not st or st[1]>=len(st[0]) or tot==0: do_ret(0); return
        data,pos=st; chunk=bytes(data[pos:pos+tot]); st[1]+=len(chunk); wr(ptr,chunk); do_ret(len(chunk)//max(sz,1)); return
    if s in("_pclose","_fclose","_fflush","_fseek","_fseeko","_ftello","_setbuf","_close","_rewind"): do_ret(0); return
    if s=="_fopen":
        p=cstr(arg(0)); behavior["opened"].append(p); print(f"  [fopen] {p.decode('latin1','replace')}")
        do_ret(0x600000000); return
    if s=="_fwrite": do_ret(arg(2)); return
    if s in("_open","_open$NOCANCEL"):
        p=cstr(arg(0)); behavior["opened"].append(p); print(f"  [open ] {p.decode('latin1','replace')}")
        do_ret(7); return
    if s=="_fputs": do_ret(0); return
    # ---- exceptions ----
    if s=="___cxa_allocate_exception": do_ret(halloc(arg(0) or 128)); return
    if s in("___cxa_free_exception","___cxa_begin_catch","___cxa_end_catch"): do_ret(0); return
    if s=="__ZNSt3__115system_categoryEv": do_ret(FACET); return
    if s=="__ZNSt13runtime_errorC1EPKc" or s=="__ZNSt13runtime_errorC1ERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEE":
        do_ret(arg(0)); return
    if s in("___cxa_throw","__Unwind_Resume","___cxa_rethrow","__ZSt9terminatev","___cxa_pure_virtual"):
        behavior["throws"].append(icount[0]); print(f"  [throw {s} @ic{icount[0]}]")
        if SWALLOW_THROW and len(behavior["throws"])<=MAX_THROWS:
            # swallow the exception: return 0 to caller so the walk continues toward CCCrypt
            do_ret(0); return
        uc.emu_stop(); do_ret(0); return
    # ---- std::string ----
    Pre="__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE"
    if s.startswith(Pre):
        m=s[len(Pre):]
        if m.startswith("6appendEPKcm"):
            this,p,n=arg(0),arg(1),arg(2); str_write(this,str_read(this)+rd(p,n)); do_ret(this); return
        if m.startswith("9push_backEc"):
            this,c=arg(0),arg(1)&0xff; str_write(this,str_read(this)+bytes([c])); do_ret(this); return
        if m.startswith("6insertEmPKcm"):
            this,pos,p,n=arg(0),arg(1),arg(2),arg(3); cur=str_read(this); str_write(this,cur[:pos]+rd(p,n)+cur[pos:]); do_ret(this); return
        if m.startswith("aSERKS5_"):
            this,o=arg(0),arg(1); str_write(this,str_read(o)); do_ret(this); return
        if "__init_copy_ctor_external" in m:
            this,p,n=arg(0),arg(1),arg(2); str_write(this,rd(p,n)); do_ret(this); return
        if m.startswith("C2ERKS5_mmRKS4_") or m.startswith("C1ERKS5_mmRKS4_"):
            this,o,pos,n=arg(0),arg(1),arg(2),arg(3); src=str_read(o); str_write(this,src[pos:pos+n]); do_ret(this); return
        if "uninitialized_size_tag" in m:
            this,n=arg(0),arg(1); str_uninit(this,n); do_ret(this); return
        if m.startswith("C2EPKcm") or m.startswith("C1EPKcm"):
            this,p,n=arg(0),arg(1),arg(2); str_write(this,rd(p,n)); do_ret(this); return
        if m.startswith("C2EPKc") or m.startswith("C1EPKc"):
            this,p=arg(0),arg(1); str_write(this,cstr(p)); do_ret(this); return
        if m.startswith("4findEcm"):
            this,c,pos=arg(0),arg(1)&0xff,arg(2); cur=str_read(this); i=cur.find(c,pos if pos!=(1<<64)-1 else 0); do_ret(i if i>=0 else (1<<64)-1); return
        if m.startswith("9__grow_byE"):
            do_ret(0); return   # capacities are pre-inflated; treat as no-op
        if m.startswith("6resizeEm"):
            this,n=arg(0),arg(1); cur=str_read(this); str_write(this,(cur+b"\x00"*n)[:n]); do_ret(this); return
        if m.startswith("7reserveEm"): do_ret(0); return
    # ---- std::operator+ (string concat) ---- (param suffix encodes arg types)
    if s.startswith("__ZNSt3__1plI"):
        res=arg(0)
        if "PKS6_RKS9_" in s or "PKcRKS" in s:        # (char* , string&)
            str_write(res, cstr(arg(1)) + str_read(arg(2)))
        elif "RKS9_PKS6_" in s or "ERKS5_PKc" in s:   # (string&, char*)
            str_write(res, str_read(arg(1)) + cstr(arg(2)))
        elif s.endswith("RKS9_cE") or s.endswith("S5_c") or s.endswith("Ec"):  # (string&, char)
            str_write(res, str_read(arg(1)) + bytes([arg(2)&0xff]))
        elif "cRKS9_" in s or "cERKS5_" in s:         # (char, string&)
            str_write(res, bytes([arg(1)&0xff]) + str_read(arg(2)))
        else:                                          # (string&, string&)
            str_write(res, str_read(arg(1)) + str_read(arg(2)))
        do_ret(res); return
    # ---- const basic_string::find ----
    if s.startswith("__ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE"):
        m=s.split("EEE",1)[1] if "EEE" in s else s
        if "findEcm" in s:
            this,c,pos=arg(0),arg(1)&0xff,arg(2); cur=str_read(this)
            i=cur.find(c, 0 if pos==(1<<64)-1 else pos); do_ret(i if i>=0 else (1<<64)-1); return
        if "findEPKcmm" in s:
            this,p,pos,n=arg(0),arg(1),arg(2),arg(3); cur=str_read(this); sub=rd(p,n)
            i=cur.find(sub, 0 if pos==(1<<64)-1 else pos); do_ret(i if i>=0 else (1<<64)-1); return
        # const accessors -> data ptr / size
        do_ret(0); return
    # ---- to_string ----
    if s in("__ZNSt3__19to_stringEj","__ZNSt3__19to_stringEi"):
        out=arg(0); v=arg(1)&0xffffffff
        if s.endswith("Ei") and v>=0x80000000: v-=0x100000000
        str_write(out,str(v).encode()); do_ret(out); return
    if s in("__ZNSt3__19to_stringEm","__ZNSt3__19to_stringEy"):
        out=arg(0); str_write(out,str(arg(1)).encode()); do_ret(out); return
    # ---- vector<uchar> ----
    if s.startswith("__ZNSt3__16vectorIhNS_9allocatorIhEEE"):
        do_ret(0); return
    # ---- filesystem ----
    if "filesystem4path" in s:
        # path ctor variants: rdi=this(path; string at +0)
        if "C2" in s or "C1" in s:
            this=arg(0)
            if "IPc" in s:  # from char* const&
                pp=arg(1); cp=u64(pp); str_write(this,cstr(cp))
            elif "INS" in s:  # from string/path
                o=arg(1); str_write(this,str_read(o))
            else:
                str_write(this,b"")
            do_ret(this); return
        # these return a string_view {rax=ptr, rdx=len} over a path component
        if "__filename" in s or "__extension" in s or "__parent_path" in s or "__root_directory" in s:
            p=str_read(arg(0))
            if "__filename" in s:        comp=p.rsplit(b"/",1)[-1]
            elif "__extension" in s:
                base=p.rsplit(b"/",1)[-1]; comp=(b"."+base.rsplit(b".",1)[1]) if (b"." in base and not base.startswith(b".")) else b""
            elif "__parent_path" in s:   comp=p.rsplit(b"/",1)[0] if b"/" in p else b""
            else:                        comp=b"/" if p.startswith(b"/") else b""
            buf=halloc(len(comp)+1); wr(buf,comp+b"\x00")
            uc.reg_write(UC_X86_REG_RDX,len(comp)); do_ret(buf); return
        if "lexically" in s or "__compare" in s:
            do_ret(0); return
    if "filesystemdv" in s:  # operator/ (path,path)
        res,a,b=arg(0),arg(1),arg(2); pa=str_read(a); pb=str_read(b)
        joined = pa + (b"" if pa.endswith(b"/") else b"/") + pb.lstrip(b"/")
        str_write(res,joined); do_ret(res); return
    if "8relative" in s:  # relative(path, base) -> writes path string to rdi
        res,a,b=arg(0),arg(1),arg(2); pa=str_read(a); pb=str_read(b)
        rel = pa[len(pb):].lstrip(b"/") if pa.startswith(pb) else pa.rsplit(b"/",1)[-1]
        str_write(res, rel or b"."); do_ret(res); return
    if "__temp_directory_path" in s:
        out=arg(0); str_write(out,b"/tmp"); do_ret(out); return
    if "__status" in s:
        # status(path&, error_code*) -> file_status; first byte = file_type.
        # Heuristic: no extension => directory(2), else regular(1).
        try:
            p=str_read(arg(1)); base=p.rsplit(b"/",1)[-1]
            ft=1 if (b"." in base and not base.startswith(b".")) else 2
        except Exception: ft=1
        out=arg(0)
        try: wr(out, bytes([ft])+b"\x00"*15)
        except Exception: pass
        do_ret(out); return
    if any(k in s for k in("__create_director","__remove","__copy_file","__weakly_canonical","__rename","__file_size","__last_write")):
        # benign: report success/empty
        do_ret(0); return
    if "recursive_directory_iterator" in s:
        if "C1" in s or "C2" in s:           # rdi=this, rsi=path&
            iter_open(arg(0), str_read(arg(1))); do_ret(arg(0)); return
        if "__dereference" in s:  do_ret(iter_deref(arg(0))); return
        if "__increment" in s:    iter_advance(arg(0)); do_ret(arg(0)); return
        if "5depth" in s:         do_ret(0); return
        do_ret(0); return
    if "directory_iterator" in s:
        if "C1" in s or "C2" in s:           # rdi=this, rsi=path&
            iter_open(arg(0), str_read(arg(1))); do_ret(arg(0)); return
        if "__dereference" in s:  do_ret(iter_deref(arg(0))); return
        if "__increment" in s:    iter_advance(arg(0)); do_ret(arg(0)); return
        do_ret(0); return
    # ---- iostream / locale (no-op, capture writes) ----
    if "basic_ifstream" in s and ("C1" in s or "C2" in s):
        this=arg(0)
        try:
            path=str_read(arg(1))
            if path: behavior["opened"].append(path); print(f"  [ifstream-read] {path.decode('latin1','replace')}")
        except Exception: pass
        try: w64(this,VTPTR)
        except Exception: pass
        do_ret(this); return
    if "basic_ofstream" in s and ("C1" in s or "C2" in s):
        this=arg(0); wr(this,b"\x00"*8); w64(this,VTPTR)  # vtable so [vtable-24]=0
        # capture target path from arg1 (path&)
        try: path=str_read(arg(1))
        except Exception: path=b"?"
        ofbufs[this]=[path,bytearray()]
        do_ret(this); return
    if "__put_character_sequence" in s:
        os_=arg(0); p=arg(1); n=arg(2)
        data=rd(p,n)
        # ostream subobj addr == object base (we set [vtable-24]=0)
        ofbufs.setdefault(os_,[b"?",bytearray()])[1].extend(data)
        do_ret(os_); return
    if any(k in s for k in("basic_ostream","basic_ofstream","basic_filebuf","basic_ios","ios_base","basic_istream","random_device","6locale","9has_facet","9use_facet","bad_cast")):
        # most return their object (rdi) or 0; has_facet -> 1; use_facet -> FACET
        if "has_facet" in s: do_ret(1); return
        if "use_facet" in s: do_ret(FACET); return
        do_ret(arg(0)); return
    # ---- default ----
    unimpl[s]=unimpl.get(s,0)+1
    if unimpl[s]==1: print(f"  [UNIMPL] {s}")
    do_ret(0); return

def unmapped(uc,access,address,size,value,user):
    try: uc.mem_map(address&~0xfff,0x8000); return True
    except: return False
uc.hook_add(UC_HOOK_CODE,hook)
uc.hook_add(UC_HOOK_MEM_READ_UNMAPPED|UC_HOOK_MEM_WRITE_UNMAPPED|UC_HOOK_MEM_FETCH_UNMAPPED,unmapped)

# AVX trap-emulate (vmovups/vmovdqu ymm)
md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_64); md.detail=True
def ymm_get(c): return uc.reg_read(UC_X86_REG_YMM0+(c-csx86.X86_REG_YMM0)).to_bytes(32,'little')
def ymm_set(c,b): uc.reg_write(UC_X86_REG_YMM0+(c-csx86.X86_REG_YMM0),int.from_bytes(b[:32],'little'))
CS2UC={getattr(csx86,n):getattr(sys.modules['unicorn.x86_const'],"UC_"+n) for n in dir(csx86) if n.startswith("X86_REG_") and hasattr(sys.modules['unicorn.x86_const'],"UC_"+n)}
def ea(insn,m):
    a=0
    if m.base: a+= insn.address+insn.size if m.base==csx86.X86_REG_RIP else uc.reg_read(CS2UC[m.base])
    if m.index: a+=uc.reg_read(CS2UC[m.index])*m.scale
    return (a+m.disp)&0xffffffffffffffff
def do_avx(rip):
    insn=next(md.disasm(rd(rip,16),rip))
    if insn.mnemonic not in("vmovups","vmovdqu","vmovdqa","vmovaps"): raise RuntimeError(f"{insn.mnemonic} {insn.op_str} @{hex(rip)}")
    d,sc=insn.operands[0],insn.operands[1]
    v=ymm_get(sc.reg) if sc.type==csx86.X86_OP_REG else rd(ea(insn,sc.mem),32)
    if d.type==csx86.X86_OP_REG: ymm_set(d.reg,v)
    else: wr(ea(insn,d.mem),v)
    return rip+insn.size

argv=halloc(32); pn=halloc(16); wr(pn,b"/tmp/Dezuboh\x00"); w64(argv,pn); w64(argv+8,0)
uc.reg_write(UC_X86_REG_RDI,1); uc.reg_write(UC_X86_REG_RSI,argv)
SENT=0xdead0000; w64(reg(UC_X86_REG_RSP),SENT)
MAXI=int(sys.argv[1]) if len(sys.argv)>1 else 40_000_000
SWALLOW_THROW=("--swallow" in sys.argv)   # try to push past C++ throws to reach CCCrypt
MAX_THROWS=200
ENTRY=0x10000358b; rip=ENTRY; avx=[0]
print(f"=== emulate main (max {MAXI} insn) ===")
while True:
    if icount[0]>=MAXI: print("** budget"); break
    try:
        uc.emu_start(rip,SENT,count=MAXI-icount[0]); print("** reached sentinel/return"); break
    except UcError as e:
        cur=reg(UC_X86_REG_RIP)
        if e.errno==UC_ERR_INSN_INVALID:
            try: rip=do_avx(cur); avx[0]+=1; continue
            except Exception as ex: print("avx fail:",ex,"@",hex(cur)); break
        # heal: if the fault is at a stub (a hook's mem op faulted), force-return 0 and resume
        if cur in stubmap:
            k=("uc",stubmap[cur])
            if k not in unimpl: unimpl[k]=1; print(f"  [HEAL-uc] {stubmap[cur]} {e} -> ret 0")
            try:
                rsp=reg(UC_X86_REG_RSP); ret=u64(rsp)
                uc.reg_write(UC_X86_REG_RSP,rsp+8); uc.reg_write(UC_X86_REG_RAX,0); rip=ret; continue
            except Exception: pass
        print("UcErr:",e,"@",hex(cur),"ic",icount[0]); break
    except Exception as e:
        cur=reg(UC_X86_REG_RIP)
        sym=stubmap.get(cur,"?")
        k=("he",sym)
        if k not in unimpl: unimpl[k]=1; print(f"  [HEAL] {sym} {e!r} -> ret 0")
        # force-return 0 from the offending stub, then resume
        try:
            rsp=reg(UC_X86_REG_RSP); ret=u64(rsp)
            uc.reg_write(UC_X86_REG_RSP,rsp+8); uc.reg_write(UC_X86_REG_RAX,0)
            rip=ret; continue
        except Exception:
            print("unrecoverable @",hex(cur)); break

print(f"\n=== ic={icount[0]} avx={avx[0]} system={len(behavior['system'])} popen={len(behavior['popen'])} files={len(ofbufs)} ===")
print(f"=== dir_roots={len(behavior['dir_roots'])} opened={len(behavior['opened'])} cccrypt={len(behavior['cccrypt'])} pbkdf={len(behavior['pbkdf'])} ===")
# dump file writes
for base,(path,buf) in ofbufs.items():
    if buf: print(f"  [FILE WRITE] {path.decode('latin1','replace')} <= {bytes(buf)[:200]!r}")
# de-dup and dump touched paths
def dedup(seq):
    out=[]; seen=set()
    for x in seq:
        x=x.decode('latin1','replace') if isinstance(x,(bytes,bytearray)) else x
        if x not in seen: seen.add(x); out.append(x)
    return out
roots=dedup(behavior["dir_roots"]); opened=dedup(behavior["opened"])
print("\n--- DIRECTORY ROOTS WALKED ---");  [print("  "+r) for r in roots]
print("--- FILES OPENED/STATTED ---");      [print("  "+o) for o in opened]
behj={k:[ (x.decode('latin1','replace') if isinstance(x,(bytes,bytearray)) else x) for x in v] for k,v in behavior.items() if k not in("cccrypt","pbkdf")}
behj["files_written"]=[{"path":p.decode('latin1','replace'),"data":bytes(b)[:500].decode('latin1','replace')} for p,b in ofbufs.values() if b]
behj["cccrypt"]=behavior["cccrypt"]; behj["pbkdf"]=behavior["pbkdf"]
behj["dir_roots"]=roots; behj["opened"]=opened
json.dump(behj,open("behavior.json","w"),indent=1)
print("unimpl:",dict(sorted(unimpl.items(),key=lambda x:-x[1])[:15]))
