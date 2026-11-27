"""Z80 instruction recovery for the uncompressed Sonic 3 sound driver."""
from pathlib import Path
from dataclasses import dataclass
import collections,json,struct,re

@dataclass
class ZInsn:
    address:int
    size:int
    text:str
    targets:list
    refs:list
    stop:bool

class ZDecoder:
    def __init__(self,b):self.b=b
    def byte(self):v=self.b[self.p];self.p+=1;return v
    def word(self):return self.byte()|(self.byte()<<8)
    def imm(self):return '$%02X'%self.byte()
    def address(self,branch=False):
        a=self.word();self.refs.append(a)
        if branch:self.targets.append(a)
        return '$%04X'%a
    def relative(self):
        n=self.byte();n=n-256 if n>=128 else n;t=self.p+n;self.targets.append(t);self.refs.append(t);return '$%04X'%t
    def mem(self):
        if not self.index:return '(hl)'
        if self.disp is None:
            n=self.byte();self.disp=n-256 if n>=128 else n
        return '('+self.index+('+$%X'%self.disp if self.disp>=0 else '-$%X'%(-self.disp))+')'
    def reg(self,n,plain=False):
        if n==6:return self.mem()
        if self.index and not plain and n in (4,5):return self.index+('h' if n==4 else 'l')
        return ['b','c','d','e','h','l','','a'][n]
    def rp(self,p,af=False):return ['bc','de',self.index or 'hl','af' if af else 'sp'][p]
    def decode(self,a):
        self.p=a;self.targets=[];self.refs=[];self.stop=False;self.index=None;self.disp=None
        try:
            op=self.byte()
            if op in (0xdd,0xfd):
                self.index='ix' if op==0xdd else 'iy';op=self.byte()
                if op in (0xdd,0xfd,0xed):return None
            if op==0xcb:
                if self.index:self.mem()
                op=self.byte();x,y,z=op>>6,(op>>3)&7,op&7
                arg=self.mem() if self.index else self.reg(z)
                if x==0:
                    name=['rlc','rrc','rl','rr','sla','sra',None,'srl'][y]
                    if name is None:return None
                    text=name+' '+arg
                else:text=['','bit','res','set'][x]+' %d,'%y+arg
                if self.index and z!=6:
                    # Preserve undocumented DDCB/FDCB forms as data.
                    return None
            elif op==0xed:
                op=self.byte();x,y,z=op>>6,(op>>3)&7,op&7;p,q=y>>1,y&1
                if x==1:
                    if z==0 and y!=6:text='in '+self.reg(y)+',(c)'
                    elif z==1 and y!=6:text='out (c),'+self.reg(y)
                    elif z==2:text=('adc' if q else 'sbc')+' hl,'+self.rp(p)
                    elif z==3:
                        if p==2:return None
                        adr=self.address();text='ld '+(self.rp(p)+',('+adr+')' if q else '('+adr+'),'+self.rp(p))
                    elif z==4 and y==0:text='neg'
                    elif z==5 and y in (0,1):text='reti' if y else 'retn';self.stop=True
                    elif z==6 and y in (0,2,3):text='im '+str({0:0,2:1,3:2}[y])
                    elif z==7 and y<6:text=['ld i,a','ld r,a','ld a,i','ld a,r','rrd','rld'][y]
                    else:return None
                elif x==2 and y>=4 and z<=3:
                    text=[['ldi','cpi','ini','outi'],['ldd','cpd','ind','outd'],['ldir','cpir','inir','otir'],['lddr','cpdr','indr','otdr']][y-4][z]
                else:return None
            else:text=self.base(op)
            if text is None:return None
            return ZInsn(a,self.p-a,text,self.targets,self.refs,self.stop)
        except IndexError:return None
    def base(self,op):
        x,y,z=op>>6,(op>>3)&7,op&7;p,q=y>>1,y&1
        cc=['nz','z','nc','c','po','pe','p','m'];alu=['add a,','adc a,','sub ','sbc a,','and ','xor ','or ','cp ']
        if x==0:
            if z==0:
                if y==0:return 'nop'
                if y==1:return "ex af,af'"
                if y==2:return 'djnz '+self.relative()
                if y==3:self.stop=True;return 'jr '+self.relative()
                return 'jr '+cc[y-4]+','+self.relative()
            if z==1:return 'add '+(self.index or 'hl')+','+self.rp(p) if q else 'ld '+self.rp(p)+','+self.address()
            if z==2:
                if p<2:return 'ld a,('+self.rp(p)+')' if q else 'ld ('+self.rp(p)+'),a'
                adr=self.address();r=(self.index or 'hl') if p==2 else 'a'
                return 'ld '+r+',('+adr+')' if q else 'ld ('+adr+'),'+r
            if z==3:return ('dec ' if q else 'inc ')+self.rp(p)
            if z==4:return 'inc '+self.reg(y)
            if z==5:return 'dec '+self.reg(y)
            if z==6:
                r=self.reg(y);return 'ld '+r+','+self.imm()
            return ['rlca','rrca','rla','rra','daa','cpl','scf','ccf'][y]
        if x==1:
            if y==6 and z==6:return 'halt'
            # H/L remain H/L when paired with an indexed memory operand.
            if self.index and (y==6 or z==6):self.mem()
            return 'ld '+self.reg(y,plain=z==6)+','+self.reg(z,plain=y==6)
        if x==2:return alu[y]+self.reg(z)
        if z==0:return 'ret '+cc[y]
        if z==1:
            if not q:return 'pop '+self.rp(p,True)
            if p==0:self.stop=True;return 'ret'
            if p==1:return 'exx'
            if p==2:self.stop=True;return 'jp ('+(self.index or 'hl')+')'
            return 'ld sp,'+(self.index or 'hl')
        if z==2:return 'jp '+cc[y]+','+self.address(True)
        if z==3:
            if y==0:self.stop=True;return 'jp '+self.address(True)
            if y==1:return None
            if y==2:return 'out ('+self.imm()+'),a'
            if y==3:return 'in a,('+self.imm()+')'
            if y==4:return 'ex (sp),'+(self.index or 'hl')
            if y==5:return 'ex de,hl'
            return 'di' if y==6 else 'ei'
        if z==4:return 'call '+cc[y]+','+self.address(True)
        if z==5:
            if not q:return 'push '+self.rp(p,True)
            if p==0:return 'call '+self.address(True)
            return None
        if z==6:return alu[y]+self.imm()
        self.targets.append(y*8);return 'rst $%02X'%(y*8)

