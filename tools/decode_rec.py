#!/usr/bin/env python3
"""decode_rec.py — 解析 MesenCE testrunner stdout 里的 FRAME/PIX 流 → PNG 序列 + GIF/webm
用法: python3 decode_rec.py <log> <outdir>"""
import sys, os, subprocess
from PIL import Image

def main(log, outdir):
    os.makedirs(outdir, exist_ok=True)
    cur, rows = None, []
    def save(fno, rows):
        flat = ''.join(rows)
        vals = [int(flat[i:i+8], 16) for i in range(0, len(flat) - 7, 8)]
        im = Image.new('RGB', (256, 240))
        im.putdata([((v >> 16) & 0xFF, (v >> 8) & 0xFF, v & 0xFF) for v in vals[:256*240]])
        p = f"{outdir}/f{fno:05d}.png"
        im.save(p)
    stats = []
    for line in open(log, errors='ignore'):
        if line.startswith('FRAME '):
            if cur: save(cur[0], cur[1])
            cur = (int(line.split()[1]), [])
        elif line.startswith('PIX ') and cur:
            cur[1].append(line[4:].strip())
        elif line.startswith('STAT '):
            stats.append(line.strip())
    if cur: save(cur[0], cur[1])
    with open(f"{outdir}/stats.txt", "w") as f:
        f.write('\n'.join(stats))
    frames = sorted(f for f in os.listdir(outdir) if f.endswith(".png"))
    print(f"decoded {len(frames)} frames -> {outdir}")
    if frames:
        subprocess.run(["ffmpeg", "-y", "-framerate", "3", "-i", f"{outdir}/f%05d.png",
                        "-filter_complex", "[0:v] split[a][b];[a]palettegen[p];[b][p]paletteuse",
                        f"{outdir}/preview.gif"], capture_output=True)
        subprocess.run(["ffmpeg", "-y", "-framerate", "3", "-i", f"{outdir}/f%05d.png",
                        "-c:v", "libvpx-vp9", "-crf", "40", "-b:v", "0",
                        f"{outdir}/preview.webm"], capture_output=True)
        print(f"preview.gif / preview.webm done ({len(frames)} frames @3fps)")

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
