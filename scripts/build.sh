#!/bin/sh
# Builds the site into dist/, and the forwarding pages into dist-github/.
set -eu
cd "$(dirname "$0")/.."
export PATH="$HOME/.blood/bin:$PATH"
if [ "$(uname)" = Darwin ]; then export DEVELOPER_DIR=/Library/Developer/CommandLineTools; fi
rm -rf dist dist-github
mkdir -p target
blood build --dev site.main -o target/site-build
./target/site-build
