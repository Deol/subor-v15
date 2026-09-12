#!/usr/bin/env python3
"""把 Subor V15 的 iNES1.0 头(mapper177 乱填)转成 NES2.0 头 + Subor 输入类型,让 Mesen 正确模拟 Subor 板。"""
import sys
src = sys.argv[1] if len(sys.argv)>1 else "roms/v15_original.nes"
dst = sys.argv[2] if len(sys.argv)>2 else "roms/v15_nes2.nes"
d = bytearray(open(src,'rb').read())
d[4]=0x20; d[5]=0x00                 # PRG 512KB, CHR0
d[6]=(d[6]&0x0F)|0x10                # mapper 低 4 位=1
d[7]=0xB8                            # NES2.0 sig + mapper 高
d[8]=0x00; d[11]=0x07; d[12]=0x07    # shift0, CHR-RAM 8K, WRAM 8K
d[13]=0x00; d[14]=0x00
d[15]=0x27                           # GameInputType 0x27 = SuborKeyboardMouse1
open(dst,'wb').write(bytes(d))
print("wrote", dst, "(NES2.0, mapper177, Subor KB+Mouse)")
