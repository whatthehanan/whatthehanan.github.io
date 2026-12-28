#!/bin/sh
# Builds the site into dist/tablehatch-site/.
set -eu
cd "$(dirname "$0")/.."
export PATH="$HOME/.blood/bin:$PATH"
if [ "$(uname)" = Darwin ]; then export DEVELOPER_DIR=/Library/Developer/CommandLineTools; fi
rm -rf dist
mkdir -p target
blood build --dev site.main -o target/site-build
./target/site-build
