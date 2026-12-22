#!/bin/bash
# ISE 14.7 Project Navigator 简体中文补丁安装脚本（只新增文件，不修改原 ISE 文件）。
set -e

HERE=$(cd "$(dirname "$0")" && pwd)
ISE_DS="${ISE_ZH_ISE_DS:-/opt/Xilinx/14.7/ISE_DS}"
PREFIX="${HOME}/.local/share/ise-zh"
FORCE=0

while [ $# -gt 0 ]; do
  case "$1" in
    --prefix) PREFIX="$2"; shift 2 ;;
    --force) FORCE=1; shift ;;
    -h|--help)
      echo "用法: bash install.sh [--prefix 安装目录] [--force]"
      echo "默认安装到: \$HOME/.local/share/ise-zh"
      exit 0 ;;
    *) echo "未知参数: $1" >&2; exit 2 ;;
  esac
done

PN="$ISE_DS/ISE/bin/lin64/_pn"
QTCORE="$ISE_DS/ISE/lib/lin64/libQt_Core.so"
EXPECTED_PN="6154372da9349d0b1b4adafcfb6abce5cda2a4899d94b7a3f553066b847c9b82"
EXPECTED_QT="97975cceff6f3b9a77b40fb35182f5ea2438b03123b0199c40bc4197c2d1d72f"

[ -x "$PN" ] || { echo "错误：未找到 ISE 14.7 的 _pn：$PN" >&2; exit 1; }
[ -f "$HERE/lib/libisezh.so" ] && [ -f "$HERE/data/zh-CN.tsv" ] && [ -f "$HERE/bin/ise-zh" ] || {
  echo "错误：补丁包不完整，请在解压后的目录内运行本脚本。" >&2; exit 1; }

if command -v sha256sum >/dev/null 2>&1; then
  PN_SHA=$(sha256sum "$PN" | awk '{print $1}')
  QT_SHA=$(sha256sum "$QTCORE" 2>/dev/null | awk '{print $1}')
  if [ "$PN_SHA" != "$EXPECTED_PN" ] || { [ -n "$QT_SHA" ] && [ "$QT_SHA" != "$EXPECTED_QT" ]; }; then
    if [ "$FORCE" != "1" ]; then
      echo "错误：目标 ISE 版本或 Qt 库与补丁不匹配。" >&2
      echo "  _pn  期望 $EXPECTED_PN" >&2
      echo "  _pn  实际 $PN_SHA" >&2
      [ -n "$QT_SHA" ] && { echo "  libQt_Core.so 期望 $EXPECTED_QT" >&2; echo "  libQt_Core.so 实际 $QT_SHA" >&2; }
      echo "如确认仍要安装，请加 --force。" >&2
      exit 1
    fi
  fi
fi

if [ -e "$PREFIX" ] && [ ! -f "$PREFIX/.ise-zh-install" ]; then
  echo "错误：$PREFIX 已存在且不是本补丁的安装目录，拒绝覆盖。请用 --prefix 指定其它目录。" >&2
  exit 1
fi

umask 022
mkdir -p "$PREFIX/bin" "$PREFIX/lib" "$PREFIX/data"
cp -f "$HERE/bin/ise-zh" "$HERE/bin/impact-zh" "$HERE/bin/analyzer-zh" "$PREFIX/bin/"
cp -f "$HERE/lib/libisezh.so" "$HERE/lib/isezh-javaagent.jar" "$PREFIX/lib/"
cp -f "$HERE/data/zh-CN.tsv" "$HERE/data/zh-CN-java.tsv" "$PREFIX/data/"
[ -f "$HERE/README.txt" ] && cp -f "$HERE/README.txt" "$PREFIX/README.txt"
cp -f "$HERE/uninstall.sh" "$PREFIX/uninstall.sh"
chmod 755 "$PREFIX/bin/ise-zh" "$PREFIX/bin/impact-zh" "$PREFIX/bin/analyzer-zh" "$PREFIX/uninstall.sh"
chmod 644 "$PREFIX/lib/libisezh.so" "$PREFIX/lib/isezh-javaagent.jar" "$PREFIX/data/zh-CN.tsv" "$PREFIX/data/zh-CN-java.tsv" "$PREFIX/README.txt" 2>/dev/null || true
printf 'ISE147-zh-CN overlay\n' > "$PREFIX/.ise-zh-install"
( cd "$PREFIX" && find bin lib data README.txt uninstall.sh -type f -print0 2>/dev/null | xargs -0 sha256sum > manifest.sha256 2>/dev/null ) || true

