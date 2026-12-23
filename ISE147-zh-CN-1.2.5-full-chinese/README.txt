Xilinx ISE 14.7 简体中文图形界面补丁 1.2.5（全中文版）

重要：本版（全中文版）与“中英对照版”二选一，不能同时安装。
安装脚本会自动检测另一版本；如已安装另一版，会拒绝安装并提示先回滚。
==========================================

一、这是什么
------------
本补丁为 ISE 14.7 的图形界面程序提供简体中文界面，当前包含三个桌面入口：

  1. Xilinx ISE 中文版        Project Navigator（_pn，Qt4 界面）
  2. iMPACT 中文版            iMPACT（impact4，Qt4 界面）
  3. ChipScope Analyzer 中文版  ChipScope Pro Analyzer（Java Swing 界面）

同时将 GNOME 桌面会话语言设为 zh_CN.utf8，使顶部面板
（Applications / Places / System）和桌面图标名称在重新登录后显示中文。
产品名（ISE、iMPACT、ChipScope、PlanAhead 等）保留英文。
只翻译窗口标题、菜单栏、工具栏/动作、面板、欢迎/启动页、对话框、标签和按钮。

不翻译：命令行工具、Tcl 控制台、代码编辑器、运行日志、报告、生成文件、
通信数据、器件/型号/端口/信号/文件名，以及产品 Logo 和帮助正文。

补丁不修改 ISE 的任何原有文件，也不修改任何二进制程序。
原有桌面快捷方式与 ise/impact/analyzer 命令仍启动英文原版；卸载后不留痕迹。

二、安装
--------
环境要求：任意 RHEL 6 / CentOS 6 / Oracle Linux 6 等 RHEL 6 代 x86_64 系统镜像，
其上安装有 Xilinx ISE 14.7（Qt4 Linux 构建）。不绑定某一具体虚拟机镜像。
安装时会检查 x86_64、ISE 14.7 文件与 Qt4 ABI 符号；与已验证样本哈希不同时
自动进入兼容模式并给出提示；加 --strict 才要求逐字节一致。
可用 --ise-ds 指定非默认的 ISE_DS 路径，--check-only 只检查不安装。

1. 将补丁包解压，例如：
   mkdir -p ~/zhpkg && tar xzf ISE147-zh-CN-1.2.5.tar.gz -C ~/zhpkg
2. 安装（无需 root）：
   bash ~/zhpkg/ISE147-zh-CN-1.2.5/install.sh
   默认装到 ~/.local/share/ise-zh；也可加 --prefix /自定义/目录。
3. 桌面上会出现三个中文入口：
   “Xilinx ISE 中文版”“iMPACT 中文版”“ChipScope Analyzer 中文版”。
4. 安装脚本会把 ~/.dmrc 中的会话语言设为 zh_CN.utf8，并同步设置
   ~/.config/user-dirs.locale（原文件分别备份到 ~/.config/ise-zh-dmrc.bak、
   ~/.config/ise-zh-userdirs.bak）。注销并重新登录后，顶部面板变为
   “应用程序 / 位置 / 系统”，桌面图标名称也显示中文。

命令行启动：
  ~/.local/share/ise-zh/bin/ise-zh
  ~/.local/share/ise-zh/bin/impact-zh
  ~/.local/share/ise-zh/bin/analyzer-zh

三、卸载
--------
  bash ~/.local/share/ise-zh/uninstall.sh
或回到补丁包目录运行 bash uninstall.sh。
卸载只删除补丁安装的目录和三个中文桌面/菜单入口。

四、目录说明
------------
bin/ise-zh                Project Navigator 中文入口
bin/impact-zh             iMPACT 中文入口（仅对 iMPACT 的 Qt 进程预加载翻译库）
bin/analyzer-zh           Analyzer 中文入口（通过 JAVA_TOOL_OPTIONS 加载 Swing 代理）
lib/libisezh.so           Qt4 翻译拦截库：translate()/tr()/菜单栏标题/窗口标题
lib/isezh-javaagent.jar   Java 代理：扫描 Swing 窗口，翻译标题、菜单、按钮、标签、表头
data/zh-CN.tsv            Qt 词典（Project Navigator + iMPACT 共用）
data/zh-CN-java.tsv       Analyzer 的 Swing 词典
install.sh / uninstall.sh 安装与卸载脚本
README.txt                本说明

