#!/bin/sh
set -eu

# Keep Distill subscriptions working without changing the IDs of old articles.
cd "${QUARTO_PROJECT_OUTPUT_DIR:-_site}"
if [ -f writing.xml ]; then
  sed -e 's|https://athowes.github.io/writing.xml|https://athowes.github.io/index.xml|g' \
      -e 's|/</guid>|</guid>|g' writing.xml > index.xml
fi
