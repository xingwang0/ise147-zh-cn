#!/bin/bash
# ISE 14.7 中英对照界面补丁 —— 一键安装（与纯中文版独立、可共存）
HERE=$(cd "$(dirname "$0")" && pwd)
echo "============================================================"
echo "  ISE 14.7 中英对照界面补丁 1.2.4-bilingual —— 一键安装"
echo "  界面格式：中文 (English)"
echo "  独立安装到 ~/.local/share/ise-zh-bilingual，不改 GNOME 语言"
echo "============================================================"
bash "$HERE/install.sh" "$@"
RC=$?
echo
if [ "$RC" -eq 0 ]; then
  echo "安装完成（中英对照版，与纯中文版互不影响）。"
  echo "桌面已生成：Xilinx ISE 中英对照版、iMPACT 中英对照版、ChipScope Analyzer 中英对照版。"
  echo "回滚命令：bash \"$HERE/一键回滚.sh\"；或 bash ~/.local/share/ise-zh-bilingual/uninstall.sh"
else
  echo "安装失败，退出码 $RC。未修改原 ISE 文件。" >&2
fi
exit "$RC"
