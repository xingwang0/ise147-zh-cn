#!/bin/bash
# ISE 14.7 全中文界面补丁 —— 一键安装（与中英对照版二选一，不能同时安装）
HERE=$(cd "$(dirname "$0")" && pwd)
echo "============================================================"
echo "  ISE 14.7 全中文界面补丁 1.2.5 —— 一键安装"
echo "  Project Navigator / iMPACT / ChipScope Analyzer"
echo "  注意：全中文版与中英对照版二选一，不能同时安装"
echo "============================================================"
bash "$HERE/install.sh" "$@"
RC=$?
echo
if [ "$RC" -eq 0 ]; then
  echo "安装完成（全中文版）。"
  echo "桌面已生成：Xilinx ISE 中文版、iMPACT 中文版、ChipScope Analyzer 中文版。"
  echo "如顶部面板仍为英文，请注销并重新登录一次。"
  echo "回滚命令：bash \"$HERE/一键回滚.sh\""
  echo "切换中英对照版：请先执行回滚，再安装中英对照版（不能同时安装）。"
else
  echo "安装失败，退出码 $RC。未修改原 ISE 文件。" >&2
fi
exit "$RC"
