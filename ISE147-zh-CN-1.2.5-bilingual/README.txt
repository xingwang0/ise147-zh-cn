Xilinx ISE 14.7 中英对照界面补丁（独立版）
==========================================

重要：中英对照版与全中文版二选一，不能同时安装！
安装脚本会自动检测另一版本；如已安装另一版，会拒绝安装并提示先回滚。

一、这是什么
------------
这是与全中文版补丁二选一的“中英对照”版本：界面文字显示为
    中文 (English)
例如：文件 (File)、编辑 (Edit)、新建工程 (New Project)、确定 (OK)。
适用于任意 RHEL 6 / CentOS 6 / Oracle Linux 6 等 RHEL 6 代 x86_64 镜像上的
Xilinx ISE 14.7（Qt4 Linux 构建），覆盖 Project Navigator、iMPACT、
ChipScope Pro Analyzer。

独立性：
- 安装目录：~/.local/share/ise-zh-bilingual
- 状态文件：~/.config/ise-zh-bilingual.location
- 桌面/菜单入口：Xilinx ISE 中英对照版、iMPACT 中英对照版、ChipScope Analyzer 中英对照版
- GNOME 桌面（顶部面板与系统桌面图标）：完全沿用全中文版的方案，将 ~/.dmrc 的
  Language 设为 zh_CN.utf8、~/.config/user-dirs.locale 设为 zh_CN，重新登录后顶部面板
  显示“应用程序 / 位置 / 系统”，桌面显示“计算机 / ise 的主文件夹 / 回收站”。
  三个 ISE 程序界面仍为“中文 (English)”中英对照。
- 语言配置使用本版独立备份名；若安装时系统已是 zh_CN，则不改动也不备份。
- 不能与全中文版同时安装（安装脚本会自动检测并拒绝）；卸载本版只恢复自己修改过的语言配置。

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
