# Changelog

All notable changes to `shade` are documented in this file.

## [Unreleased]

### Added
- Built-in Material 3 Expressive H & HV terminal themes (`h-obsidian` / `h-expressive-dark` / `h-dark` / `h`, `h-daylight` / `h-expressive-light` / `h-light`, `hv-midnight` / `hv-dark` / `hv`, and `hv-daylight` / `hv-light`) in `src/config.hln` while keeping `h-crimson` intact, with unit coverage in `tests/shade_test.hln`.

## [0.1.4] - 2026-12-24

### Added
- Right-click context menu (`ContextMenu` in `src/render.hln`, wired in `src/main.hln`) with Copy, Paste, Find, Clear Scrollback, and New Tab entries, theme-aware borders, subtle shadow, hover highlight, disabled `Copy` state when no text is selected, edge flipping/clamping, pointer cursor updates, and `Shift+Right-Click` override inside mouse-reporting apps.
- Interactive scrollback scrollbar (`ScrollbarGeom` in `src/render.hln`, wired in `src/main.hln`): visible resting track and thumb whenever scrollback exists, click-on-track page jumps (`scrollbar_track_page_delta`), `Shift+Click` / middle-click direct track jumps, smooth thumb dragging even when the pointer leaves the narrow bar while held, hover widening, search-match ticks along the track, and 64-bit math for large scrollbacks.
- Keyboard single-line scrollback (`Shift+Up` / `Shift+Down`) alongside `Shift+PageUp` / `Shift+PageDown` / `Shift+Home` / `Shift+End`, plus `scroll-on-output`, `scroll-on-keystroke`, and `visual-bell` config options (`src/config.hln`, `src/main.hln`).
- Interactive scrollback search overlay (`Ctrl+Shift+F`, `SearchState` in `src/term.hln`, `SearchBarGeom` in `src/render.hln`, wired in `src/main.hln`): incremental case-insensitive search with `Alt+C` / `[Aa]` case toggle, `Enter` / `Shift+Enter` / `F3` next/previous match cycling, match counter, current-match and secondary-match cell highlights, clickable navigation/close buttons, and `Esc` close.
- Double-click word selection, triple-click full-line selection, and word/line drag-extend (`src/term.hln`, `src/main.hln`), plus `Ctrl+Shift+A` select-all and `Ctrl+Shift+K` clear-scrollback shortcuts.
- URL detection (`term_url_at_cell` in `src/term.hln`) with `Ctrl+Hover` accent underline and pointer cursor, and `Ctrl+Click` opening via `xdg-open` / `open` using double-fork without blocking (`pty_open_url` in `src/pty.hln`).
- Subtle visual bell flash on standalone BEL (`\x07`) with smooth fade-out on the active pane and an unread bell indicator dot on inactive tabs (`src/term.hln`, `src/workspace.hln`, `src/render.hln`, `src/main.hln`).
- Numpad zoom shortcuts (`Ctrl+KP_+`, `Ctrl+KP_-`, `Ctrl+KP_0`) and `Ctrl+Shift+0` zoom reset (`src/display.hln`, `src/main.hln`).
- XFCE-style always-visible top tab bar (`TabBarGeom` / `TabBarHit` in `src/render.hln`, `ws_select_tab` / `ws_step_tab` / `ws_close_tab` in `src/workspace.hln`, `scale_compute_pane_area` in `src/scale.hln`, wired in `src/main.hln`): displays tab title (OSC 2 title, CWD, process name, or `Terminal`), active-tab accent stripe, clickable and hoverable close (`×`) and new-tab (`+`) buttons, middle-click tab close, narrow-window shrinking, pointer cursor updates, `Ctrl+PageDown` / `Ctrl+PageUp` cycling alongside `Ctrl+Tab` / `Ctrl+Shift+Tab`, background/active title refresh, and context-menu top clamping below the tab bar.

### Fixed
- Prefer AMD `Tccd*` core chiplet die sensors (max across CCDs) and `Tdie` over `Tctl` on `k10temp`/`zenpower`, prefer `Package id` on Intel `coretemp`, and prioritize CPU hwmon drivers over `acpitz` (`src/telemetry.hln`, `tests/shade_core_bugs_test.hln`).
- Allow mouse wheel scrolling anywhere in the window when a single pane (or zoomed pane) is shown, instead of dropping wheel events over the status or tab bar (`src/main.hln`).
- Clear scrollbar hover state when the pointer leaves the window, guard against stuck scrollbar drag on same-frame press/release, and clear top/bottom padding strips along the scrollbar lane during partial redraws (`src/render.hln`, `src/main.hln`).

