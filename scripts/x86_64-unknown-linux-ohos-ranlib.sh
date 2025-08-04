#!/bin/sh
# OHOS ranlib wrapper script for x86_64
OHOS_NATIVE_PATH="${OHOS_NATIVE_PATH:-/path/to/ohos-sdk/linux/native}"

exec "$OHOS_NATIVE_PATH/llvm/bin/llvm-ranlib" "$@"
