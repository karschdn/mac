#!/bin/bash

# from https://usage.imagemagick.org/thumbnails/#badge_paint_mask

filename=$(basename -- "$1")
# extension="${filename##*.}"
basename="${filename%.*}"
# we want to enforce png (even if .jpg as input)
suffix="_sh.png"

# adds the shadow
magick "$1" \( +clone -background black -shadow 20x20+0+16 \) +swap -background none -layers merge +repage rounded_border_shadow.png

# adds the additional space like MacOSX
magick rounded_border_shadow.png -bordercolor none -border 1 "$basename$suffix"

rm -rf rounded_*.png 
echo "Created shadow image: $basename$suffix"
exit 0
