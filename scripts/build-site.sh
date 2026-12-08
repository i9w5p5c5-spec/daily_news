#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "Usage: bash scripts/build-site.sh <last30days checkout> <site directory>" >&2
  exit 2
fi

generator_dir=$1
site_dir=$2
export LAST30DAYS_OUTPUT_DIR
LAST30DAYS_OUTPUT_DIR=$(mktemp -d)
trap 'rm -rf -- "$LAST30DAYS_OUTPUT_DIR"' EXIT
export LAST30DAYS_DISABLE_BROWSER=1
export LAST30DAYS_HOT_FEEDS="${HOT_FEEDS:-}"

python3 "$generator_dir/scripts/last30days.py" --hot \
  --hot-sources "${HOT_SOURCES:-boards,news,global,custom}" \
  --hot-limit 30 --hot-title "${HOT_TITLE:-全网热榜}" --emit html-path

mkdir -p -- "$site_dir"
cp -- "$LAST30DAYS_OUTPUT_DIR/hot.html" "$site_dir/index.html"
cp -- "$LAST30DAYS_OUTPUT_DIR/hot.json" "$LAST30DAYS_OUTPUT_DIR/hot.md" "$site_dir/"
touch -- "$site_dir/.nojekyll"
