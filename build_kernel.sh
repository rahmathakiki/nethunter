#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

export ARCH=arm64 LLVM=1 LLVM_IAS=1 CROSS_COMPILE=aarch64-linux-gnu-
OUT="$PWD/out"
AK="scripts/packaging/AnyKernel3"

test -f arch/arm64/configs/vendor/nh_defconfig || { echo "nh_defconfig tidak ada"; exit 1; }
test -f dtb/bengal.dtb || { echo "dtb/bengal.dtb tidak ada"; exit 1; }
test -f drivers/BakaSU/kernel/Kbuild || { echo "submodule BakaSU kosong"; exit 1; }
test -f "$AK/anykernel.sh" || { echo "AnyKernel3 tidak ada"; exit 1; }

make vendor/nh_defconfig
mkdir -p "$OUT"
cp .config "$OUT/kernel.config"
echo "defconfig header: $(sed -n 3p .config)"

make -k -j"$(nproc)" Image.gz
test -f arch/arm64/boot/Image.gz

cat arch/arm64/boot/Image.gz dtb/bengal.dtb > "$AK/Image.gz-dtb"
(cd "$AK" && zip -r9 "$OUT/nethunter-kernel.zip" . -x '*.git*')
rm -f "$AK/Image.gz-dtb"
unzip -l "$OUT/nethunter-kernel.zip"
