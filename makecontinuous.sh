#!/bin/bash

# Pre-calculate the hash string to reuse it for all builds
HASH_STAMP="$(echo "H$(cat .git/refs/heads/$2)" | cut -c1-7 | tr '[:lower:]' '[:upper:]')"

# Standard Build
make -j
printf "$HASH_STAMP" | dd of=build/jp/sm64.jp.z64 bs=1 seek=42 count=7 conv=notrunc
tools/sm64tools/n64cksum build/jp/sm64.jp.z64
make patch -j
cp build/jp/sm64.jp.bps "$1-$2-march.bps"

# DECEMBER Build
make clean
make -j CFLAGS="-DDECEMBER"
printf "$HASH_STAMP" | dd of=build/jp/sm64.jp.z64 bs=1 seek=42 count=7 conv=notrunc
tools/sm64tools/n64cksum build/jp/sm64.jp.z64
make patch -j CFLAGS="-DDECEMBER"
cp build/jp/sm64.jp.bps "$1-$2-december.bps"

# FEBRUARY Build
make clean
make -j CFLAGS="-DFEBRUARY"
printf "$HASH_STAMP" | dd of=build/jp/sm64.jp.z64 bs=1 seek=42 count=7 conv=notrunc
tools/sm64tools/n64cksum build/jp/sm64.jp.z64
make patch -j CFLAGS="-DFEBRUARY"
cp build/jp/sm64.jp.bps "$1-$2-february.bps"