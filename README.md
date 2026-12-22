# ISE 14.7 简体中文界面补丁

为 Xilinx ISE 14.7 的图形界面提供简体中文显示的非破坏性补丁，支持 **Project Navigator**、**iMPACT** 与 **ChipScope Pro Analyzer**，并附带 GNOME 桌面面板的中文会话配置。

> 本项目与 Xilinx / AMD 无关，不包含任何 Xilinx 二进制文件。补丁只包含自制的界面翻译库、词典与安装脚本；所有原 ISE 文件保持原样。

## 特性

- **Project Navigator**：主窗口菜单栏、工具栏、欢迎页、新建工程向导、工程摘要页、首选项页面、“在文件中查找”、工程提示等。
- **iMPACT**：菜单栏、流程面板/流程树、“欢迎使用 iMPACT”向导、工程创建/选择对话框、消息提示按钮等。
- **ChipScope Analyzer**：窗口标题后缀、菜单栏及菜单项、新建工程/保存确认对话框等 Swing 界面文案。
- **GNOME 桌面**：安装后将当前用户会话语言设为简体中文，重新登录后顶部面板显示“应用程序 / 位置 / 系统”，桌面图标与新增快捷方式为中文。
- **一键安装 / 一键回滚**：只写入当前用户目录，可完整回滚并恢复原语言设置。
- **英文入口保留**：原 `ise`、`impact`、`analyzer` 命令和英文桌面快捷方式保持不变。

## 安全边界（不会改动的内容）

安装与回滚脚本**不会**触碰：

- License 文件及许可证配置、Xilinx License Configuration Manager；
- 下载线 / Platform USB Cable / Parallel Cable / Digilent 等驱动及 `/etc/udev/rules.d`；
- 综合、实现、仿真编译链（`xst`、`ngdbuild`、`map`、`par`、`bitgen`、仿真器等）；
- `/opt/Xilinx/14.7/ISE_DS` 下任何原 ISE 文件；
- 工程、源文件、约束文件、报告与比特流。

安装仅新增：

- `~/.local/share/ise-zh/`（补丁本体）
- 桌面 / 应用菜单中的三个中文启动入口
- `~/.dmrc` 的 `Language` 字段与 `~/.config/user-dirs.locale`（用于桌面面板中文，回滚时自动恢复）
- 启动中文 GUI 时通过入口脚本临时设置 `LD_PRELOAD` / `JAVA_TOOL_OPTIONS`，不影响命令行环境

安装脚本会核对目标 ISE 关键文件的 SHA-256；不匹配时默认拒绝安装。

## 下载与安装

从仓库下载 `dist/ISE147-zh-CN-1.2.3.tar.gz`（或 `.zip`）后，在目标虚拟机中执行：

```bash
tar xzf ISE147-zh-CN-1.2.3.tar.gz
cd ISE147-zh-CN-1.2.3
bash 一键安装.sh
```

安装完成后桌面出现三个入口：

- `Xilinx ISE 中文版`
- `iMPACT 中文版`
- `ChipScope Analyzer 中文版`

如顶部面板仍为英文，请注销并重新登录一次（或重启）。

## 一键回滚

```bash
cd ISE147-zh-CN-1.2.3
bash 一键回滚.sh
```

或执行已安装版本的回滚脚本：

```bash
bash ~/.local/share/ise-zh/uninstall.sh
```

回滚后补丁目录、三个中文入口和语言配置改动都会恢复；原英文入口始终保留。

## 环境要求

- CentOS 6 x86_64 虚拟机中的 Xilinx ISE 14.7（已验证目标 `_pn` 与 `libQt_Core.so` 哈希，见 `install.sh`）
- 系统具有中文字体（文泉驿正黑 / AR PL UMing 等）
- Analyzer 的 Java 代理以 Java 6 为目标编译，运行于 ISE 自带 Java 6 JRE
- 需要支持 `zh_CN.utf8` locale（脚本会自动检测）

## 已知限制

- Project Navigator 的 `No Processes Running` 状态文字与首选项下拉值 `Standard` 仍为英文。
- ChipScope Analyzer 左侧 `JTAG Chain` 树节点保持英文；产品 Logo 与产品名保留。
- PlanAhead、Core Generator、XPower Analyzer、FPGA Editor 等其它独立 GUI 不在本补丁范围内。
- 未逐一覆盖所有深层进程属性页与错误提示弹窗，未登记的文案会回退为英文。
- 命令行工具、Tcl 控制台、日志、报告、生成的脚本与器件/格式名按惯例保持英文。

## 目录结构

```
ISE147-zh-CN-1.2.3/
├── 一键安装.sh / 一键回滚.sh
├── install.sh / uninstall.sh
├── 使用说明.txt / README.txt
├── bin/       中文启动入口（ise-zh / impact-zh / analyzer-zh）
├── lib/       libisezh.so（Qt4 翻译拦截库）、isezh-javaagent.jar（Swing 代理）
└── data/      zh-CN.tsv（Qt 词典）、zh-CN-java.tsv（Swing 词典）
```

## 校验

`dist/SHA256SUMS.txt`：

```
542f6a15463e630ee7cc5210e25fa8c4d7bc1dc26f67fdd2d8c6acc63a41512d  ISE147-zh-CN-1.2.3.tar.gz
a4b95ec0e4b968c3fb7ff79a7c787fd28d8f82d0faa2fa0ce035b54cb4b96691  ISE147-zh-CN-1.2.3.zip
```

包内文件可用 `sha256sum -c SHA256SUMS` 校验。

## License

MIT License，见 `LICENSE`。仅用于界面语言本地化；ISE、Project Navigator、iMPACT、ChipScope 等为 Xilinx/AMD 的商标或产品名。
