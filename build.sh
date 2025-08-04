#!/usr/bin/bash
npm install 

export OHOS_NATIVE_PATH=/home/sanchuan/Documents/electron/src/ohos_sdk/openharmony/native

# # 彻底禁用加密功能 - 关键是设置 CODEC_TYPE=NONE
# export SQLITE_HAS_CODEC=0
# export SQLITE_DISABLE_AES_HARDWARE=1
# export SQLITE3MC_CODEC_TYPE=NONE
# export CFLAGS="-DSQLITE_HAS_CODEC=0 -DCODEC_TYPE=NONE"
# export CXXFLAGS="-DSQLITE_HAS_CODEC=0 -DCODEC_TYPE=NONE"

# 设置 OHOS 交叉编译工具链 - 确保使用正确的编译器
export CC="$OHOS_NATIVE_PATH/llvm/bin/clang"
export CXX="$OHOS_NATIVE_PATH/llvm/bin/clang++"
export LD="$OHOS_NATIVE_PATH/llvm/bin/lld"
export STRIP="$OHOS_NATIVE_PATH/llvm/bin/llvm-strip"
export RANLIB="$OHOS_NATIVE_PATH/llvm/bin/llvm-ranlib"
export OBJDUMP="$OHOS_NATIVE_PATH/llvm/bin/llvm-objdump"
export AR="$OHOS_NATIVE_PATH/llvm/bin/llvm-ar"
export NM="$OHOS_NATIVE_PATH/llvm/bin/llvm-nm"
# export OBJCOPY="$OHOS_NATIVE_PATH/llvm/bin/llvm-objcopy"
# export CFLAGS="-fPIC -D__MUSL__=1 --target=aarch64-linux-ohos --sysroot=$OHOS_NATIVE_PATH/sysroot -I$OHOS_NATIVE_PATH/sysroot/usr/include -I$OHOS_NATIVE_PATH/sysroot/usr/include/aarch64-linux-ohos"
# export CXXFLAGS="-fPIC -D__MUSL__=1 --target=aarch64-linux-ohos --sysroot=$OHOS_NATIVE_PATH/sysroot -I$OHOS_NATIVE_PATH/sysroot/usr/include -I$OHOS_NATIVE_PATH/sysroot/usr/include/aarch64-linux-ohos -I$OHOS_NATIVE_PATH/llvm/include/c++/v1 -D_LIBCPP_PROVIDES_DEFAULT_RUNE_TABLE -D_LIBCPP_HAS_MUSL_LIBC -D_LIBCPP_HAS_NO_VENDOR_AVAILABILITY_ANNOTATIONS"
# export LDFLAGS="--target=aarch64-linux-ohos --sysroot=$OHOS_NATIVE_PATH/sysroot -stdlib=libc++ -L$OHOS_NATIVE_PATH/sysroot/usr/lib/aarch64-linux-ohos -L$OHOS_NATIVE_PATH/llvm/lib -Wl,--gc-sections -Wl,-z,relro -Wl,-z,now"
# export SYSROOT="$OHOS_NATIVE_PATH/sysroot"
# 为目标架构设置特定的环境变量
export CC_aarch64_unknown_linux_ohos="$OHOS_NATIVE_PATH/llvm/bin/clang"
export CXX_aarch64_unknown_linux_ohos="$OHOS_NATIVE_PATH/llvm/bin/clang++"
export AR_aarch64_unknown_linux_ohos="$OHOS_NATIVE_PATH/llvm/bin/llvm-ar"

# 为 CMake 设置交叉编译工具链
export CMAKE_C_COMPILER="$OHOS_NATIVE_PATH/llvm/bin/clang"
export CMAKE_CXX_COMPILER="$OHOS_NATIVE_PATH/llvm/bin/clang++"


# 然后重新编译
cargo clean
cargo build --target aarch64-unknown-linux-ohos --release