#!/bin/sh
# Builds the site and publishes it to Cloudflare Pages. Needs `wrangler`, signed in with `wrangler login`.
set -eu
cd "$(dirname "$0")/.."
scripts/build.sh
wrangler pages deploy dist --project-name tablehatch --branch main
