#!/bin/bash
# 사용법: side-by-side.sh <기준 브랜치 영상> <PR 영상> <출력.mp4>
# 왼쪽에 기준 브랜치, 오른쪽에 PR을 놓는다. 짧은 쪽은 마지막 화면을 유지한다.
set -euo pipefail
[ $# -eq 3 ] || { echo "사용법: $0 <기준.mp4> <PR.mp4> <출력.mp4>" >&2; exit 1; }
len() { ffprobe -v error -show_entries format=duration -of csv=p=0 "$1"; }
max=$(printf '%s\n%s\n' "$(len "$1")" "$(len "$2")" | sort -g | tail -1)
f="fps=25,scale=1200:-2,setsar=1,tpad=stop_mode=clone:stop_duration=60"
ffmpeg -v error -y -i "$1" -i "$2" \
  -filter_complex "[0:v]$f,pad=iw+8:ih:0:0:white[a];[1:v]$f[b];[a][b]hstack=inputs=2[v]" \
  -map '[v]' -t "$max" -c:v libx264 -pix_fmt yuv420p -movflags +faststart "$3"
