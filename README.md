# ISE 14.7 简体中文界面补丁（Project Navigator / iMPACT / ChipScope Analyzer）

**Xilinx ISE 14.7 简体中文汉化补丁**：为 RHEL 6 / CentOS 6 / Oracle Linux 6 等 RHEL 6 代 x86_64 镜像里的 ISE 14.7 图形界面提供简体中文显示，支持 **Project Navigator**、**iMPACT** 与 **ChipScope Pro Analyzer**，并附带 GNOME 桌面中文会话配置。一键安装、一键回滚，**不修改 License、下载线/USB 驱动、综合/实现/仿真编译链及任何原 ISE 文件**。

- 最新发布与下载：[Releases v1.2.4](https://github.com/xingwang0/ise147-zh-cn/releases/tag/v1.2.4)
- 给 AI Agent 的使用说明：[SKILL.md](SKILL.md) · [AGENTS.md](AGENTS.md) · [llms.txt](llms.txt)
- 许可证：MIT（与 Xilinx / AMD 无关，不包含任何 Xilinx 二进制文件）

## 一键安装

下载 Release 里的 `ISE147-zh-CN-1.2.4.tar.gz`（或 `dist/` 下同名文件）后在虚拟机中执行：

```bash
tar xzf ISE147-zh-CN-1.2.4.tar.gz
cd ISE147-zh-CN-1.2.4
bash 一键安装.sh
```

安装后桌面会出现三个中文入口：

- `Xilinx ISE 中文版`
- `iMPACT 中文版`
- `ChipScope Analyzer 中文版`

原英文快捷方式和 `ise` / `impact` / `analyzer` 命令保持不变。顶部面板（Applications / Places / System）在注销并重新登录后显示为“应用程序 / 位置 / 系统”。

## 一键回滚

```bash
cd ISE147-zh-CN-1.2.4
bash 一键回滚.sh
```

或执行已安装版本的回滚脚本：

```bash
bash ~/.local/share/ise-zh/uninstall.sh
```

回滚后删除补丁目录与三个中文入口，并恢复安装前的 `~/.dmrc` 与 `~/.config/user-dirs.locale`。


## 中英对照版（独立补丁）

另有中英对照版本，界面显示为 `中文 (English)`，例如 `文件 (File)`、`编辑 (Edit)`、`新建工程 (New Project)`、`确定 (OK)`。它与纯中文版完全独立、可同时安装：

- 安装目录：`~/.local/share/ise-zh-bilingual`
- 桌面入口：`Xilinx ISE 中英对照版`、`iMPACT 中英对照版`、`ChipScope Analyzer 中英对照版`
- 不修改 `~/.dmrc` 与 `~/.config/user-dirs.locale`（不改变 GNOME 语言），卸载不影响纯中文版
- 下载：[ISE147-zh-CN-1.2.4-bilingual.tar.gz](https://github.com/xingwang0/ise147-zh-cn/releases/download/v1.2.4-bilingual/ISE147-zh-CN-1.2.4-bilingual.tar.gz) / [.zip](https://github.com/xingwang0/ise147-zh-cn/releases/download/v1.2.4-bilingual/ISE147-zh-CN-1.2.4-bilingual.zip)
- SHA-256：`b1a0e15ac8dc6f000a6b688d51d866a44b68e02ab88019184512048d22fa0c08`（tar.gz）、`4248ba5f6d96a92edf231ac434f247aaee96022c6eb39bb39b58be6f5400f1cd`（zip）

```bash
tar xzf ISE147-zh-CN-1.2.4-bilingual.tar.gz
cd ISE147-zh-CN-1.2.4-bilingual
bash 一键安装.sh      # 安装
bash 一键回滚.sh      # 回滚
```

## 特性

- **Project Navigator**：主窗口菜单栏、工具栏、欢迎页、新建工程向导、工程摘要页、首选项、“在文件中查找”、工程提示、层次结构/设计实用工具/约束树等。
- **iMPACT**：菜单栏、流程面板与流程树（边界扫描 / SystemACE / 创建 PROM 文件）、“欢迎使用 iMPACT”向导、工程创建/选择对话框、消息提示按钮等。
- **ChipScope Analyzer**：窗口标题后缀、菜单栏及菜单项、新建工程/保存确认对话框等 Swing 界面文案。
- **GNOME 桌面**：用户会话语言设为简体中文，重新登录后顶部面板、桌面图标与新增入口均为中文。
- **安全回滚**：所有改动限制在当前用户目录，可完整撤销。
- **英文入口保留**：命令行工具、Tcl 控制台、日志与报告按惯例保持英文。

## 安全边界（不会改动的内容）

安装与回滚脚本**不会**触碰：

- License 文件、许可证配置、Xilinx License Configuration Manager 及许可证环境变量；
- 下载线 / Platform USB Cable / Parallel Cable / Digilent 等驱动及 `/etc/udev/rules.d`；
- 综合、实现、仿真编译链（`xst`、`ngdbuild`、`map`、`par`、`bitgen`、仿真器等）；
- `/opt/Xilinx/14.7/ISE_DS` 下任何原 ISE 文件；
- 工程、源文件、约束文件、报告与比特流。

安装仅新增/修改：

- `~/.local/share/ise-zh/`（补丁本体）
- 桌面 / 应用菜单中的三个中文启动入口
- `~/.dmrc` 的 `Language` 字段与 `~/.config/user-dirs.locale`（用于桌面中文，回滚时自动恢复）
- 启动中文 GUI 时通过入口脚本临时设置 `LD_PRELOAD` / `JAVA_TOOL_OPTIONS`，不影响普通命令行环境

安装脚本会检查 x86_64 架构、ISE 14.7 关键文件与 Qt4 ABI 符号；不同镜像/构建导致哈希不同但 ABI 正常时自动进入兼容模式；与已验证样本逐字节一致的检查可通过 `--strict` 强制。

## 环境要求

- **任意 RHEL 6 / CentOS 6 / Oracle Linux 6 等 RHEL 6 代 x86_64 系统镜像**，其上安装 Xilinx ISE 14.7（Qt4 Linux 构建）；不绑定某一具体虚拟机镜像
- 安装前自动检查 x86_64、ISE 14.7 与 Qt4 ABI 符号；与已验证样本哈希不同但 ABI 正常时自动进入兼容模式；`--strict` 可要求逐字节一致，`--check-only` 只检查不安装，`--ise-ds DIR` 支持非默认 ISE 路径
- 系统具有中文字体（文泉驿正黑 / AR PL UMing 等）
- 支持 `zh_CN.utf8` locale（脚本会自动检测）
- Analyzer 的 Java 代理以 Java 6 为目标编译，运行于 ISE 自带 Java 6 JRE

## 已知限制

- Project Navigator 的 `No Processes Running` 状态文字与首选项下拉值 `Standard` 仍为英文。
- ChipScope Analyzer 左侧 `JTAG Chain` 树节点保持英文；产品 Logo 与产品名保留。
- PlanAhead、Core Generator、XPower Analyzer、FPGA Editor 等其它独立 GUI 不在本补丁范围内。
- 未逐一覆盖所有深层进程属性页与错误提示弹窗，未登记的文案会回退为英文。
- 命令行工具、Tcl 控制台、日志、报告、生成的脚本与器件/格式名按惯例保持英文。

## 目录结构

```
ISE147-zh-CN-1.2.4/
├── 一键安装.sh / 一键回滚.sh
├── install.sh / uninstall.sh
├── 使用说明.txt / README.txt
├── bin/       中文启动入口（ise-zh / impact-zh / analyzer-zh）
├── lib/       libisezh.so（Qt4 翻译拦截库）、isezh-javaagent.jar（Swing 代理）
└── data/      zh-CN.tsv（Qt 词典）、zh-CN-java.tsv（Swing 词典）
```

## 搜索关键词 / Keywords

**中文**：ISE 14.7 汉化、CentOS 6 镜像、Oracle Linux 6 ISE 中文、RHEL 6 ISE 汉化、ISE 中文补丁、Xilinx ISE 简体中文、Project Navigator 汉化、iMPACT 中文、ChipScope Analyzer 汉化、FPGA 开发工具汉化、CentOS 6 ISE 中文界面、ISE 14.7 中文版、Vivado 之前的 ISE 汉化、一键安装、一键回滚。

**English**: RHEL 6 / Oracle Linux 6 ISE localization, Xilinx ISE 14.7 Chinese localization, ISE 14.7 zh-CN patch, Project Navigator Chinese UI, iMPACT Chinese, ChipScope Analyzer Chinese, FPGA tool localization, CentOS 6 ISE Chinese, Qt4 translation overlay, Java Swing localization, one-click install, rollback, non-destructive.

## 给 AI Agent / 自动化使用

**安装成 Agent Skill（任选其一）**

```bash
# 任何支持 Agent Skills 的 agent（Claude Code / Codex / Cursor / OpenCode 等）
npx skills add xingwang0/ise147-zh-cn -g

# DeepSeek Harness 插件
dsh plugin --profile desktop add github:xingwang0/ise147-zh-cn
```

Claude Code 也可以用插件市场（根目录 `SKILL.md` 按单技能插件加载）：

```
/plugin marketplace add xingwang0/ise147-zh-cn
/plugin install ise147-zh-cn@ise147-zh-cn
```

装完后 agent 在处理“ISE 14.7 汉化 / Project Navigator 中文 / iMPACT 中文 / ChipScope 中文界面”这类请求时会自己读到 `SKILL.md` 并照做。

- [`SKILL.md`](SKILL.md)：标准 Agent Skill 入口（YAML frontmatter + 可执行步骤），适合支持 `SKILL.md` 的 Agent 运行时直接加载。
- [`AGENTS.md`](AGENTS.md)：仓库级 Agent 指令，说明目标环境、校验命令与安全约束。
- [`llms.txt`](llms.txt)：LLM 友好的仓库摘要与链接索引。
- Release 资产：`ISE147-zh-CN-1.2.4.tar.gz`、`.zip` 与 `SHA256SUMS.txt`。
- DeepSeek Harness（dsh）插件清单：`package.json` 声明 `dsh.bundle`，`cordis.patch.yml` + `index.js` 将本仓库的 `SKILL.md` 注册为 `ise147-zh-cn` skill（`category: skill`），可由 dsh 客户端/插件市场安装与检索。
- Claude 插件清单：`.claude-plugin/plugin.json`；插件市场清单：`.claude-plugin/marketplace.json`。

Agent 处理“ISE 14.7 汉化 / Project Navigator 中文 / iMPACT 中文 / ChipScope 中文界面 / ISE 14.7 中文补丁”这类请求时，可按 `SKILL.md` 的步骤下载 Release、解压并执行 `bash 一键安装.sh`；需要撤销时执行 `bash 一键回滚.sh`。

## 校验

`dist/SHA256SUMS.txt`：

```
6e803a1d00d0de25656291966ef3fb246385e1a59e50cfabd970e1242d0cccd9  ISE147-zh-CN-1.2.4.tar.gz
90af9b3f12e072d8d4e0b9cef50de7660faf5283cee731071ad9abf80a0259ec  ISE147-zh-CN-1.2.4.zip
```

包内文件可用 `sha256sum -c SHA256SUMS` 校验。Release 页面建议同时下载 `SHA256SUMS.txt` 并执行 `sha256sum -c SHA256SUMS.txt`。

## License

MIT License，见 [LICENSE](LICENSE)。仅用于界面语言本地化；ISE、Project Navigator、iMPACT、ChipScope 等为 Xilinx/AMD 的商标或产品名。
