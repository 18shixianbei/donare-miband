#!/bin/sh
# ATRI 构建脚本（/sdcard 不支持软链接，故编译在 ext4 工作区进行）
#   sh build.sh            开发包
#   sh build.sh release    发布包（需 sign/ 证书）
#   sh build.sh --enable-jsc   （仅 ext4 工作区已装 @aiot-toolkit/jsc 时可用）
set -e
cd "$(dirname "$0")"
SRC="$PWD"
WORK=/root/vela-build/DONARE
mkdir -p "$WORK"

# 同步源码与配置（保留 WORK 里的 node_modules）
rm -rf "$WORK/src" "$WORK/dist" "$WORK/build" "$WORK/sign"
cp -a src package.json "$WORK"/
[ -d sign ] && cp -a sign "$WORK"/

cd "$WORK"
if [ "$1" = "release" ]; then
  shift
  aiot release "$@"
else
  aiot build "$@"
fi

mkdir -p "$SRC/dist"
cp -f "$WORK"/dist/*.rpk "$SRC/dist/"
printf '\n产物:\n'
ls -lh "$SRC"/dist/*.rpk
