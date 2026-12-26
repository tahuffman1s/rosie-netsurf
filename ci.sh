#!/bin/sh
# Builds the app for the device in rosie-apps' shared workflow (app.yml), in place of cargo:
# leaves target/$TARGET/release/netsurf and netsurf.files/. $TC is the toolchain.
set -eu
sudo apt-get update -q
sudo apt-get install -y -q flex bison gperf pkg-config patch libpng-dev
RUST_TARGET="$TARGET" ./build.sh
