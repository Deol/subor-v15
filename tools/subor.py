#!/usr/bin/env python3
"""subor.py — 6502 反汇编 + bank/窗口匹配 工具集 (subor-v15 静态榨取)"""
import re, hashlib

B = 0x4000

def load_rom(path):
    d = open(path, 'rb').read()
    assert d[:4] == b'NES\x1a'
    return d[16:]

def bank_of(body, off):
    return off // B

def file_range(bank):
    return bank * B, (bank + 1) * B

def window_map(body):
    """返回 {md5前16字节hex: [(bank, cpu_addr)]} 用于快照反查"""
    idx = {}
    for bank in range(len(body) // B):
        for sub, cpu in ((0, 0x8000), (0x2000, 0xA000), (0x4000, 0xC000), (0x6000, 0xE000)):
            sig = body[bank*B+sub: bank*B+sub+16].hex()
            idx.setdefault(sig, []).append((bank, cpu))
    return idx

def identify(body, snap_hex):
    sig = bytes.fromhex(snap_hex[:32]).hex()
    return idx_cache.setdefault(body, window_map(body)).get(sig, [])

idx_cache = {}

OPS = {
    0x00:("BRK","imp"),0x01:("ORA","indx"),0x05:("ORA","zp"),0x06:("ASL","zp"),0x08:("PHP","imp"),0x09:("ORA","imm"),0x0A:("ASL","acc"),0x0D:("ORA","abs"),0x0E:("ASL","abs"),
    0x10:("BPL","rel"),0x11:("ORA","indy"),0x15:("ORA","zpx"),0x16:("ASL","zpx"),0x18:("CLC","imp"),0x19:("ORA","aby"),0x1D:("ORA","abx"),0x1E:("ASL","abx"),
    0x20:("JSR","abs"),0x21:("AND","indx"),0x24:("BIT","zp"),0x25:("AND","zp"),0x26:("ROL","zp"),0x28:("PLP","imp"),0x29:("AND","imm"),0x2A:("ROL","acc"),0x2C:("BIT","abs"),0x2D:("AND","abs"),0x2E:("ROL","abs"),
    0x30:("BMI","rel"),0x31:("AND","indy"),0x35:("AND","zpx"),0x36:("ROL","zpx"),0x38:("SEC","imp"),0x39:("AND","aby"),0x3D:("AND","abx"),0x3E:("ROL","abx"),
    0x40:("RTI","imp"),0x41:("EOR","indx"),0x45:("EOR","zp"),0x46:("LSR","zp"),0x48:("PHA","imp"),0x49:("EOR","imm"),0x4A:("LSR","acc"),0x4C:("JMP","abs"),0x4D:("EOR","abs"),0x4E:("LSR","abs"),
    0x50:("BVC","rel"),0x51:("EOR","indy"),0x55:("EOR","zpx"),0x56:("LSR","zpx"),0x58:("CLI","imp"),0x59:("EOR","aby"),0x5D:("EOR","abx"),0x5E:("LSR","abx"),
    0x60:("RTS","imp"),0x61:("ADC","indx"),0x65:("ADC","zp"),0x66:("ROR","zp"),0x68:("PLA","imp"),0x69:("ADC","imm"),0x6A:("ROR","acc"),0x6C:("JMP","ind"),0x6D:("ADC","abs"),0x6E:("ROR","abs"),
    0x70:("BVS","rel"),0x71:("ADC","indy"),0x75:("ADC","zpx"),0x76:("ROR","zpx"),0x78:("SEI","imp"),0x79:("ADC","aby"),0x7D:("ADC","abx"),0x7E:("ROR","abx"),
    0x81:("STA","indx"),0x84:("STY","zp"),0x85:("STA","zp"),0x86:("STX","zp"),0x88:("DEY","imp"),0x8A:("TXA","imp"),0x8C:("STY","abs"),0x8D:("STA","abs"),0x8E:("STX","abs"),
    0x90:("BCC","rel"),0x91:("STA","indy"),0x94:("STY","zpx"),0x95:("STA","zpx"),0x96:("STX","zpy"),0x98:("TYA","imp"),0x99:("STA","aby"),0x9A:("TXS","imp"),0x9D:("STA","abx"),
    0xA0:("LDY","imm"),0xA1:("LDA","indx"),0xA2:("LDX","imm"),0xA4:("LDY","zp"),0xA5:("LDA","zp"),0xA6:("LDX","zp"),0xA8:("TAY","imp"),0xA9:("LDA","imm"),0xAA:("TAX","imp"),0xAC:("LDY","abs"),0xAD:("LDA","abs"),0xAE:("LDX","abs"),
    0xB0:("BCS","rel"),0xB1:("LDA","indy"),0xB4:("LDY","zpx"),0xB5:("LDA","zpx"),0xB6:("LDX","zpy"),0xB8:("CLV","imp"),0xB9:("LDA","aby"),0xBA:("TSX","imp"),0xBC:("LDY","abx"),0xBD:("LDA","abx"),0xBE:("LDX","aby"),
    0xC0:("CPY","imm"),0xC1:("CMP","indx"),0xC4:("CPY","zp"),0xC5:("CMP","zp"),0xC6:("DEC","zp"),0xC8:("INY","imp"),0xC9:("CMP","imm"),0xCA:("DEX","imp"),0xCC:("CPY","abs"),0xCD:("CMP","abs"),0xCE:("DEC","abs"),
    0xD0:("BNE","rel"),0xD1:("CMP","indy"),0xD5:("CMP","zpx"),0xD6:("DEC","zpx"),0xD8:("CLD","imp"),0xD9:("CMP","aby"),0xDC:("CPY","abx"),0xDD:("CMP","abx"),0xDE:("DEC","abx"),
    0xE0:("CPX","imm"),0xE1:("SBC","indx"),0xE4:("CPX","zp"),0xE5:("SBC","zp"),0xE6:("INC","zp"),0xE8:("INX","imp"),0xE9:("SBC","imm"),0xEA:("NOP","imp"),0xEC:("CPX","abs"),0xED:("SBC","abs"),0xEE:("INC","abs"),
    0xF0:("BEQ","rel"),0xF1:("SBC","indy"),0xF5:("SBC","zpx"),0xF6:("INC","zpx"),0xF8:("SED","imp"),0xF9:("SBC","aby"),0xFD:("SBC","abx"),0xFE:("INC","abx"),
}
SIZES = {'imp':1,'acc':1,'imm':2,'rel':2,'zp':2,'zpx':2,'zpy':2,'abs':3,'abx':3,'aby':3,'indx':2,'indy':2,'ind':3}
IO = {0x2000:'PPU_CTRL',0x2001:'PPU_MASK',0x2002:'PPU_STAT',0x2003:'OAM_ADDR',0x2004:'OAM_DATA',0x2005:'PPU_SCROLL',0x2006:'PPU_ADDR',0x2007:'PPU_DATA',
      0x4000:'APU_P1',0x4001:'APU_P1b',0x4002:'APU_P1c',0x4003:'APU_P1d',0x4004:'APU_P2',0x4006:'APU_P2c',0x4007:'APU_P2d',0x4008:'APU_TRI',0x400A:'APU_TRIc',0x400B:'APU_TRI4',
      0x400C:'APU_NOISE',0x400E:'APU_DMC',0x400F:'APU_STAT',0x4014:'OAM_DMA',0x4015:'APU_EN',0x4016:'PAD1',0x4017:'PAD2'}

class Reader:
    """map: list of (cpu_start, cpu_end, bytes, origin_desc)"""
    def __init__(self, maps):
        self.maps = maps
    def read(self, a):
        for s, e, data in self.maps:
            if s <= a <= e:
                return data[a - s]
        return None

def disasm(rdr, start, count, label=""):
    out = []
    a = start
    if label: out.append(f"; ---- {label} @ ${start:04X} ----")
    for _ in range(count):
        op = rdr.read(a)
        if op is None:
            out.append(f"${a:04X}: ??            .byte (no data)"); a += 1; continue
        e = OPS.get(op)
        if not e:
            out.append(f"${a:04X}: {op:02X}          .byte ${op:02X}"); a += 1; continue
        mn, md = e; sz = SIZES[md]
        raw = ' '.join(f"{rdr.read(a+i) or 0:02X}" for i in range(1, sz))
        txt = mn
        def g(k):
            v = rdr.read(a+k); return f"{v:02X}" if v is not None else "??"
        def w16():
            lo, hi = rdr.read(a+1), rdr.read(a+2)
            return (lo | hi<<8) if lo is not None and hi is not None else None
        if md=='imm': txt += f" #{g(1)}"
        elif md=='rel':
            d = rdr.read(a+1)
            txt += f" ${(a+2+((d-256) if d>127 else d)) & 0xFFFF:04X}" if d is not None else " ?"
        elif md=='zp': txt += f" ${g(1)}"
        elif md=='zpx': txt += f" ${g(1)},X"
        elif md=='zpy': txt += f" ${g(1)},Y"
        elif md=='indx': txt += f" (${g(1)},X)"
        elif md=='indy': txt += f" (${g(1)}),Y"
        elif md in ('abs','ind','abx','aby'):
            v = w16()
            sfx = ',X' if md=='abx' else ',Y' if md=='aby' else ''
            txt += f" ${g(2)}{g(1)}{sfx}"
            if v in IO: txt += f"      ; -> {IO[v]}"
            elif md in ('abs','ind') and v is not None and 0x8000 <= v <= 0xFFFF: txt += f"      ; -> ${v:04X}"
        out.append(f"${a:04X}: {op:02X} {raw:<8s}  {txt}")
        a += sz
    return '\n'.join(out)

def find_apu_writes(body, banks=None):
    """扫描 STA 到 $40xx 的绝对写"""
    hits = []
    rng = banks if banks else range(len(body)//B)
    for bank in rng:
        base = bank*B
        seg = body[base:base+B]
        for m in re.finditer(rb'[\x8D\x8C]\x[0-9a-f]', b'') if False else []:
            pass
        for i in range(len(seg)-2):
            if seg[i] in (0x8D,) and 0x00 <= seg[i+2] <= 0x40 and 0x00 <= seg[i+1] <= 0x1F and seg[i+2] in (0x40,) and seg[i+1] <= 0x17:
                addr = seg[i+1] | 0x4000
                hits.append((bank, base+i, addr))
    return hits

if __name__ == '__main__':
    import sys
    print("subor.py loaded")
