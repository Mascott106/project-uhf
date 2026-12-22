#!/bin/bash
# Pull the latest magTV commit and rebuild the static site.
set -euo pipefail

cd "$(dirname "$0")"

git pull --ff-only
hugo --minify

echo "Updated. Nginx is already serving public/."
