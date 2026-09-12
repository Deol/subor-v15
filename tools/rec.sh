#!/bin/bash
# 原生窗口录制器：按窗口标题/owner 抓帧序列 → ffmpeg 合成 webm。
# 用于录制 Wine 里跑的惊风 VirtuaNES（这类 Subor 学习卡在标准 web 核心里跑不起来）。
# 用法: rec.sh <window-owner-pattern> <out-dir> [fps] [seconds]
set -euo pipefail
PATTERN="${1:?window owner pattern}"
OUT="${2:?output dir}"
FPS="${3:-15}"
SECS="${4:-8}"
WL="/Users/aeodu/code/project/games/subor-v15/tools/wlist"
mkdir -p "$OUT"; rm -f "$OUT"/f_*.png

wid=$("$WL" | awk -F'|' -v p="$(echo "$PATTERN" | tr '[:upper:]' '[:lower:]')" 'tolower($3) ~ p && $2==0 {print $1; exit}')
if [ -z "$wid" ]; then echo "no window for pattern '$PATTERN'"; "$WL" | head; exit 1; fi
echo "recording window $wid at ${FPS}fps for ${SECS}s -> $OUT"

frames=$((FPS*SECS))
start=$(python3 -c 'import time;print(time.time())')
for ((i=0;i<frames;i++)); do
  screencapture -o -x -l"$wid" "$(printf "%s/f_%04d.png" "$OUT" "$i")" 2>/dev/null || true
  # 维持节拍
  target=$(python3 -c "print($start + $i/($FPS))")
  now=$(python3 -c 'import time;print(time.time())')
  sleepf=$(python3 -c "print(max(0, $target - $now))")
  sleep "$sleepf"
done

ffmpeg -y -framerate "$FPS" -i "$OUT/f_%04d.png" -c:v libvpx-vp9 -crf 32 -b:v 0 "$OUT/recording.webm" 2>/dev/null
echo "done -> $OUT/recording.webm ($(du -h "$OUT/recording.webm" | cut -f1))"