## [0.1.3] - 2026-12-23

### Added
- Built-in `h-crimson` (`h-obsidian` / `h`) theme preset in `src/config.hln`.
- Fontconfig (`libfontconfig.so.1`) font resolution and Debian `/usr/share/fonts/truetype/` lookup paths in `src/font.hln`.
- Standard terminal CLI flags (`-x`, `-T`/`--title <text>`, `--dir <path>`, `--working-directory`, `--app-id <id>`) and multi-argument shell-safe `exec` quoting for `-e`/`-x`/`--` in `src/main.hln`.

### Changed
- Made the minimal floating-icon shell prompt (OS icon, home/folder path, git branch, floating telemetry, and `❯` input line with zero Powerline ribbon bars) and `show-os-logo = prompt` (prompt line only, hidden on the bottom status bar) the default in `src/shell_prompt.hln` and `src/config.hln`.
- Expanded `/etc/os-release` exact distro matching in `src/sysprobe.hln` (`aurora`, `bluefin`, `steamos`, `tails`) alongside existing Linux, BSD, macOS, Windows, and `ID_LIKE` detection.

### Fixed
- Set X11 `WM_CLASS` (`<app_id>\0Shade\0`) in `src/display.hln` so desktop environments, compositors, and window managers match `shade` windows consistently.
- Restored default signal dispositions (including `SIGPIPE`) in PTY child processes (`src/pty.hln`) so pipelines inside `shade` do not inherit `SIG_IGN` from the display layer.
- Fixed CLI `--title` / `-T` being overwritten on startup by `Terminal`'s default `"shade"` title (`src/term.hln`, `src/main.hln`), and stopped oversized (> 16 KiB) OSC sequences from dispatching truncated payloads.
- Fixed DECSET 2026 (`?2026h`) synchronized output busy-spinning at 100% CPU after the 200 ms timeout elapsed, added `?1003h` buttonless hover motion reporting (button code 35), and restricted `Ctrl+Shift` window shortcuts to `!alt_down` in `src/main.hln`.
- Fixed Wayland fullscreen toggle saving/restoring pre-fullscreen logical dimensions (`disp_set_fullscreen` / `xdg_toplevel.configure`), updated frozen `buf_logical_w/h` and `buf_int_scale` when `shm_dirty` clears with unchanged physical dimensions, clamped `xkb_*_get_utf8` lengths against stack overread, stopped `KEY_RIGHTALT` (AltGr) from clobbering `alt_down` under XKB, and enabled X11 fractional scales below `1.0` in `src/display.hln`.
- Aligned Unicode wide/zero-width classification in `src/font.hln` with `src/term.hln`, allowed generic Fontconfig aliases (`monospace`, `sans-serif`, `serif`, `system-ui`), vertically centered Nerd Font icons and clamped Powerline separator glyphs inside `cell_h`, added a geometric home icon fallback (`U+F015`/`U+F02DC`), widened status-bar `draw_pill` icon boxes for 1:1 native Nerd icon sharpness, kept underline and hollow unfocused cursors single-cell wide on Nerd Font icons, honored `cfg.widget_*` toggles in `widget-position = bar`, and showed the active split pane's CWD in the tab bar (`src/render.hln`).
- Added Ghostty decimal `font-size` parsing (e.g. `14.5`) in `src/config.hln` and PID-scoped atomic temp files with `0600` fallback permissions in `src/telemetry.hln` and `src/shell_prompt.hln`.

## [0.1.2] - 2026-12-19

### Changed
- Licensed under `BSD-3-Clause` (`LICENSE` and `h.toml`).
- Added `HOMEBREW_PREFIX` `dlopen` fallback paths in `src/display.hln` (`d_dlopen_homebrew_lib` for `libX11.so.6`) and `src/font.hln` (`libfreetype.so.6`, alongside `/opt/homebrew/lib/libfreetype.6.dylib`).

