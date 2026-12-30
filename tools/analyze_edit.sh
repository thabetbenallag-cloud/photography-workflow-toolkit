#!/usr/bin/env bash
# Break a reference video into cuts, shot lengths and contact sheets. Never modifies the source.
# Usage: tools/analyze_edit.sh VIDEO OUTPUT_FOLDER [cut threshold 0-1, default 0.3]
set -euo pipefail
[ $# -ge 2 ] || { echo "Usage: $0 VIDEO OUTPUT_FOLDER [threshold]" >&2; exit 1; }
video=$1 out=$2 threshold=${3:-0.3}
[ -f "$video" ] || { echo "Video not found: $video" >&2; exit 1; }
mkdir -p "$out"

duration=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$video")
ffprobe -v error -select_streams v:0 -show_entries stream=width,height,avg_frame_rate -of default=nw=1 "$video" > "$out/info.txt"
echo "duration=$duration" >> "$out/info.txt"

ffmpeg -nostdin -v error -i "$video" -an \
  -vf "select='gt(scene,$threshold)',metadata=print:file=-" -f null - \
  | sed -n 's/.*pts_time:\([0-9.]*\).*/\1/p' > "$out/cuts.txt"

awk -v end="$duration" 'BEGIN{print "shot,start_s,end_s,length_s"; s=0}
  {printf "%d,%.2f,%.2f,%.2f\n",++n,s,$1,$1-s; s=$1}
  END{printf "%d,%.2f,%.2f,%.2f\n",++n,s,end,end-s}' "$out/cuts.txt" > "$out/shots.csv"

# 8 frames per second, 40 frames (5 seconds) per sheet, read left to right.
ffmpeg -nostdin -v error -y -i "$video" -an -vf "fps=8,scale=240:-2,tile=8x5" "$out/sheet_%03d.jpg"

cat "$out/info.txt"
echo "hard cuts detected: $(wc -l < "$out/cuts.txt")"
echo "results: $out"
