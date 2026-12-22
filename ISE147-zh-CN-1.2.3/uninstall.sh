#!/bin/bash
# 卸载 ISE 14.7 中文补丁。只删除补丁自己安装的目录与启动入口。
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
  if [ -f "$HERE/.ise-zh-install" ]; then
    PREFIX="$HERE"
  elif [ -f "$HOME/.config/ise-zh.location" ]; then
    PREFIX=$(cat "$HOME/.config/ise-zh.location")
  else
    PREFIX="$HOME/.local/share/ise-zh"
  fi
fi

case "$PREFIX" in
  */ise-zh|*/zh-CN) ;;
  *) echo "错误：拒绝卸载非常规目录：$PREFIX" >&2; exit 1 ;;
esac
if [ ! -f "$PREFIX/.ise-zh-install" ]; then
  echo "未找到本补丁的安装标记，未删除任何文件：$PREFIX" >&2
  exit 1
fi

# 若从补丁包内运行，uninstall 脚本在包外，先移除安装目录以外的启动入口。
rm -f "$HOME/Desktop/Xilinx ISE 中文版.desktop" "$HOME/.local/share/applications/xilinx-ise-zh.desktop" \
      "$HOME/Desktop/iMPACT 中文版.desktop" "$HOME/.local/share/applications/xilinx-impact-zh.desktop" \
      "$HOME/Desktop/ChipScope Analyzer 中文版.desktop" "$HOME/.local/share/applications/xilinx-analyzer-zh.desktop"
[ -f "$HOME/.config/ise-zh.location" ] && rm -f "$HOME/.config/ise-zh.location"
# 恢复安装前的 GNOME 会话语言配置。
if [ -f "$HOME/.config/ise-zh-dmrc.bak" ]; then
  cp -f "$HOME/.config/ise-zh-dmrc.bak" "$HOME/.dmrc"
  rm -f "$HOME/.config/ise-zh-dmrc.bak" "$HOME/.config/ise-zh-dmrc.created"
elif [ -f "$HOME/.config/ise-zh-dmrc.created" ]; then
  rm -f "$HOME/.dmrc" "$HOME/.config/ise-zh-dmrc.created"
fi
# 恢复安装前的 XDG 用户目录 locale。
if [ -f "$HOME/.config/ise-zh-userdirs.bak" ]; then
  cp -f "$HOME/.config/ise-zh-userdirs.bak" "$HOME/.config/user-dirs.locale"
  rm -f "$HOME/.config/ise-zh-userdirs.bak" "$HOME/.config/ise-zh-userdirs.created"
elif [ -f "$HOME/.config/ise-zh-userdirs.created" ]; then
  rm -f "$HOME/.config/user-dirs.locale" "$HOME/.config/ise-zh-userdirs.created"
fi
if [ "$HERE" != "$PREFIX" ]; then
  rm -rf -- "$PREFIX"
else
  # 从安装目录内运行时，先删除除本脚本外的内容，最后删除脚本自身和目录。
  find "$PREFIX" -mindepth 1 ! -name uninstall.sh -exec rm -rf -- {} +
  rm -f "$PREFIX/uninstall.sh"
  rmdir "$PREFIX" 2>/dev/null || true
fi
echo "已卸载 ISE 14.7 中文补丁。"
echo "原 ISE 文件未被修改，英文入口 ise 仍可正常使用。"
