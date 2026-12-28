#!/bin/sh
# Builds the site and publishes it to Cloudflare. Needs `cf`, signed in with `cf auth login`.
set -eu
cd "$(dirname "$0")/.."
scripts/build.sh
cf deploy dist
