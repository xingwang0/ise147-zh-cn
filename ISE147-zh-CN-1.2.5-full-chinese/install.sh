#!/bin/bash
# ISE 14.7 简体中文界面补丁安装脚本（只新增文件，不修改原 ISE 文件）。
# 适用于任意 CentOS 6 x86_64 / 同代 64 位 Linux 系统镜像，只要其上安装的是 ISE 14.7。
set -e

HERE=$(cd "$(dirname "$0")" && pwd)
ISE_DS="${ISE_ZH_ISE_DS:-/opt/Xilinx/14.7/ISE_DS}"
PREFIX="${HOME}/.local/share/ise-zh"
FORCE=0
STRICT=0
CHECK_ONLY=0

while [ $# -gt 0 ]; do
  case "$1" in
    --prefix) PREFIX="$2"; shift 2 ;;
    --ise-ds) ISE_DS="$2"; shift 2 ;;
    --strict) STRICT=1; shift ;;
    --force) FORCE=1; shift ;;
    --check-only) CHECK_ONLY=1; shift ;;
    -h|--help)
      echo "用法: bash install.sh [--prefix 安装目录] [--ise-ds ISE_DS目录] [--strict] [--check-only] [--force]"
      echo "默认安装到: \$HOME/.local/share/ise-zh"
      echo "默认 ISE_DS: /opt/Xilinx/14.7/ISE_DS"
      echo "--strict      仅允许与已验证样本逐字节一致的 ISE 文件"
      echo "--check-only  只做环境兼容性检查，不安装"
      echo "--force       跳过严格模式下的哈希拒绝"
      echo "注意：全中文版与中英对照版二选一，不能同时安装。"
      exit 0 ;;
    *) echo "未知参数: $1" >&2; exit 2 ;;
  esac
done

# 互斥检查：全中文版与中英对照版不能同时安装。
BI_PREFIX="$HOME/.local/share/ise-zh-bilingual"
if [ -f "$HOME/.config/ise-zh-bilingual.location" ]; then
  BI_SAVED=$(cat "$HOME/.config/ise-zh-bilingual.location" 2>/dev/null || true)
  [ -n "$BI_SAVED" ] && BI_PREFIX="$BI_SAVED"
fi
if [ -f "$BI_PREFIX/.ise-zh-bilingual-install" ]; then
  echo "错误：检测到已安装中英对照版（$BI_PREFIX）。" >&2
  echo "      全中文版与中英对照版不能同时安装，请先回滚中英对照版：" >&2
  echo "      bash \"$BI_PREFIX/uninstall.sh\"" >&2
  echo "      回滚后再重新运行本安装脚本。" >&2
  exit 1
fi

PN="$ISE_DS/ISE/bin/lin64/_pn"
QTCORE="$ISE_DS/ISE/lib/lin64/libQt_Core.so"
EXPECTED_PN="6154372da9349d0b1b4adafcfb6abce5cda2a4899d94b7a3f553066b847c9b82"
EXPECTED_QT="97975cceff6f3b9a77b40fb35182f5ea2438b03123b0199c40bc4197c2d1d72f"

# --- 系统与 ISE 14.7 存在性/兼容性检查（不绑定某一具体系统镜像） ---
ARCH=$(uname -m 2>/dev/null || echo unknown)
if [ "$ARCH" != "x86_64" ]; then
  echo "错误：本补丁仅支持 x86_64 64 位 Linux（当前架构：$ARCH）。" >&2
  exit 1
fi
if [ -f /etc/redhat-release ] && ! grep -qiE 'release 6\.' /etc/redhat-release 2>/dev/null; then
  echo "提示：检测到非 CentOS/RHEL 6 系统（$(cat /etc/redhat-release 2>/dev/null)），将继续按 x86_64 + ISE 14.7 模式检查。"
fi

[ -x "$PN" ] || { echo "错误：未找到 ISE 14.7 的 _pn：$PN" >&2; echo "可用 --ise-ds 指定 ISE_DS 目录。" >&2; exit 1; }
[ -f "$QTCORE" ] || { echo "错误：未找到 $QTCORE（需要 Qt4 版 ISE 14.7）。" >&2; exit 1; }
[ -f "$ISE_DS/settings64.sh" ] || { echo "错误：未找到 $ISE_DS/settings64.sh，ISE_DS 路径似乎不正确。" >&2; exit 1; }
[ -x "$ISE_DS/ISE/bin/lin64/impact" ] || echo "提示：未找到 iMPACT，只影响 iMPACT 中文入口。"
[ -x "$ISE_DS/ISE/bin/lin64/analyzer" ] || echo "提示：未找到 Analyzer，只影响 ChipScope 中文入口。"
[ -f "$HERE/lib/libisezh.so" ] && [ -f "$HERE/data/zh-CN.tsv" ] && [ -f "$HERE/bin/ise-zh" ] || {
  echo "错误：补丁包不完整，请在解压后的目录内运行本脚本。" >&2; exit 1; }

