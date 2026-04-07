#!/bin/bash
# video_stitcher.sh
# This script uses FFmpeg to concatenate an intro, a clip, and an outro.
# It uses the concat demuxer which is fast but requires all files to have the same codecs, resolution, and framerate.

# Exit on first error
set -e

# Parameters passed from n8n
INTRO_FILE=$1
MAGIC_CLIP_FILE=$2
OUTRO_FILE=$3
OUTPUT_FILE=$4

if [ "$#" -ne 4 ]; then
    echo "Usage: $0 <intro.mp4> <magic_clip.mp4> <outro.mp4> <output.mp4>"
    exit 1
fi

echo "Working directory: $(pwd)"
echo "Stitching files..."
echo "1. $INTRO_FILE"
echo "2. $MAGIC_CLIP_FILE"
echo "3. $OUTRO_FILE"

# Prepare a concat file
CONCAT_FILE="files_to_stitch.txt"

# Assuming all files have identical properties (codec, dimensions, standard for most downloads).
# If they don't, we'd need complex filter_complex graphs to rescale them.
echo "file '$INTRO_FILE'" > $CONCAT_FILE
echo "file '$MAGIC_CLIP_FILE'" >> $CONCAT_FILE
echo "file '$OUTRO_FILE'" >> $CONCAT_FILE

# Run ffmpeg
ffmpeg -y -f concat -safe 0 -i $CONCAT_FILE -c copy "$OUTPUT_FILE"

echo "Stitching completed successfully: $OUTPUT_FILE"

# Clean up
rm $CONCAT_FILE
