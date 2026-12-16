# Changelog

All notable changes to `shade` are documented in this file.

## [0.1.1] - 2026-12-16

### Changed
- Added Homebrew install instructions (`brew install buntatoes/tap/shade`) alongside `hlpkg` in `README.md`.
- Updated `Required Notice` copyright metadata in `LICENSE`.

## [0.1.0] - 2026-12-16

### Added
- **Background Transparency & Opacity (`src/{config,font,display,render,main}.hln`):**
  - Added Ghostty-compatible `background-opacity` (`opacity`) config option (`0.0`–`1.0` or `0%`–`100%`, default `1.0`) and `--opacity=` / `--background-opacity=` CLI flags with live reload (`Ctrl+Shift+,`).
  - Switched Wayland `wl_shm` buffers to premultiplied `ARGB8888`, added 32-bit `TrueColor` ARGB visual selection on X11 with automatic 24-bit fallback, and upgraded glyph blending to exact premultiplied Porter-Duff `SRC_OVER` so text stays opaque and halo-free over translucent backgrounds.
- **Dirty-Row Partial Redraws & Surface Damage (`src/{term,render,display,main}.hln`):**
  - Added 2-bit double-buffered per-row dirty tracking on `Terminal`, `DamageRect` bounding-box accumulation in `render_frame_dirty`, partial `wl_surface.damage_buffer` / `wl_surface.damage` commits on Wayland, and partial `XPutImage` blits on X11.
  - Scoped cursor blink and probe/telemetry refreshes to only affected rows or status chrome, avoiding full-frame repaints on idle or bare pointer motion.
- **Adaptive OS/Distro Status Support & Logo Placement (`src/{sysprobe,config,render,shell_prompt}.hln`):**
  - Added `show-os-logo` (`none`, `bar`, `prompt`, `both`) config option and `--os-logo=` CLI flag, defaulting to `none` so OS logos stay hidden unless enabled.
  - Expanded `/etc/os-release` and platform detection across 35+ Linux distributions (including Solus, openSUSE Tumbleweed/Leap/MicroOS, Void, Arch, Omarchy, CachyOS, EndeavourOS, Manjaro, Garuda, Artix, Fedora, Nobara, Bazzite, Ubuntu, Pop!_OS, Linux Mint, Elementary, Zorin, Debian, Kali, Devuan, Parrot, Raspbian, NixOS, Gentoo, Alpine, Rocky, AlmaLinux, CentOS, RHEL, Slackware, Mageia, and custom `ID` fallback) plus FreeBSD, OpenBSD, NetBSD, macOS, and Windows.
- **Homebrew & `hlpkg` Distribution Support (`h.toml`, `h.lock`, `src/{font,display}.hln`):**
  - Updated `hlwin` dependency to `buntatoes/hllibs` `v0.4.2` with verified `h.lock` SHA-256 and added Linuxbrew/Homebrew library search paths for `libfreetype` and `libX11`.
  - Heap-allocated Wayland/X11 clipboard buffers and removed by-value 4 KiB message buffer returns in `display.hln` to cut `-O2` build times.