mkdir -p "$HOME/Desktop" "$HOME/.local/share/applications" "$HOME/.config"
cat > "$HOME/Desktop/Xilinx ISE 中文版.desktop" <<DESKTOP
[Desktop Entry]
Version=1.0
Type=Application
Name=Xilinx ISE 中文版
Comment=ISE 14.7 Project Navigator（简体中文界面）
Exec=$PREFIX/bin/ise-zh
Icon=$ISE_DS/ISE/data/images/pn-ise.png
Terminal=false
Categories=Development;Electronics;
StartupWMClass=_pn
DESKTOP
chmod 755 "$HOME/Desktop/Xilinx ISE 中文版.desktop"
cp -f "$HOME/Desktop/Xilinx ISE 中文版.desktop" "$HOME/.local/share/applications/xilinx-ise-zh.desktop"

cat > "$HOME/Desktop/iMPACT 中文版.desktop" <<DESKTOP2
[Desktop Entry]
Version=1.0
Type=Application
Name=iMPACT 中文版
Comment=iMPACT 14.7（简体中文界面）
Exec=$PREFIX/bin/impact-zh
Icon=$ISE_DS/ISE/icons/impact.ico
Terminal=false
Categories=Development;Electronics;
StartupWMClass=impact4
DESKTOP2
chmod 755 "$HOME/Desktop/iMPACT 中文版.desktop"
cp -f "$HOME/Desktop/iMPACT 中文版.desktop" "$HOME/.local/share/applications/xilinx-impact-zh.desktop"

cat > "$HOME/Desktop/ChipScope Analyzer 中文版.desktop" <<DESKTOP3
[Desktop Entry]
Version=1.0
Type=Application
Name=ChipScope Analyzer 中文版
Comment=ChipScope Pro Analyzer 14.7（简体中文界面）
Exec=$PREFIX/bin/analyzer-zh
Icon=$ISE_DS/ISE/icons/analyzer.ico
Terminal=false
Categories=Development;Electronics;
DESKTOP3
chmod 755 "$HOME/Desktop/ChipScope Analyzer 中文版.desktop"
cp -f "$HOME/Desktop/ChipScope Analyzer 中文版.desktop" "$HOME/.local/share/applications/xilinx-analyzer-zh.desktop"

printf '%s\n' "$PREFIX" > "$HOME/.config/ise-zh.location"

# 将 GNOME 桌面会话语言设为简体中文，使顶部面板（Applications/Places/System）及
# 桌面图标名称在下次登录后显示中文。备份原配置，卸载时恢复。
if locale -a 2>/dev/null | grep -qiE '^zh_CN\.utf-?8$'; then
  DMRC="$HOME/.dmrc"
  BK="$HOME/.config/ise-zh-dmrc.bak"
  CR="$HOME/.config/ise-zh-dmrc.created"
  if [ -f "$DMRC" ]; then
    [ -f "$BK" ] || cp -f "$DMRC" "$BK"
    if grep -q '^Language=' "$DMRC"; then
      sed -i 's/^Language=.*/Language=zh_CN.utf8/' "$DMRC"
    elif grep -q '^\[Desktop\]' "$DMRC"; then
      sed -i '/^\[Desktop\]/a Language=zh_CN.utf8' "$DMRC"
    else
      printf '\n[Desktop]\nLanguage=zh_CN.utf8\n' >> "$DMRC"
    fi
  else
    printf '[Desktop]\nLanguage=zh_CN.utf8\n' > "$DMRC"
    : > "$CR"
  fi
  UD="$HOME/.config/user-dirs.locale"
  UDBK="$HOME/.config/ise-zh-userdirs.bak"
  UDCR="$HOME/.config/ise-zh-userdirs.created"
  if [ -f "$UD" ]; then
    [ -f "$UDBK" ] || cp -f "$UD" "$UDBK"
    printf 'zh_CN\n' > "$UD"
  else
    printf 'zh_CN\n' > "$UD"
    : > "$UDCR"
  fi
  echo "已将 GNOME 桌面会话语言设为简体中文（注销并重新登录后，顶部面板与桌面图标名称显示中文）。"
else
  echo "提示：系统未安装 zh_CN.UTF-8 locale，未修改 GNOME 会话语言。"
fi

echo "已安装：$PREFIX"
echo "已创建启动入口：桌面上的“Xilinx ISE 中文版”“iMPACT 中文版”“ChipScope Analyzer 中文版”"
echo "英文入口 ise 与命令行工具未被修改。"
echo "卸载：bash \"$PREFIX/uninstall.sh\"（或重新运行补丁包内的 uninstall.sh）"