### Fixed
- **VT Emulator, Wide Characters & Selection (`src/term.hln`, `tests/shade_core_bugs_test.hln`):**
  - Added Unicode width handling for East Asian wide characters, emoji, and zero-width combining marks while keeping Nerd Font PUA glyphs single-width, tracked continuation cells (`attr_wide_cont`), cleared orphaned halves on partial overwrites/edits/narrow resizes, and snapped selection boundaries atomically across wide characters without inserting spurious spaces.
  - Hardened CSI prefix/intermediate dispatch and saturating parameter parsing, added ITU T.416 colon-subparameter SGR support (`38:2::r:g:b`, `4:0`–`4:5`, `58`), `attr_hidden` (SGR 8/28), strict streaming UTF-8 validation (`U+FFFD` replacement for overlongs/surrogates/truncations), margin-aware cursor movement, `DECOM`, `REP`, `CHT`/`CBT`/`HPA`/`HPR`/`VPR`, `DECSTR`, `DECSCNM` (`?5`), `DECSET 1004`/`1048`/`2026`, `ED 3` scrollback-only clear with selection adjustment, OSC 8/10/11/52 handling, and viewport-offset mapping for dirty rows when scrolled back.
- **Display, Wayland/X11, Font Rasterizer & Rendering (`src/{display,render,font,scale,main}.hln`, `tests/shade_render_bugs_test.hln`):**
  - Prevented Wayland `wl_shm` overwrites when both compositor buffers are busy (`wl_buffer.release` tracking), looped partial socket writes with `POLLOUT`, froze per-buffer logical dimensions and integer scale at SHM allocation, added dynamic `libxkbcommon` keymap/compose/CapsLock support and clean key-repeat cancellation, and upgraded Wayland/X11 clipboard handling to non-blocking 1 MiB dynamic buffers with `SIGPIPE` protection and empty-selection clearing.
  - Fixed X11 `FocusIn`/`FocusOut` modifier resets, Unicode and F1–F12 keysym decoding, zero-dimension damage guards, and `_NET_WM_NAME` UTF-8 titles; wired `DECSET 1004` focus reporting, `DECSET 2026` synchronized output (200 ms timeout), OSC 10/11 theme color sync, and OSC 52 base64 clipboard writes.
  - Fixed FreeType negative `pitch` row order, `MONO`/`GRAY2`/`GRAY4`/`BGRA` bitmap unpacking, Porter-Duff premultiplied color glyph blending, hash-cache eviction on probe saturation, and init-failure handle cleanup.
  - Switched row rendering to a 2-pass clipped pane-interior pipeline honoring wide characters, `attr_hidden`, and `DECSCNM` reverse video, clipped inline prompt widgets and scrollbars to pane bounds with accurate `DamageRect` tracking, fixed tiny-window layout clamping in `scale.hln`, replaced fixed 8 ms busy polling with multi-FD `poll()` + non-blocking `pty_write_nonblock` FIFO write queues, fixed single-tab `Alt+1..9` forwarding, single-frame press+release selection drags, chrome click bounds, last-pane exit, and full live config reload (`Ctrl+Shift+,`).
- **PTY, Workspace, Config, Shell Prompt & Probes (`src/{pty,workspace,config,shell_prompt,sysprobe,telemetry}.hln`, `Makefile`):**
  - Set `FD_CLOEXEC` before `fork()`, enabled Linux `IUTF8` on slave PTYs, added non-blocking `pty_write_nonblock`, bounded retry loops in `pty_write_bytes`/`pty_read_nonblock`, process-group `SIGHUP`/reap loops on close, and even split remainder distribution + focus/zoom restoration in `workspace.hln`.
  - Added quote unescaping, inline comment handling, `#RGB`/`0xRRGGBB` hex colors, decimal `%` opacity, tokenized widget lists, and clean Omarchy theme reloads in `config.hln`; eliminated shell prompt injection while preserving existing bash `PROMPT_COMMAND` and zsh `precmd_functions`/`ZDOTDIR`; improved deleted-cwd handling, `.git` worktree resolution, `shorten_path`, `parse_osc7_path`, and atomic `0600` telemetry writes with negative-temperature rejection.
  - Updated `Makefile` `make test` to run `tests/shade_test.hln`, `tests/shade_core_bugs_test.hln`, and `tests/shade_render_bugs_test.hln`.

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
