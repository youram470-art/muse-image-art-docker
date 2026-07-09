#!/bin/sh
set -eu

prompt="${PROMPT:-muse image prompt for portrait, cinematic editorial, high detail}"
style="${STYLE:-editorial}"
aspect_ratio="${ASPECT_RATIO:-4:5}"
query="${QUERY:-muse image}"

cat <<EOF
{
  "name": "Muse Image",
  "homepage": "https://muse-image.art",
  "query": "${query}",
  "prompt": "${prompt}",
  "style": "${style}",
  "aspect_ratio": "${aspect_ratio}",
  "deep_link": "https://muse-image.art?prompt=${prompt}&style=${style}&aspect_ratio=${aspect_ratio}&utm_source=muse-image-art-package&utm_medium=docker",
  "keywords": ["muse image", "muse image prompt", "muse image ai", "ai image generator"]
}
EOF
