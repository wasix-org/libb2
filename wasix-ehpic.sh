#!/bin/bash

set -xe

export WASIXCC_PIC=yes
export WASIXCC_WASM_EXCEPTIONS=yes

export RANLIB="wasixranlib"
export AR="wasixar"
export NM="wasixnm"
export CC="wasixcc"
export CXX="wasix++"
export CFLAGS="\
-O3 \
-g \
-flto"

rm -rf dist

./configure --enable-static --disable-shared \
  --host=wasm32-wasi \
  --prefix=$(realpath ./dist)

make -j16
make install
