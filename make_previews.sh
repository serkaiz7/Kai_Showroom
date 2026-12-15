#!/usr/bin/env bash
# Converts up to 12 curated MP4s from ./raw_videos into <1MB 540p muted loops in ./previews
set -e
mkdir -p previews
for f in raw_videos/*.mp4; do
  [ -e "$f" ] || continue
  base=$(basename "$f")
  ffmpeg -y -i "$f" -t 5 \
    -vf "scale='min(540,iw)':-2,fps=24" \
    -c:v libx264 -profile:v main -level 3.1 -pix_fmt yuv420p \
    -crf 28 -maxrate 1000k -bufsize 2000k \
    -movflags +faststart -an \
    "previews/$base"
done
echo "Done! Commit ./previews/ and update previewUrl in index.html."
