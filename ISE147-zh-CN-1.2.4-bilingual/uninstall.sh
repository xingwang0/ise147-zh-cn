#!/bin/bash
# 卸载 ISE 14.7 中英对照界面补丁（独立于纯中文版，不触碰其文件与语言配置）。
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
PREFIX=""
while [ $# -gt 0 ]; do
  case "$1" in
    --prefix) PREFIX="$2"; shift 2 ;;
    -h|--help) echo "用法: bash uninstall.sh [--prefix 安装目录]"; exit 0 ;;
    *) echo "未知参数: $1" >&2; exit 2 ;;
  esac
done
if [ -z "$PREFIX" ]; then
  if [ -f "$HERE/.ise-zh-bilingual-install" ]; then
    PREFIX="$HERE"
  elif [ -f "$HOME/.config/ise-zh-bilingual.location" ]; then
    PREFIX=$(cat "$HOME/.config/ise-zh-bilingual.location")
  else
    PREFIX="$HOME/.local/share/ise-zh-bilingual"
  fi
fi
case "$PREFIX" in
  */ise-zh-bilingual|*/zh-CN-bilingual) ;;
  *) echo "错误：拒绝卸载非常规目录：$PREFIX" >&2; exit 1 ;;
esac
if [ ! -f "$PREFIX/.ise-zh-bilingual-install" ]; then
  echo "未找到中英对照补丁的安装标记，未删除任何文件：$PREFIX" >&2
  exit 1
fi
rm -f "$HOME/Desktop/Xilinx ISE 中英对照版.desktop" "$HOME/.local/share/applications/xilinx-ise-bilingual.desktop" \
      "$HOME/Desktop/iMPACT 中英对照版.desktop" "$HOME/.local/share/applications/xilinx-impact-bilingual.desktop" \
      "$HOME/Desktop/ChipScope Analyzer 中英对照版.desktop" "$HOME/.local/share/applications/xilinx-analyzer-bilingual.desktop"
[ -f "$HOME/.config/ise-zh-bilingual.location" ] && rm -f "$HOME/.config/ise-zh-bilingual.location"
if [ "$HERE" != "$PREFIX" ]; then
  rm -rf -- "$PREFIX"
else
  find "$PREFIX" -mindepth 1 ! -name uninstall.sh -exec rm -rf -- {} +
  rm -f "$PREFIX/uninstall.sh"
  rmdir "$PREFIX" 2>/dev/null || true
fi
echo "已卸载 ISE 14.7 中英对照界面补丁（未改动纯中文版补丁与 GNOME 语言配置）。"
