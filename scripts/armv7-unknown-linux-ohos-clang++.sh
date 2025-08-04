#!/bin/sh
# 请将 OHOS_NATIVE_PATH 环境变量指向您的 OpenHarmony SDK native 路径
# 例如: export OHOS_NATIVE_PATH=/home/user/ohos-sdk/linux/native
OHOS_NATIVE_PATH="${OHOS_NATIVE_PATH:-/path/to/ohos-sdk/linux/native}"

exec "$OHOS_NATIVE_PATH/llvm/bin/clang++" \
  -target arm-linux-ohos \
  --sysroot="$OHOS_NATIVE_PATH/sysroot" \
  -D__MUSL__ \
  -march=armv7-a \
  -mfloat-abi=softfp \
  -mtune=generic-armv7-a \
  -mthumb \
  "$@"