五、技术说明
------------
- Qt 程序：LD_PRELOAD 拦截 QCoreApplication::translate、QMetaObject::tr、
  QMenuBar::addMenu、QMenu::setTitle、QWidget::setWindowTitle，按
  (context, source, disambiguation) 精确匹配词典并返回 UTF-8 中文。
  只允许 _pn / impact 系列进程启用；命令行子进程不会翻译。
- Analyzer：Java 代理通过 -javaagent 启动，在 EDT 上周期扫描 Swing 组件，
  只替换词典中精确匹配的文本，并支持“保存对工程 … 的更改”这类动态句式；
  翻译后自动切换为系统中文字体，避免方块字。
- GNOME：仅用户级修改 ~/.dmrc 的 Language 字段与 user-dirs.locale，不改系统文件，卸载时恢复原值。
- 任意 RHEL 6 / CentOS 6 / Oracle Linux 6 x86_64 镜像：不按镜像 ID 绑定；
  默认走“架构 + Qt4 ABI 符号”兼容检查（verify 哈希仅作样本比对），可选 --strict。
- 当前 Qt 词典 1960 条；Java 词典 55 条。
- 消息框：拦截 QMessageBox::setText，对词典中登记的整句消息做精确替换。
- 硬编码控件：拦截 QLabel/QPushButton 构造与 setText、QTreeWidgetItem::setData、
  QTabWidget、QGroupBox 等，精确替换登记的短标签；并支持工程摘要页的动态前缀规则。

六、已验证与已知限制
--------------------
已验证：
- Project Navigator：主窗口菜单栏、欢迎页、新建工程向导（起始页、摘要页）、每日提示、
  “在文件中查找”、首选项各页面中文显示正常；主界面“层次结构”“设计实用工具”、
  约束树条目及工程摘要页标签/动态前缀已中文。
- iMPACT：菜单栏（文件/编辑/视图/操作/输出/调试/窗口/帮助）、iMPACT 流程/处理面板、
  控制台/错误/警告标签、新建 iMPACT 工程对话框、“自动创建并保存工程”完整提示框、
  “欢迎使用 iMPACT”向导（标题、说明、四个选项、下拉提示、确定/取消）以及后续
  System ACE 向导页面文案；左侧流程树条目（边界扫描 / SystemACE / 创建 PROM 文件）已中文。
- ChipScope Pro Analyzer：窗口标题（保留产品名）、菜单栏、文件菜单全部菜单项、
  左侧“新建工程”标签显示中文且无方块字；退出时的“是否要保存对工程 … 所做的更改？”
  动态确认框及“是 / 否 / 取消”按钮已中文。
- GNOME 桌面（本次重新登录后实测）：顶部面板“应用程序 / 位置 / 系统”、
  桌面图标“计算机 / ise 的主文件夹 / 回收站”以及三个中文启动入口均显示正常。

仍为英文（未进入词库或非 Qt 翻译接口）：
- iMPACT 左侧流程树的条目（Boundary Scan、SystemACE、Create PROM File）以及未登记的动态消息框正文。
- Analyzer 左侧“JTAG Chain”树节点、ChipScope Pro 欢迎图案（Logo 保留）；
  确认框中引号里的工程名（例如默认的 'new project'）属于数据，保持原样。
- Project Navigator 的 `No Processes Running` 状态文字（自定义绘制/构造路径，未拦截到）与首选项下拉值 `Standard`。
- PlanAhead、Core Generator、XPower、FPGA Editor 等其它独立 GUI 尚未纳入本版本。
- 未逐一验证各程序的所有深层对话框和错误弹窗。

七、故障排查
------------
- 方块字：确认系统有中文字体（文泉驿正黑/AR PL UMing 等），fc-list :lang=zh 可查；
  Analyzer 代理会自动选用检测到的中文字体。
- 仍是英文：确认从三个“中文版”桌面入口或 bin/ 下对应脚本启动。
- 升级安装：直接对新包运行 install.sh 即可覆盖 ~/.local/share/ise-zh 内的旧文件。
