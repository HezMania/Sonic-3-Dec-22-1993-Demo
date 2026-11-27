"""Strict Motorola 68000 decoder for this preservation project.

No 68010/020 extensions. Every emitted instruction is independently checked by
Macro AS against the source bytes during project verification.
"""
from dataclasses import dataclass, field
import struct

COND = ['t','f','hi','ls','cc','cs','ne','eq','vc','vs','pl','mi','ge','lt','gt','le']
def signed(n,bits): return n-(1<<bits) if n&(1<<(bits-1)) else n
def hx(n): return ('-$%X'%(-n)) if n<0 else ('$%X'%n)

@dataclass
class Insn:
    address: int
    size: int
    mnemonic: str
    operands: str
    raw: bytes
    refs: list = field(default_factory=list)
    targets: list = field(default_factory=list)
    stop: bool = False
    indirect: bool = False
    # Extension-byte positions which change with relocation.
    reloc: list = field(default_factory=list)
    def text(self): return self.mnemonic + ('\t'+self.operands if self.operands else '')

class DecodeError(Exception): pass

class Decoder:
    def __init__(self,data): self.data=data
    def decode(self,addr):
        self.start=addr; self.p=addr; self.refs=[]; self.targets=[]; self.reloc=[]
        self.stop=False; self.indirect=False
        try:
            op=self.w(); m,args=self.opcode(op)
            return Insn(addr,self.p-addr,m,args,self.data[addr:self.p],self.refs,self.targets,self.stop,self.indirect,self.reloc)
        except (IndexError,struct.error,DecodeError): return None
    def w(self):
        x=struct.unpack_from('>H',self.data,self.p)[0]; self.p+=2; return x
    def l(self): return (self.w()<<16)|self.w()
    def rel(self,start,length): self.reloc.extend(range(start-self.start,start-self.start+length))
    def ref(self,n,kind):
        self.refs.append((n,kind)); return hx(n)
    def imm(self,size):
        pos=self.p; n=self.l() if size=='l' else self.w()
        if size=='b' and n>255: raise DecodeError('noncanonical immediate padding')
        if size=='l' and 0x200<=n<len(self.data): self.rel(pos,4); return '#'+self.ref(n,'immediate')
        return '#'+hx(n)
    def ea(self,code,size='w',control=False,dest=False):
        mode,reg=code>>3,code&7; self.last_target=None
        if control and (mode<2 or mode in (3,4) or mode==7 and reg>3): raise DecodeError('control EA')
        if dest and mode==7 and reg>1: raise DecodeError('destination EA')
        if mode==0: return 'd%d'%reg
        if mode==1:
            if size=='b': raise DecodeError('byte An')
            return 'a%d'%reg
        if mode==2: return '(a%d)'%reg
        if mode==3: return '(a%d)+'%reg
        if mode==4: return '-(a%d)'%reg
        if mode==5: return hx(signed(self.w(),16))+'(a%d)'%reg
        if mode==6 or mode==7 and reg==3:
            pos=self.p; ext=self.w()
            if ext&0x0700: raise DecodeError('not a 68000 index extension')
            idx=('a' if ext&0x8000 else 'd')+str((ext>>12)&7)+('.l' if ext&0x800 else '.w')
            disp=signed(ext&255,8)
            if mode==7:
                target=pos+disp; self.rel(pos+1,1)
                return self.ref(target,'pc_index')+'(pc,'+idx+')'
            return hx(disp)+'(a%d,'%reg+idx+')'
        if mode!=7: raise DecodeError('EA')
        if reg==0:
            n=self.w(); target=signed(n,16)&0xffffffff; self.last_target=target
            if n<0x8000: self.rel(self.p-2,2)
            return '('+self.ref(target,'abs_w')+').w'
        if reg==1:
            pos=self.p; n=self.l(); self.last_target=n
            if n<len(self.data): self.rel(pos,4)
            return '('+self.ref(n,'abs_l')+').l'
        if reg==2:
            pos=self.p; n=pos+signed(self.w(),16); self.last_target=n; self.rel(pos,2)
            return self.ref(n,'pc')+'(pc)'
        if reg==4 and not dest: return self.imm(size)
        raise DecodeError('EA')
    def sz(self,bits):
        if bits==3: raise DecodeError('size')
        return 'bwl'[bits]
    def opcode(self,op):
        top=op>>12; reg=(op>>9)&7; ea=op&63; mode=ea>>3; low=ea&7
        if top in (1,2,3):
            size={1:'b',2:'l',3:'w'}[top]
            src=self.ea(ea,size); dstcode=((op>>6)&7)*8+reg
            dst=self.ea(dstcode,size,dest=True)
            return ('movea.' if dstcode>>3==1 else 'move.')+size,src+','+dst
        if top==0:
            if (op&0xf138)==0x0108:
                size='l' if op&0x40 else 'w'; mem=hx(signed(self.w(),16))+'(a%d)'%low
                args=('d%d,'%reg+mem) if op&0x80 else (mem+',d%d'%reg)
                return 'movep.'+size,args
            if op&0x100 or op&0xff00==0x0800:
                names=['btst','bchg','bclr','bset']; k=(op>>6)&3
                bit='d%d'%reg if op&0x100 else '#'+hx(self.w())
                if mode==1: raise DecodeError('bit An')
                return names[k],bit+','+self.ea(ea,'l' if mode==0 else 'b',dest=k!=0)
            k=(op>>8)&15; name={0:'ori',2:'andi',4:'subi',6:'addi',10:'eori',12:'cmpi'}.get(k)
            if name is None: raise DecodeError('group0')
            size=self.sz((op>>6)&3); imm=self.imm(size)
            if ea==0x3c and name in ('ori','andi','eori') and size in ('b','w'):
                return name,imm+','+('ccr' if size=='b' else 'sr')
            if mode==1: raise DecodeError('immediate An')
            return name+'.'+size,imm+','+self.ea(ea,size,dest=True)
        if top==4:
            fixed={0x4e70:'reset',0x4e71:'nop',0x4e73:'rte',0x4e75:'rts',0x4e76:'trapv',0x4e77:'rtr',0x4afc:'illegal'}
            if op in fixed:
                self.stop=op in (0x4e73,0x4e75,0x4e77,0x4afc); return fixed[op],''
            if op==0x4e72: self.stop=True; return 'stop',self.imm('w')
            if op&0xfff0==0x4e40: return 'trap','#'+hx(op&15)
            if op&0xfff8==0x4e50: return 'link','a%d,'%low+'#'+hx(signed(self.w(),16))
            if op&0xfff8==0x4e58: return 'unlk','a%d'%low
            if op&0xfff0==0x4e60: return 'move',('usp,a%d'%low if op&8 else 'a%d,usp'%low)
            if op&0xffc0 in (0x4e80,0x4ec0):
                text=self.ea(ea,control=True); self.stop=bool(op&0x40)
                if self.last_target is not None: self.targets.append(self.last_target)
                else: self.indirect=True
                return ('jmp' if self.stop else 'jsr'),text
            if op&0xf1c0==0x41c0: return 'lea',self.ea(ea,control=True)+',a%d'%reg
            if op&0xf1c0==0x4180: return 'chk.w',self.ea(ea)+',d%d'%reg
            if op&0xfff8==0x4840: return 'swap','d%d'%low
            if op&0xffb8==0x4880: return 'ext.'+('l' if op&0x40 else 'w'),'d%d'%low
            if op&0xfb80==0x4880:
                mask=self.w(); size='l' if op&0x40 else 'w'; read=bool(op&0x400)
                if mode<2 or read and mode==4 or not read and mode==3: raise DecodeError('movem EA')
                mem=self.ea(ea,size); regs=[]
                for i in range(16):
                    bit=15-i if mode==4 and not read else i
                    if mask&(1<<bit): regs.append(('d' if i<8 else 'a')+str(i%8))
                if not regs: raise DecodeError('empty movem mask')
                return 'movem.'+size,(mem+','+'/'.join(regs)) if read else ('/'.join(regs)+','+mem)
            if op&0xffc0==0x4840: return 'pea',self.ea(ea,control=True)
            if op&0xffc0==0x4800: return 'nbcd',self.ea(ea,'b',dest=True)
            if op&0xffc0 in (0x40c0,0x44c0,0x46c0):
                a=self.ea(ea,'w',dest=(op&0xffc0)==0x40c0)
                return 'move.w',('sr,'+a if op&0xffc0==0x40c0 else a+','+('ccr' if op&0xffc0==0x44c0 else 'sr'))
            if op&0xffc0==0x4ac0: return 'tas',self.ea(ea,'b',dest=True)
            name={0x4000:'negx',0x4200:'clr',0x4400:'neg',0x4600:'not',0x4a00:'tst'}.get(op&0xff00)
            if name:
                size=self.sz((op>>6)&3)
                if mode==1: raise DecodeError('unary An')
                return name+'.'+size,self.ea(ea,size,dest=True)
            raise DecodeError('group4')
        if top==5:
            sizebits=(op>>6)&3
            if sizebits==3:
                cond=COND[(op>>8)&15]
                if mode==1:
                    pos=self.p; target=pos+signed(self.w(),16); self.targets.append(target); self.rel(pos,2)
                    return 'db'+cond,'d%d,'%low+self.ref(target,'branch')
                return 's'+cond,self.ea(ea,'b',dest=True)
            size=self.sz(sizebits)
            return ('subq.' if op&0x100 else 'addq.')+size,'#%d,'%(reg or 8)+self.ea(ea,size,dest=True)
        if top==6:
            cond=(op>>8)&15; disp=signed(op&255,8); size='s'
            if disp==0: disp=signed(self.w(),16); size='w'; self.rel(self.start+2,2)
            else: self.rel(self.start+1,1)
            target=self.start+2+disp; self.targets.append(target); self.stop=cond==0
            return (['bra','bsr'][cond] if cond<2 else 'b'+COND[cond])+'.'+size,self.ref(target,'branch')
        if top==7:
            if op&0x100: raise DecodeError('moveq')
            return 'moveq','#'+hx(signed(op&255,8))+',d%d'%reg
        if top in (8,9,11,12,13):
            if top in (8,12) and op&0xf1f0 in (0x8100,0xc100):
                name='sbcd' if top==8 else 'abcd'
                return name,('-(a%d),-(a%d)'%(low,reg)) if op&8 else ('d%d,d%d'%(low,reg))
            if top==12 and op&0xf1f8 in (0xc140,0xc148,0xc188):
                mode2=op&0xf8
                return 'exg',(('a%d,a%d'%(reg,low)) if mode2==0x48 else ('d%d,a%d'%(reg,low)) if mode2==0x88 else ('d%d,d%d'%(reg,low)))
            if top in (9,13) and op&0xc0!=0xc0 and op&0xf130 in (0x9100,0xd100):
                size=self.sz((op>>6)&3)
                return ('subx.' if top==9 else 'addx.')+size,('-(a%d),-(a%d)'%(low,reg)) if op&8 else ('d%d,d%d'%(low,reg))
            if top==11 and op&0xc0!=0xc0 and op&0xf138==0xb108:
                return 'cmpm.'+self.sz((op>>6)&3),'(a%d)+,(a%d)+'%(low,reg)
            om=(op>>6)&7
            if top in (8,12) and om in (3,7):
                return ('div' if top==8 else 'mul')+('s' if om==7 else 'u')+'.w',self.ea(ea)+',d%d'%reg
            if top in (9,11,13) and om in (3,7):
                size='w' if om==3 else 'l'
                return {9:'suba.',11:'cmpa.',13:'adda.'}[top]+size,self.ea(ea,size)+',a%d'%reg
            size=self.sz(om&3); name={8:'or',9:'sub',11:'cmp',12:'and',13:'add'}[top]
            if om<4: return name+'.'+size,self.ea(ea,size)+',d%d'%reg
            if top==11: name='eor'
            if mode==1: raise DecodeError('arithmetic dest An')
            return name+'.'+size,'d%d,'%reg+self.ea(ea,size,dest=True)
        if top==14:
            direction='l' if op&0x100 else 'r'
            if op&0xc0==0xc0:
                if op&0x0800: raise DecodeError('68020 bitfield')
                name=['as','ls','rox','ro'][(op>>9)&3]+direction
                if mode<2: raise DecodeError('memory shift EA')
                return name+'.w',self.ea(ea,'w',dest=True)
            name=['as','ls','rox','ro'][(op>>3)&3]+direction
            return name+'.'+self.sz((op>>6)&3),('d%d'%reg if op&0x20 else '#%d'%(reg or 8))+',d%d'%low
        raise DecodeError('not a 68000 instruction')
