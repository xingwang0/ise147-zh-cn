#!/bin/bash
# ISE 14.7 简体中文补丁 —— 一键安装
# 适用于任意 RHEL/CentOS/Oracle Linux 6 x86_64 镜像上的 ISE 14.7；
# 不修改 License、下载线/USB 驱动、综合/实现/仿真编译链及任何原 ISE 文件。
HERE=$(cd "$(dirname "$0")" && pwd)
echo "============================================================"
echo "  ISE 14.7 简体中文界面补丁 1.2.4 —— 一键安装"
echo "  Project Navigator / iMPACT / ChipScope Analyzer"
echo "============================================================"
bash "$HERE/install.sh" "$@"
RC=$?
echo
if [ "$RC" -eq 0 ]; then
  echo "安装完成。"
  echo "桌面已生成：Xilinx ISE 中文版、iMPACT 中文版、ChipScope Analyzer 中文版。"
  echo "如顶部面板仍为英文，请注销并重新登录一次。"
  echo "回滚命令：bash \"$HERE/一键回滚.sh\""
else
  echo "安装失败，退出码 $RC。未修改原 ISE 文件。" >&2
fi
exit "$RC"
