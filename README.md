# ISE 14.7 界面汉化补丁（全中文版 / 中英对照版，二选一）

为 RHEL 6 / CentOS 6 / Oracle Linux 6 等 RHEL 6 代 x86_64 镜像里的 Xilinx ISE 14.7 提供界面本地化补丁，支持 **Project Navigator**、**iMPACT** 与 **ChipScope Pro Analyzer**，同时把 GNOME 桌面（顶部面板与系统桌面图标）切换为简体中文。一键安装、一键回滚，**不修改 License、下载线/USB 驱动、综合/实现/仿真编译链及任何原 ISE 文件**。

> **重要：全中文版与中英对照版二选一，不能同时安装。** 安装脚本会自动检测另一版本，若已安装会拒绝并提示先回滚；切换版本时请先执行当前版本的“一键回滚.sh”。

- 最新发布与下载：[Releases v1.2.5](https://github.com/xingwang0/ise147-zh-cn/releases/tag/v1.2.5)
- 新手教程：[ISE 三软件新手教程（全中文界面图解）](tutorial/ISE三软件新手教程.html) · [在线浏览](https://xingwang0.github.io/ise147-zh-cn/)
- 给 AI Agent 的使用说明：[SKILL.md](SKILL.md) · [AGENTS.md](AGENTS.md) · [llms.txt](llms.txt)
- 仓库地址：GitHub [xingwang0/ise147-zh-cn](https://github.com/xingwang0/ise147-zh-cn) · 国内镜像 Gitee [xingwang9/ise147-zh-cn](https://gitee.com/xingwang9/ise147-zh-cn)
- 许可证：MIT（与 Xilinx / AMD 无关，不包含任何 Xilinx 二进制文件）

## 下载哪个？两个版本区别

| 版本 | 压缩包（Release 资产） | 三个 ISE 程序界面 | GNOME 桌面 | 安装目录 |
|---|---|---|---|---|
| **全中文版** | `ISE147-zh-CN-1.2.5-full-chinese.tar.gz` / `.zip` | 全部简体中文 | 简体中文 | `~/.local/share/ise-zh` |
| **中英对照版** | `ISE147-zh-CN-1.2.5-bilingual.tar.gz` / `.zip` | `中文 (English)`，如 `文件 (File)` | 简体中文（同全中文版方案） | `~/.local/share/ise-zh-bilingual` |

两个版本都包含三个中文桌面入口，原英文入口 `Project Navigator / iMPACT / Analyzer` 与命令行工具保持不变。

- 全中文版入口：`Xilinx ISE 中文版`、`iMPACT 中文版`、`ChipScope Analyzer 中文版`
- 中英对照版入口：`Xilinx ISE 中英对照版`、`iMPACT 中英对照版`、`ChipScope Analyzer 中英对照版`

## 一键安装

从 Release 或 `dist/` 下载对应压缩包后，在虚拟机中执行（二选一）：

```bash
# 方案 A：全中文版
tar xzf ISE147-zh-CN-1.2.5-full-chinese.tar.gz
cd ISE147-zh-CN-1.2.5-full-chinese
bash 一键安装.sh

# 方案 B：中英对照版
tar xzf ISE147-zh-CN-1.2.5-bilingual.tar.gz
cd ISE147-zh-CN-1.2.5-bilingual
bash 一键安装.sh
```

安装后顶部面板与桌面图标在注销并重新登录后显示为中文：顶部“应用程序 / 位置 / 系统”，桌面“计算机 / ise 的主文件夹 / 回收站”。

## 一键回滚

```bash
# 全中文版
cd ISE147-zh-CN-1.2.5-full-chinese && bash 一键回滚.sh

# 中英对照版
cd ISE147-zh-CN-1.2.5-bilingual && bash 一键回滚.sh
```

或执行已安装版本的回滚脚本：

```bash
bash ~/.local/share/ise-zh/uninstall.sh             # 全中文版
bash ~/.local/share/ise-zh-bilingual/uninstall.sh   # 中英对照版
```

回滚会移除当前版本的文件与三个桌面入口，并恢复安装前由本版修改的 GNOME 语言配置；之后才能安装另一个版本。

## 特性

- **Project Navigator**：主窗口菜单栏、工具栏、欢迎页、新建工程向导、工程摘要页、首选项、“在文件中查找”、工程提示、层次结构/设计实用工具/约束树等。
- **iMPACT**：菜单栏、流程面板与流程树（边界扫描 / SystemACE / 创建 PROM 文件）、“欢迎使用 iMPACT”向导、工程创建/选择对话框、消息提示按钮等。
- **ChipScope Analyzer**：窗口标题后缀、菜单栏及菜单项、新建工程/保存确认对话框等 Swing 界面文案。
- **GNOME 桌面**：两版都沿用同一方案设置 `.dmrc` 与 `~/.config/user-dirs.locale`，重新登录后顶部面板与系统桌面图标为中文。
- **安全回滚**：所有改动限制在当前用户目录，可完整撤销。
- **英文入口保留**：命令行工具、Tcl 控制台、日志与报告按惯例保持英文。

## 安全边界（不会改动的内容）

安装与回滚脚本**不会**触碰：

- License 文件、许可证配置、Xilinx License Configuration Manager 及许可证环境变量；
- 下载线 / Platform USB Cable / Parallel Cable / Digilent 等驱动及 `/etc/udev/rules.d`；
- 综合、实现、仿真编译链（`xst`、`ngdbuild`、`map`、`par`、`bitgen`、仿真器等）；
- `/opt/Xilinx/14.7/ISE_DS` 下任何原 ISE 文件；
- 工程、源文件、约束文件、报告与比特流。

安装仅新增/修改当前用户目录下的补丁目录、三个桌面入口、补丁状态文件，以及 `.dmrc` / `user-dirs.locale`（用于桌面中文，回滚时恢复）。

## 环境要求

- **任意 RHEL 6 / CentOS 6 / Oracle Linux 6 等 RHEL 6 代 x86_64 系统镜像**，其上安装 Xilinx ISE 14.7（Qt4 Linux 构建）；不绑定某一具体虚拟机镜像
- 安装前自动检查 x86_64、ISE 14.7 与 Qt4 ABI 符号；与已验证样本哈希不同但 ABI 正常时自动进入兼容模式；`--strict` 可要求逐字节一致，`--check-only` 只检查不安装，`--ise-ds DIR` 支持非默认 ISE 路径
- 系统具有中文字体（文泉驿正黑 / AR PL UMing 等）与 `zh_CN.utf8` locale
- Analyzer 的 Java 代理以 Java 6 为目标编译，运行于 ISE 自带 Java 6 JRE

## 已知限制

- Project Navigator 的 `No Processes Running` 状态文字与首选项下拉值 `Standard` 仍为英文。
- ChipScope Analyzer 左侧 `JTAG Chain` 树节点保持英文；产品 Logo 与产品名保留。
- PlanAhead、Core Generator、XPower Analyzer、FPGA Editor 等其它独立 GUI 不在本补丁范围内。
- 未逐一覆盖所有深层进程属性页与错误提示弹窗，未登记的文案会回退为英文。
- 中英对照版中部分长菜单/长提示在固定宽度控件内会被截断；部分动态消息正文保持英文原文。
- 命令行工具、Tcl 控制台、日志、报告、生成的脚本与器件/格式名按惯例保持英文。

## 目录结构

```
ISE147-zh-CN-1.2.5-full-chinese/   # 全中文版
ISE147-zh-CN-1.2.5-bilingual/      # 中英对照版
├── 一键安装.sh / 一键回滚.sh
├── install.sh / uninstall.sh
├── 使用说明.txt / README.txt
├── bin/       中文启动入口
├── lib/       libisezh.so（Qt4 翻译拦截库）、isezh-javaagent.jar（Swing 代理）
└── data/      zh-CN.tsv（Qt 词典）、zh-CN-java.tsv（Swing 词典）
```

## 搜索关键词 / Keywords

**中文**：ISE 14.7 汉化、ISE 14.7 中文版、ISE 14.7 汉化版、ISE 中文补丁、ISE 中文界面、Xilinx ISE 简体中文、Project Navigator 中文界面、Project Navigator 汉化、iMPACT 汉化、iMPACT 中文、ChipScope Analyzer 汉化、ChipScope 中文、ISE 中英对照、ISE 双语界面、FPGA 开发工具汉化、CentOS 6 / RHEL 6 / Oracle Linux 6 ISE 中文界面、ISE 汉化补丁下载、一键安装、一键回滚。

**English**: Xilinx ISE 14.7 Chinese localization, ISE 14.7 zh-CN patch, bilingual Chinese-English UI, Project Navigator Chinese UI, iMPACT Chinese, ChipScope Analyzer Chinese, RHEL 6 / Oracle Linux 6 ISE localization, CentOS 6 ISE Chinese, Qt4 translation overlay, Java Swing localization, one-click install, rollback, non-destructive.

## 给 AI Agent / 自动化使用

- [`SKILL.md`](SKILL.md)：标准 Agent Skill 入口（YAML frontmatter + 可执行步骤）。
- [`AGENTS.md`](AGENTS.md)：仓库级 Agent 指令，说明目标环境、校验命令与安全约束。
- [`llms.txt`](llms.txt)：LLM 友好的仓库摘要与链接索引。
- DeepSeek Harness（dsh）插件清单：`package.json` 声明 `dsh.bundle`，`cordis.patch.yml` + `index.js` 将 `SKILL.md` 注册为 `ise147-zh-cn` skill（`category: skill`）。
- Claude 插件清单：`.claude-plugin/plugin.json`。

**Agent 注意：两个版本二选一，不能同时安装。** 安装前先检测另一版本是否已安装；如已安装，先回滚再装目标版本。

## 校验

`dist/SHA256SUMS.txt`：

```
8eb7591bc89e815d02d178253f381b0966d35e35c7d064c63ae59f024f6d64dc  ISE147-zh-CN-1.2.5-full-chinese.tar.gz
cff3f0e6b35a577cd68ab59b20fa8e9e8dd7dccb46c69397754ffc500f334c1b  ISE147-zh-CN-1.2.5-full-chinese.zip
3b501e878028eaf76e19123471ac3c7c834b98fe9a2d78a95353234712e8fdd5  ISE147-zh-CN-1.2.5-bilingual.tar.gz
bf2d3c08c000282dcc71df66e3c00ae4b89cd8821b199124ecb5958cdb2f71d3  ISE147-zh-CN-1.2.5-bilingual.zip
```

包内文件可用 `sha256sum -c SHA256SUMS` 校验。

## License

MIT License，见 [LICENSE](LICENSE)。仅用于界面语言本地化；ISE、Project Navigator、iMPACT、ChipScope 等为 Xilinx/AMD 的商标或产品名。