# Qt4 ABI 检查：只要目标 ISE 14.7 的 Qt4 库导出这些翻译/界面接口即可，不要求逐字节相同。
# 不同 CentOS 6 镜像或不同 ISE 14.7 构建的库哈希可能不同，但 Qt4 ABI 相同。
QTGUI="$ISE_DS/ISE/lib/lin64/libQt_Gui.so"
qt_abi_ok=1
if command -v grep >/dev/null 2>&1; then
  grep -aq '_ZN16QCoreApplication9translateEPKcS1_S1_NS_8EncodingE' "$QTCORE" || qt_abi_ok=0
  grep -aq '_ZNK11QMetaObject2trEPKcS1_i' "$QTCORE" || qt_abi_ok=0
  if [ -f "$QTGUI" ]; then
    grep -aq '_ZN6QLabel7setTextERK7QString' "$QTGUI" || qt_abi_ok=0
    grep -aq '_ZN8QMenuBar7addMenuERK7QString' "$QTGUI" || qt_abi_ok=0
  fi
else
  echo "提示：系统缺少 grep，跳过 Qt4 ABI 符号预检。"
fi
if [ "$qt_abi_ok" != "1" ]; then
  echo "错误：目标库未提供预期的 Qt4 翻译/界面接口（QCoreApplication::translate / QMetaObject::tr / QLabel::setText / QMenuBar::addMenu）。" >&2
  echo "      这通常意味着不是 ISE 14.7 的 Qt4 Linux 构建，已停止安装，未写入任何文件。" >&2
  exit 1
fi

HASH_MATCH=unknown
if command -v sha256sum >/dev/null 2>&1; then
  PN_SHA=$(sha256sum "$PN" | awk '{print $1}')
  QT_SHA=$(sha256sum "$QTCORE" 2>/dev/null | awk '{print $1}')
  if [ "$PN_SHA" = "$EXPECTED_PN" ] && [ "$QT_SHA" = "$EXPECTED_QT" ]; then
    HASH_MATCH=yes
    echo "已核对 ISE 14.7 关键文件：与已验证样本一致。"
  elif [ "$PN_SHA" != "$EXPECTED_PN" ] || { [ -n "$QT_SHA" ] && [ "$QT_SHA" != "$EXPECTED_QT" ]; }; then
    HASH_MATCH=no
    if [ "$STRICT" = "1" ] && [ "$FORCE" != "1" ]; then
      echo "错误：严格模式下目标 ISE 文件哈希与已验证样本不一致。" >&2
      echo "  _pn  期望 $EXPECTED_PN" >&2
      echo "  _pn  实际 $PN_SHA" >&2
      [ -n "$QT_SHA" ] && { echo "  libQt_Core.so 期望 $EXPECTED_QT" >&2; echo "  libQt_Core.so 实际 $QT_SHA" >&2; }
      echo "如确认仍要安装，请去掉 --strict 或加 --force。" >&2
      exit 1
    fi
    echo "提示：检测到不同系统镜像或不同构建的 ISE 14.7 文件，哈希与已验证样本不同。"
    echo "      已通过 x86_64 与 Qt4 ABI 符号检查，按兼容模式继续安装。"
    echo "      _pn 实际哈希：$PN_SHA"
    echo "      libQt_Core.so 实际哈希：$QT_SHA"
    echo "      如需逐字节严格匹配，请使用 --strict。"
  fi
else
  echo "提示：系统缺少 sha256sum，跳过版本哈希比对，按 Qt4 ABI 兼容模式继续。"
fi

if [ "$CHECK_ONLY" = "1" ]; then
  echo "兼容性检查通过：架构=$ARCH，ISE_DS=$ISE_DS，哈希匹配=$HASH_MATCH。未安装任何文件。"
  exit 0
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
printf '%s\n' "$ISE_DS" > "$PREFIX/ise-ds-location"
printf 'arch=%s\nise_ds=%s\nhash_match=%s\n' "$ARCH" "$ISE_DS" "$HASH_MATCH" > "$PREFIX/host-info.txt"
( cd "$PREFIX" && find bin lib data README.txt uninstall.sh ise-ds-location host-info.txt -type f -print0 2>/dev/null | xargs -0 sha256sum > manifest.sha256 2>/dev/null ) || true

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
