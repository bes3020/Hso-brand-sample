#!/usr/bin/env bash
#
# Extract audio from: "The design process is dead. Here's what's replacing it."
# by Jenny Wen (head of design at Claude)
# https://youtu.be/eh8bcBIAAFo
#
# Prerequisites: yt-dlp, ffmpeg
#   pip install yt-dlp
#   brew install ffmpeg  (macOS) / apt install ffmpeg (Linux)

set -euo pipefail

URL="https://youtu.be/eh8bcBIAAFo?si=Qm9MbSQuzQ-sZvOj"
OUTPUT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Extracting audio from YouTube..."
echo "Video: The design process is dead | Jenny Wen (head of design at Claude)"
echo ""

yt-dlp \
  -x \
  --audio-format mp3 \
  --audio-quality 0 \
  -o "${OUTPUT_DIR}/%(title)s.%(ext)s" \
  "$URL"

echo ""
echo "Done! Audio saved to: ${OUTPUT_DIR}/"
ls -lh "${OUTPUT_DIR}"/*.mp3 2>/dev/null || echo "Check output directory for the audio file."
