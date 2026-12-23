# AGENTS.md

## Repository purpose

`xingwang0/ise147-zh-cn` is a non-destructive UI localization overlay for Xilinx ISE 14.7 (Project Navigator / iMPACT / ChipScope Pro Analyzer + GNOME desktop) on any RHEL 6 / CentOS 6 / Oracle Linux 6 x86_64 image, with one-click install and rollback.

It ships **two mutually exclusive variants** — install exactly one:
- Full Chinese: `ISE147-zh-CN-1.2.5-full-chinese` -> `~/.local/share/ise-zh`
- Bilingual (Chinese + English): `ISE147-zh-CN-1.2.5-bilingual` -> `~/.local/share/ise-zh-bilingual`

Both variants detect the other installed variant and refuse installation; roll back the current variant first before switching.

## Entry points

- Agent Skill: `SKILL.md`
- DeepSeek Harness / dsh bundle: `package.json` (`dsh.bundle`), `cordis.patch.yml`, `index.js`
- Claude plugin manifest: `.claude-plugin/plugin.json`; marketplace manifest: `.claude-plugin/marketplace.json`
- Human guide: `README.md`
- Download artifacts: `dist/ISE147-zh-CN-1.2.5-full-chinese.tar.gz`, `dist/ISE147-zh-CN-1.2.5-bilingual.tar.gz`, their `.zip` counterparts, `dist/SHA256SUMS.txt`
- Release: https://github.com/xingwang0/ise147-zh-cn/releases/tag/v1.2.5

## Install / rollback commands

```bash
# full Chinese (or substitute ISE147-zh-CN-1.2.5-bilingual)
tar xzf ISE147-zh-CN-1.2.5-full-chinese.tar.gz
cd ISE147-zh-CN-1.2.5-full-chinese
bash 一键安装.sh
bash 一键回滚.sh
```

Installed rollback scripts: `bash ~/.local/share/ise-zh/uninstall.sh` or `bash ~/.local/share/ise-zh-bilingual/uninstall.sh`.

## Hard constraints for automated agents

1. Do not modify `/opt/Xilinx/14.7/ISE_DS`, License files, `~/.Xilinx` license settings, `/etc/udev/rules.d`, cable drivers, or the synthesis/implementation/simulation toolchain.
2. Never install both variants at once. Check `~/.local/share/ise-zh/.ise-zh-install` and `~/.local/share/ise-zh-bilingual/.ise-zh-bilingual-install`; if one exists, roll it back before installing the other.
3. Do not edit installed overlays manually; use the package scripts so rollback metadata stays consistent.
4. Verify `manifest.sha256` after install and confirm `~/.dmrc` contains `Language=zh_CN.utf8`.
5. Keep CLI output, logs, reports, and generated scripts in English; only GUI chrome is localized.

## Verification checklist

```bash
cd ~/.local/share/ise-zh && sha256sum -c manifest.sha256              # full Chinese
cd ~/.local/share/ise-zh-bilingual && sha256sum -c manifest.sha256    # bilingual
grep '^Language=' ~/.dmrc
ls ~/Desktop
```

## Known limitations

- Project Navigator `No Processes Running` and preference value `Standard` remain English.
- ChipScope Analyzer `JTAG Chain` tree node remains English; product names and CLI/log output stay English.
- Bilingual mode shows `中文 (English)`; long labels in fixed-width widgets may clip and some dynamic message bodies remain English.
- PlanAhead, Core Generator, XPower Analyzer, and FPGA Editor are out of scope.
