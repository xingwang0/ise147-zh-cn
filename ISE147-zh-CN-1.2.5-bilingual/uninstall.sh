#!/bin/bash
# 卸载 ISE 14.7 中英对照界面补丁（与全中文版二选一；恢复本版修改的 GNOME 语言配置）。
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
# 恢复安装前的 GNOME 会话语言配置（仅当由本版修改或创建时；已是 zh_CN 时不做恢复）。
if [ -f "$HOME/.config/ise-zh-bilingual-dmrc.bak" ]; then
  cp -f "$HOME/.config/ise-zh-bilingual-dmrc.bak" "$HOME/.dmrc"
  rm -f "$HOME/.config/ise-zh-bilingual-dmrc.bak" "$HOME/.config/ise-zh-bilingual-dmrc.created" "$HOME/.config/ise-zh-bilingual-dmrc.already"
elif [ -f "$HOME/.config/ise-zh-bilingual-dmrc.created" ]; then
  rm -f "$HOME/.dmrc" "$HOME/.config/ise-zh-bilingual-dmrc.created" "$HOME/.config/ise-zh-bilingual-dmrc.already"
else
  rm -f "$HOME/.config/ise-zh-bilingual-dmrc.already"
fi
if [ -f "$HOME/.config/ise-zh-bilingual-userdirs.bak" ]; then
  cp -f "$HOME/.config/ise-zh-bilingual-userdirs.bak" "$HOME/.config/user-dirs.locale"
  rm -f "$HOME/.config/ise-zh-bilingual-userdirs.bak" "$HOME/.config/ise-zh-bilingual-userdirs.created" "$HOME/.config/ise-zh-bilingual-userdirs.already"
elif [ -f "$HOME/.config/ise-zh-bilingual-userdirs.created" ]; then
  rm -f "$HOME/.config/user-dirs.locale" "$HOME/.config/ise-zh-bilingual-userdirs.created" "$HOME/.config/ise-zh-bilingual-userdirs.already"
else
  rm -f "$HOME/.config/ise-zh-bilingual-userdirs.already"
fi
if [ "$HERE" != "$PREFIX" ]; then
  rm -rf -- "$PREFIX"
else
  find "$PREFIX" -mindepth 1 ! -name uninstall.sh -exec rm -rf -- {} +
  rm -f "$PREFIX/uninstall.sh"
  rmdir "$PREFIX" 2>/dev/null || true
fi
echo "已卸载 ISE 14.7 中英对照界面补丁，并恢复本版修改的 GNOME 语言配置（全中文版与中英对照版二选一，不能同时安装）。"
