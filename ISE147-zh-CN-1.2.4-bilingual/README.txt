Xilinx ISE 14.7 中英对照界面补丁（独立版）
==========================================

一、这是什么
------------
这是与纯中文版补丁相互独立的“中英对照”版本：界面文字显示为
    中文 (English)
例如：文件 (File)、编辑 (Edit)、新建工程 (New Project)、确定 (OK)。
适用于任意 RHEL 6 / CentOS 6 / Oracle Linux 6 等 RHEL 6 代 x86_64 镜像上的
Xilinx ISE 14.7（Qt4 Linux 构建），覆盖 Project Navigator、iMPACT、
ChipScope Pro Analyzer。

独立性：
- 安装目录：~/.local/share/ise-zh-bilingual
- 状态文件：~/.config/ise-zh-bilingual.location
- 桌面/菜单入口：Xilinx ISE 中英对照版、iMPACT 中英对照版、ChipScope Analyzer 中英对照版
- 不修改 ~/.dmrc 与 ~/.config/user-dirs.locale（不改变 GNOME 桌面语言），
  因此可与之前的纯中文版补丁同时安装、互不覆盖；卸载本版不会影响纯中文版。

二、安装与回滚
--------------
在补丁目录内运行：
  bash 一键安装.sh
  bash 一键回滚.sh
常用选项（等价于直接运行 install.sh）：
  --check-only      只做兼容性检查，不安装
  --strict          仅允许与已验证样本逐字节一致的 ISE 文件
  --ise-ds 目录     指定非默认 ISE_DS 路径

三、安全边界
------------
不修改 License、下载线/USB 驱动、综合/实现/仿真编译链及 /opt/Xilinx 原文件；
只写入当前用户目录，回滚会移除本版全部文件与入口。