def generate():
    ROOT=Path(__file__).resolve().parents[1]
    b=(ROOT/'Sound/Sonic 3 Z80 Sound Driver.bin').read_bytes();dec=ZDecoder(b)
    # Include reviewed unreachable instruction tails and stack-return callbacks.
    code={};owner={};conflicts=[];todo=collections.deque([0,8,0x18,0x38,0x2C1,0x2DE,0xBCB,0xBDB,0xD4E])
    def walk():
        while todo:
            p=todo.popleft()
            while 0<=p<len(b):
                if p in code:break
                if p in owner:conflicts.append([p,owner[p]]);break
                ins=dec.decode(p)
                if not ins or any(q in owner for q in range(p,p+ins.size)):break
                code[p]=ins
                for q in range(p,p+ins.size):owner[q]=p
                todo.extend(t for t in ins.targets if 0<=t<len(b))
                p+=ins.size
                if ins.stop:break
    walk()
    # RST $18 reads little-endian words. Most callers read frequencies or other
    # data, so only the reviewed JP (HL) dispatch tables are executable roots.
    tables={}
    for a,count in ((0x51C,5),(0xBDF,32),(0xC1F,8)):
        tables[a]=[int.from_bytes(b[p:p+2],'little') for p in range(a,a+count*2,2)]
        todo.extend(tables[a])
    walk()
    labels={0:'Z80_Entry',8:'Z80_ReadPointer',0x18:'Z80_ReadIndexedPointer',0x38:'Z80_Interrupt'}
    for ins in code.values():
        for a in ins.targets+ins.refs:
            if 0<=a<len(b) and (a not in owner or owner[a]==a):labels.setdefault(a,'z%04X'%a)
    for a,ts in tables.items():
        labels.setdefault(a,'zTable_%04X'%a)
        for t in ts:labels.setdefault(t,'z%04X'%t)
    out=['; Sonic 3 demo Z80 driver. ROM $0E6000; loaded at Z80 RAM $0000.','; Decoded entry/control-flow paths; unclassified bytes retained as db.',' cpu z80',' page 0',' org 0'];p=0
    while p<len(b):
        if p in labels:out.append(labels[p]+':')
        if p in code:
            ins=code[p];text=ins.text
            for a in ins.refs:
                if a in labels:text=text.replace('$%04X'%a,labels[a])
            out.append(' '+text+' ; $%04X'%p);p+=ins.size
        else:
            n=1
            while n<16 and p+n<len(b) and p+n not in labels and p+n not in code:n+=1
            out.append(' db '+','.join('$%02X'%x for x in b[p:p+n])+' ; $%04X data'%p);p+=n
    out+=['Z80_DriverEnd:',' if $ <> $1B43','  fatal "Z80 driver size changed"',' endif',' END','']
    (ROOT/'Sound/Z80_Driver.asm').write_text(re.sub(r'\$([0-9A-F]+)',lambda m:'0'+m[1]+'h','\n'.join(out)))
    gaps=[];p=0
    while p<0x1200:
        if p in owner:p+=1;continue
        s=p
        while p<0x1200 and p not in owner:p+=1
        gaps.append([s,p])
    (ROOT/'research/z80_analysis.json').write_text(json.dumps({'instructions':len(code),'code_bytes':len(owner),'total_bytes':len(b),'tables':tables,'conflicts':conflicts,'data_or_untraced_below_1200':gaps},indent=2))
    print('Z80:',len(code),'instructions,',len(owner),'code bytes,',len(conflicts),'overlap conflicts')
if __name__=='__main__':generate()
