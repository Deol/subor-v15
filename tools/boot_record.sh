#!/bin/bash
# 无头启动+录制 Subor V15（零权限）。前置: 先跑一次 tools/make_nes2_header.py 生成 v15_nes2.nes，且预置 Mesen settings.json
set -e
DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${1:-/tmp/subor_rec_$(date +%s)}"
mkdir -p "$OUT"
cat > "$OUT/ram_timeline.csv" <<< "" # placeholder, real one written by lua
REC_OUT="$OUT" REC_FRAMES="${2:-600}" SDL_VIDEODRIVER=offscreen SDL_AUDIODRIVER=dummy \
  "$DIR/vendor/Mesen.app/Contents/MacOS/Mesen" --testrunner --enablestdout \
  "$DIR/roms/v15_nes2.nes" "$DIR/tools/recorder.lua" > "$OUT/stdout.log" 2>&1 || true
python3 "$DIR/tools/decode_rec.py" "$OUT/stdout.log" "$OUT" || true
echo "output: $OUT"
