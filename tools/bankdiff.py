#!/usr/bin/env python3
"""dump 对拍器：比较两份 NES dump 的 16KB bank 排列，输出差异与重排映射"""
import sys, hashlib

def banks(path):
    d = open(path, 'rb').read()[16:]
    return [d[i:i+0x4000] for i in range(0, len(d), 0x4000)]

def main(a, b):
    ba, bb = banks(a), banks(b)
    ha = [hashlib.md5(x).hexdigest()[:8] for x in ba]
    hb = [hashlib.md5(x).hexdigest()[:8] for x in bb]
    print(f"A={a} ({len(ba)} banks)  B={b} ({len(bb)} banks)")
    same = sum(1 for x, y in zip(ha, hb) if x == y)
    print(f"同位置相同: {same}/{min(len(ba), len(bb))}")
    set_a, set_b = set(ha), set(hb)
    print(f"A∩B 内容集合: {len(set_a & set_b)}  A独有: {sorted(set_a - set_b)}  B独有: {sorted(set_b - set_a)}")
    print("idx  A_hash    B_hash    eq  B中A该bank的位置")
    for i, h in enumerate(ha):
        j = hb.index(h) if h in hb else -1
        print(f"{i:3d}  {h}  {hb[i] if i < len(hb) else '--'}   {'=' if i < len(hb) and h == hb[i] else ' '}  {j}")

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
