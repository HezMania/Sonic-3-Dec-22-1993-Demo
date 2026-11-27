"""Read plain Macro AS .p records; no sound recompression or byte repair."""
import struct
def read_image(path,size):
    b=path.read_bytes()
    if b[:2]!=b'\x89\x14':raise ValueError('Invalid AS object signature')
    out=bytearray([255])*size;seen=bytearray(size);p=2
    while p<len(b):
        head=b[p];p+=1
        if head==0:break
        if head==0x80:p+=4;continue
        if head==0x81:
            cpu,seg,gran=b[p:p+3];p+=3
            if seg!=1 or gran!=1:raise ValueError('Unsupported AS segment')
        elif head>0x81:raise ValueError('Unsupported AS record')
        start,length=struct.unpack_from('<IH',b,p);p+=6
        if start+length>size:raise ValueError('AS record exceeds requested image')
        if any(seen[start:start+length]):raise ValueError('Overlapping AS records')
        out[start:start+length]=b[p:p+length];seen[start:start+length]=b'\1'*length;p+=length
    if not all(seen):raise ValueError('AS image contains uncovered bytes')
    return bytes(out)
