---
name: ise147-zh-cn
description: Install, verify, or roll back the ISE 14.7 UI localization patch for Xilinx ISE 14.7 (Project Navigator, iMPACT, ChipScope Pro Analyzer) on any RHEL 6 / CentOS 6 / Oracle Linux 6 x86_64 image with ISE 14.7 installed. Offers two mutually exclusive variants (full Chinese or Chinese-English bilingual) plus GNOME desktop Chinese; one-click install/rollback, no changes to License, drivers, or the compile toolchain. Use when the user asks for ISE 14.7 汉化 / 中文界面 / 中文补丁 / 中英对照 / 双语界面 / Project Navigator 汉化 / iMPACT 中文 / ChipScope Analyzer 汉化.
license: MIT
metadata:
  version: 1.2.5
  tags: [xilinx-ise, fpga, chinese-localization, zh-cn, bilingual, centos6, qt4, java-swing]
---

# ISE 14.7 界面汉化补丁（ise147-zh-cn）

Non-destructive UI localization for Xilinx ISE 14.7 on any RHEL 6 / CentOS 6 / Oracle Linux 6 x86_64 image, covering **Project Navigator**, **iMPACT**, **ChipScope Pro Analyzer**, and the GNOME desktop. It never modifies License files, cable drivers, or the synthesis/implementation/simulation toolchain.

## Two variants — choose exactly one

**The two variants are mutually exclusive and cannot be installed at the same time.** Each installer detects the other variant and refuses with a message to roll it back first.

| Variant | Archive | App UI | GNOME desktop | Install dir |
|---|---|---|---|---|
| Full Chinese (`full-chinese`) | `ISE147-zh-CN-1.2.5-full-chinese.tar.gz` / `.zip` | Simplified Chinese | Chinese | `~/.local/share/ise-zh` |
| Bilingual (`bilingual`) | `ISE147-zh-CN-1.2.5-bilingual.tar.gz` / `.zip` | `中文 (English)` | Chinese | `~/.local/share/ise-zh-bilingual` |

## Quick start (full Chinese; substitute `bilingual` for the bilingual variant)

Release: `https://github.com/xingwang0/ise147-zh-cn/releases/tag/v1.2.5`

```bash
curl -L -O https://github.com/xingwang0/ise147-zh-cn/releases/download/v1.2.5/ISE147-zh-CN-1.2.5-full-chinese.tar.gz
curl -L -O https://github.com/xingwang0/ise147-zh-cn/releases/download/v1.2.5/SHA256SUMS.txt
sha256sum -c SHA256SUMS.txt

tar xzf ISE147-zh-CN-1.2.5-full-chinese.tar.gz
cd ISE147-zh-CN-1.2.5-full-chinese
bash 一键安装.sh
```

For the bilingual variant use `ISE147-zh-CN-1.2.5-bilingual.tar.gz` and `cd ISE147-zh-CN-1.2.5-bilingual`; its desktop entries are named `... 中英对照版` and its GUI text looks like `文件 (File)`, `新建工程 (New Project)`.

The installer returns 0 on success, copies the overlay to the variant's install dir, creates three Chinese desktop entries, sets `~/.dmrc` to `Language=zh_CN.utf8` and `~/.config/user-dirs.locale` to `zh_CN` (backing up the original), and refuses if the other variant is installed. If the GNOME panel is still English, log out and log back in.

## Switching variants / rollback

```bash
# roll back the currently installed variant first
cd ISE147-zh-CN-1.2.5-full-chinese && bash 一键回滚.sh
# (or cd ISE147-zh-CN-1.2.5-bilingual && bash 一键回滚.sh)
# then install the other variant
```

Installed rollback scripts: `bash ~/.local/share/ise-zh/uninstall.sh` or `bash ~/.local/share/ise-zh-bilingual/uninstall.sh`. Rollback removes the overlay and its three desktop entries and restores `.dmrc` / `user-dirs.locale` to pre-install values.

## Verification

```bash
cd ~/.local/share/ise-zh && sha256sum -c manifest.sha256              # full Chinese
cd ~/.local/share/ise-zh-bilingual && sha256sum -c manifest.sha256    # bilingual
grep '^Language=' ~/.dmrc
ls ~/Desktop
```

Launch the localized GUI via `~/.local/share/ise-zh/bin/ise-zh` / `impact-zh` / `analyzer-zh` (full Chinese) or `~/.local/share/ise-zh-bilingual/bin/ise-zh-bi` / `impact-zh-bi` / `analyzer-zh-bi` (bilingual). Original `ise`, `impact`, `analyzer` commands remain English.

## Safety constraints

- Never touch `/opt/Xilinx/14.7/ISE_DS`, License files, `~/.Xilinx` license settings, `/etc/udev/rules.d`, cable drivers, or `xst`/`ngdbuild`/`map`/`par`/`bitgen`.
- Do not install both variants at once; do not edit installed overlays manually.
- All writes stay under the current user's home directory.
- Installer checks x86_64, ISE 14.7 files, and Qt4 ABI symbols; hash differences are handled in compatibility mode (`--strict` requires exact sample hash).

## Known limitations

- Project Navigator `No Processes Running` and preference value `Standard` remain English.
- ChipScope Analyzer `JTAG Chain` tree node remains English; product names/logos and CLI/log output stay English.
- Bilingual mode may truncate long labels in fixed-width widgets; some dynamic message bodies stay in English.
- PlanAhead, Core Generator, XPower Analyzer, and FPGA Editor are out of scope.
