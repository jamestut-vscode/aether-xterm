#!/bin/sh
# Makes build/xtermjs.tar.gz, the package of xterm.js that Aether's VSCode installs instead of @xterm/xterm from npm.
# Run it with the Node.js version that Aether is built with, because another version of npm can give a different tarball.
set -eu
cd "$(dirname "$0")/.."

# No dependency needs its install script here, and without them nothing is compiled.
npm ci --ignore-scripts
npm run clean
npm run package

mkdir -p build
rm -f build/*.tgz
npm pack --pack-destination build
mv build/*.tgz build/xtermjs.tar.gz
