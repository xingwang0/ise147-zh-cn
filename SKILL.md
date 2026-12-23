---
name: ise147-zh-cn
description: Install, verify, or roll back the Simplified Chinese UI patch for Xilinx ISE 14.7 (Project Navigator, iMPACT, ChipScope Pro Analyzer) on any RHEL 6 / CentOS 6 / Oracle Linux 6 x86_64 image with ISE 14.7 installed (not tied to one VM image). Use when the user asks for ISE 14.7 汉化 / 中文界面 / 中文补丁 / Project Navigator 汉化 / iMPACT 中文 / ChipScope Analyzer 汉化, or needs one-click install/rollback with GNOME desktop Chinese and no changes to License, drivers, or the compile toolchain.
license: MIT
metadata:
  version: 1.2.4
  tags: [xilinx-ise, fpga, chinese-localization, zh-cn, centos6, qt4, java-swing]
---

# ISE 14.7 简体中文界面补丁（ise147-zh-cn）

Non-destructive Simplified Chinese UI overlay for Xilinx ISE 14.7 on any RHEL 6 / CentOS 6 / Oracle Linux 6 x86_64 image. It localizes the GUI of **Project Navigator**, **iMPACT**, and **ChipScope Pro Analyzer**, switches the GNOME session language to `zh_CN.utf8`, and provides one-click install/rollback across RHEL 6-era x86_64 images (compatibility checked by architecture + Qt4 ABI, not by a single image hash). It never modifies License files, cable drivers, or the synthesis/implementation/simulation toolchain.

## When to use

Use this skill when the user asks for:

- “ISE 14.7 汉化” / “ISE 中文补丁” / “Project Navigator 汉化” / “iMPACT 中文” / “ChipScope 中文界面”
- “Xilinx ISE 14.7 Chinese localization / zh-CN UI”
- Installing, verifying, or rolling back `ise147-zh-cn` on a CentOS 6 ISE 14.7 VM
- Making the GNOME top panel (Applications / Places / System) Chinese on that ISE VM

Do not use it for PlanAhead, Core Generator, XPower, FPGA Editor, Vivado, or non-ISE software.

## Quick start

Release: `https://github.com/xingwang0/ise147-zh-cn/releases/tag/v1.2.4`

```bash
# Download and verify
curl -L -O https://github.com/xingwang0/ise147-zh-cn/releases/download/v1.2.4/ISE147-zh-CN-1.2.4.tar.gz
curl -L -O https://github.com/xingwang0/ise147-zh-cn/releases/download/v1.2.4/SHA256SUMS.txt
sha256sum -c SHA256SUMS.txt

# Install
tar xzf ISE147-zh-CN-1.2.4.tar.gz
cd ISE147-zh-CN-1.2.4
bash 一键安装.sh
```

The installer returns 0 on success, copies the overlay to `~/.local/share/ise-zh`, creates three Chinese desktop entries, sets `~/.dmrc` to `Language=zh_CN.utf8` and `~/.config/user-dirs.locale` to `zh_CN`, and backs up the original config. If the GNOME panel is still English, log out and log back in.

## Bilingual variant

A separate `中文 (English)` bilingual edition lives in `ISE147-zh-CN-1.2.4-bilingual/` (Release `v1.2.4-bilingual`). It installs to `~/.local/share/ise-zh-bilingual` with its own desktop entries, switches the GNOME desktop to Chinese with the same approach as the pure Chinese patch (using its own backup files), and can coexist with the pure Chinese patch.

## Rollback

```bash
cd ISE147-zh-CN-1.2.4
bash 一键回滚.sh
# or, after the package folder is gone:
bash ~/.local/share/ise-zh/uninstall.sh
```

Rollback removes the overlay and the three Chinese desktop entries and restores `~/.dmrc` and `~/.config/user-dirs.locale` to their pre-install values.

## Verification

```bash
cd ~/.local/share/ise-zh && sha256sum -c manifest.sha256
ls ~/Desktop
grep '^Language=' ~/.dmrc
```

Launch the Chinese GUI with `~/.local/share/ise-zh/bin/ise-zh` (Project Navigator), `impact-zh` (iMPACT), or `analyzer-zh` (ChipScope Analyzer). The original `ise`, `impact`, and `analyzer` commands remain English and untouched.

## Safety constraints

- Never touch `/opt/Xilinx/14.7/ISE_DS` or any original ISE file.
- Never change License files, `~/.Xilinx` license settings, `/etc/udev/rules.d`, cable drivers, or `xst`/`ngdbuild`/`map`/`par`/`bitgen`.
- All writes stay under the current user's home directory (`~/.local/share/ise-zh`, `~/Desktop`, `~/.local/share/applications`, `~/.dmrc`, `~/.config`).
- The installer verifies key ISE hashes before installing and aborts on mismatch.

## Expected state after install

- Desktop: `Xilinx ISE 中文版`, `iMPACT 中文版`, `ChipScope Analyzer 中文版` in addition to the three original English shortcuts.
- `~/.local/share/ise-zh/`: `bin/`, `lib/`, `data/`, `manifest.sha256`, `uninstall.sh`.
- Known remaining English strings: Project Navigator `No Processes Running` and `Standard`; Analyzer `JTAG Chain` tree node; product names/logos and CLI/log output intentionally stay English.
