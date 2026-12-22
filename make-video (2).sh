#!/usr/bin/env bash
# make-video.sh - build one hackathon submission video (<=60s, H.264 MP4) from screenshots.
#
#   ./make-video.sh --slides screens --captions captions.json --out demo.mp4
#
# Each caption entry: {"file": "screens/01.png", "seconds": 6, "caption": "one line"}
# Files are relative to the current directory unless absolute.
# Output is 1920x1080, yuv420p, H.264, faststart - what the submission forms accept.
set -euo pipefail

SLIDES="."; CAPTIONS=""; OUT="demo.mp4"; FPS=30; SIZE=1920x1080; CRF=20; MAXSEC=60

usage() { sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'; }

while [ $# -gt 0 ]; do
  case "$1" in
    --slides)   SLIDES="$2"; shift 2 ;;
    --captions) CAPTIONS="$2"; shift 2 ;;
    --out)      OUT="$2"; shift 2 ;;
    --fps)      FPS="$2"; shift 2 ;;
    --size)     SIZE="$2"; shift 2 ;;
    --crf)      CRF="$2"; shift 2 ;;
    -h|--help)  usage; exit 0 ;;
    *) echo "unknown argument: $1" >&2; usage; exit 2 ;;
  esac
done

[ -n "$CAPTIONS" ] || { echo "error: --captions is required" >&2; usage; exit 2; }
[ -f "$CAPTIONS" ] || { echo "error: captions file not found: $CAPTIONS" >&2; exit 2; }
command -v ffmpeg  >/dev/null || { echo "error: ffmpeg not found" >&2; exit 2; }
command -v ffprobe >/dev/null || { echo "error: ffprobe not found" >&2; exit 2; }
command -v python3 >/dev/null || { echo "error: python3 not found (needed to read the captions JSON)" >&2; exit 2; }

W=${SIZE%x*}; H=${SIZE#*x}
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT

# JSON -> "seconds<TAB>path<TAB>caption-file" per line, caption text written to its own file
# (textfile= sidesteps every escaping problem drawtext's text= has).
python3 - "$CAPTIONS" "$SLIDES" "$TMP" > "$TMP/plan.tsv" <<'PY'
import json, os, sys
caps, slides, tmp = sys.argv[1], sys.argv[2], sys.argv[3]
data = json.load(open(caps, encoding="utf-8"))
if not isinstance(data, list) or not data:
    sys.exit("captions JSON must be a non-empty list")
for i, c in enumerate(data):
    path = c["file"]
    if not os.path.isabs(path):
        path = os.path.join(slides, path)
    if not os.path.exists(path):
        sys.exit("missing image: %s" % path)
    text = " ".join(str(c.get("caption", "")).split())
    cap_file = os.path.join(tmp, "cap%03d.txt" % i)
    open(cap_file, "w", encoding="utf-8").write(text)
    print("%s\t%s\t%s" % (float(c["seconds"]), os.path.abspath(path), cap_file))
PY

FONT=$(fc-match -f '%{file}' 'Liberation Sans:style=Bold' 2>/dev/null || true)
[ -s "$FONT" ] || FONT=$(find /usr/share/fonts /usr/local/share/fonts -name 'DejaVuSans-Bold.ttf' 2>/dev/null | head -1 || true)
[ -s "$FONT" ] || FONT=$(find /usr/share/fonts /usr/local/share/fonts -name '*.ttf' 2>/dev/null | head -1 || true)

INPUTS=(); FILTER=""; CHAIN=""; i=0
while IFS=$'\t' read -r secs img capf; do
  INPUTS+=(-loop 1 -t "$secs" -i "$img")
  FILTER+="[$i:v]scale=$W:$H:force_original_aspect_ratio=decrease,pad=$W:$H:(ow-iw)/2:(oh-ih)/2:color=0x0b0d10,setsar=1,fps=$FPS,format=yuv420p[v$i];"
  CHAIN+="[v$i]"
  i=$((i+1))
done < "$TMP/plan.tsv"

TOTAL=$(awk -F'\t' '{s+=$1} END{printf "%.1f", s}' "$TMP/plan.tsv")
echo "segments: $i   total: ${TOTAL}s"
if awk -v t="$TOTAL" -v m="$MAXSEC" 'BEGIN{exit !(t>m)}'; then
  echo "error: total is ${TOTAL}s, over the ${MAXSEC}s limit. Cut a segment." >&2
  awk -F'\t' '{printf "  %5.1fs  %s\n", $1, $2}' "$TMP/plan.tsv" >&2
  exit 3
fi

# captions are burned after concat, so their enable windows are on the final timeline
FILTER+="${CHAIN}concat=n=$i:v=1:a=0[vc];"
LAST="vc"
if [ -n "$FONT" ]; then
  START=0; j=0
  while IFS=$'\t' read -r secs img capf; do
    END=$(python3 -c "print(round($START+$secs,3))")
    FILTER+="[$LAST]drawtext=fontfile='$FONT':textfile='$capf':fontcolor=white:fontsize=44:line_spacing=8:box=1:boxcolor=0x000000@0.62:boxborderw=22:x=(w-text_w)/2:y=h-text_h-80:enable='between(t,$START,$END)'[c$j];"
    LAST="c$j"; START=$END; j=$((j+1))
  done < "$TMP/plan.tsv"
else
  echo "warning: no font found, captions are not burned in" >&2
fi
FILTER+="[$LAST]null[vout]"

ffmpeg -y -hide_banner -loglevel error "${INPUTS[@]}" \
  -filter_complex "$FILTER" -map "[vout]" \
  -c:v libx264 -preset veryfast -crf "$CRF" -pix_fmt yuv420p -profile:v high -level 4.1 \
  -movflags +faststart -r "$FPS" -t "$TOTAL" "$OUT"

# --- verify what was produced, the way the submission form will see it
probe() { ffprobe -v error -select_streams v:0 -show_entries "$1" -of default=nw=1:nk=1 "$OUT" 2>/dev/null | head -1; }
DUR=$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "$OUT" | head -1)
CODEC=$(probe stream=codec_name)
PIX=$(probe stream=pix_fmt)
WD=$(probe stream=width)
HT=$(probe stream=height)
SIZE_MB=$(python3 -c "import os;print(round(os.path.getsize('$OUT')/1048576,2))")
echo "out:      $OUT"
echo "duration: $(python3 -c "print(round(float('$DUR'),1))")s (limit ${MAXSEC}s)"
echo "video:    $CODEC $PIX ${WD}x${HT}, ${SIZE_MB} MB"

ok=1
python3 -c "import sys; sys.exit(0 if float('$DUR') <= $MAXSEC else 1)" || { echo "FAIL: longer than ${MAXSEC}s" >&2; ok=0; }
[ "$CODEC" = "h264" ] || { echo "FAIL: codec is $CODEC, not h264" >&2; ok=0; }
[ "$PIX" = "yuv420p" ] || { echo "FAIL: pix_fmt is $PIX, not yuv420p" >&2; ok=0; }
python3 -c "import sys; sys.exit(0 if $SIZE_MB < 1024 else 1)" || { echo "FAIL: over 1 GB" >&2; ok=0; }
[ "$ok" = 1 ] && echo "OK: ready to upload"
exit $((1-ok))
