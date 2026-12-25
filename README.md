<div align="center">
<p>
  <img src="assets/shade-logo.png" alt="Shade" width="112" />
</p>
<h1><strong>shade</strong></h1>
<p>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-BSD--3--Clause-green.svg" alt="License: BSD-3-Clause" /></a>
</p>
<p><strong>Linux and FreeBSD only for now</strong></p>
</div>

A fast terminal emulator written in [H](https://github.com/hlangdev/h-lang), with Ghostty-style config, Nerd Font icons, a built-in shell prompt, and a status bar for your directory, git branch, and active command.

Runs natively on **Wayland** and **X11** on any GPU (NVIDIA, AMD, Intel, or software).

> [!NOTE]
> **Developer's Note:** AI was used throughout development of this project.

## Install

With [Homebrew](https://brew.sh) (Linux):

```sh
brew trust hlangdev/hlang
brew install hlangdev/hlang/shade
```

With `hlpkg` (binary + Linux desktop entry):

```sh
hlpkg install hlangdev/shade
```

Or build from source (requires [`hlc`](https://github.com/hlangdev/h-lang)):

```sh
make build
./build/shade
```

To install the binary, desktop entry, and icon to `~/.local` (override with `PREFIX=/path`):

```sh
make install
```

Launch **Shade** from your Applications menu, or run `shade` in a terminal (`nohup shade >/dev/null 2>&1 &` if you plan to close that terminal).

## Features

- Native Wayland and X11 support on any GPU (`--backend=wayland` or `--backend=x11`), with background opacity (`background-opacity`) and partial dirty-row redraws
- Built-in minimal floating-icon shell prompt for `bash` and `zsh` (OS icon, directory, git branch, live CPU/RAM/temperature telemetry, and `❯` input line) with zero external prompt tools required
- Optional right-aligned sparkline HUD or status-bar hardware widgets (`Ctrl+Shift+H` to cycle)
- Built-in status bar (`bottom`, `top`, or `none`) showing the active directory, git branch, running process, and optional OS icon
- Fontconfig and Nerd Font auto-detection (`JetBrainsMono NF`, `Maple Mono NF`, generic `monospace`, etc.) with bold, italic, symbol, and wide/combining Unicode support
- Ghostty-style config at `~/.config/shade/config` with live reload (`Ctrl+Shift+,`), built-in themes (`tokyo-night`, `catppuccin-mocha`, `gruvbox-dark`, `dracula`, `nord`, `h-crimson`), and Omarchy theme auto-sync
- Automatic WCAG contrast protection for highlighted text (`minimum-contrast`)
- Always-visible top tab bar (clickable tabs, `+`/`×` buttons, middle-click close, inactive-tab bell dot), horizontal/vertical splits with pane zoom, interactive scrollback scrollbar with search-match ticks, right-click context menu (`Shift+Right-Click` in mouse-reporting apps), incremental scrollback search (`Ctrl+Shift+F`), double/triple-click word and line selection, `Ctrl+Click` URL opening, subtle visual bell, 24-bit truecolor, OSC 52 clipboard, and standard terminal CLI flags (`-e`/`-x`/`--`, `--dir`, `-T`/`--title`, `--app-id`)

## Shortcuts

- `Ctrl+Shift+T` / `Ctrl+Shift+W` — New tab / close active pane
- `Ctrl+Tab` / `Ctrl+Shift+Tab` / `Ctrl+PageDown` / `Ctrl+PageUp` / `Alt+1`–`9` — Switch tabs
- `Ctrl+Shift+D` / `Ctrl+Shift+E` — Split right / split down
- `Ctrl+Shift+Arrow` — Switch focus between split panes
- `Ctrl+Shift+Z` — Zoom active split
- `Ctrl+Shift+C` / `Ctrl+Shift+V` / `Ctrl+Shift+A` — Copy / paste / select all
- `Ctrl+Shift+F` / `Ctrl+Shift+K` — Search scrollback (`Alt+C` case toggle, `Enter`/`Shift+Enter`/`F3`) / clear scrollback
- `Shift+Up` / `Shift+Down` / `Shift+PageUp` / `Shift+PageDown` / `Shift+Home` / `Shift+End` — Scroll history
- `Ctrl+=` / `Ctrl+-` / `Ctrl+0` (or numpad `Ctrl+KP_+` / `Ctrl+KP_-` / `Ctrl+KP_0`, `Ctrl+Shift+0`) — Font size zoom in / out / reset
- `Ctrl+Shift+H` — Cycle hardware widgets (`inline` / `right` / `bar` / `none`)
- `Ctrl+Shift+,` — Reload config and theme
- `F11` — Fullscreen

## Config

Config is loaded from `$XDG_CONFIG_HOME/shade/config` (default `~/.config/shade/config`), or a custom path via `--config=<path>`:

```ini
theme = auto
font-family = JetBrainsMono Nerd Font
font-size = 15
cursor-style = block
status-bar = bottom
show-os-logo = prompt
background-opacity = 1.0
# minimum-contrast = 4.5
```

Common options:

- `theme` — `auto` (Omarchy theme sync, falls back to `tokyo-night`), `tokyo-night`, `catppuccin-mocha`, `gruvbox-dark`, `dracula`, `nord`, or `h-crimson`
- `font-family`, `font-size` (`8`–`40`, decimals allowed), `window-padding-x`, `window-padding-y`
- `cursor-style` (`block`, `bar`, `underline`), `cursor-style-blink` (`true`/`false`)
- `status-bar` (`bottom`, `top`, `none`), `show-os-logo` (`prompt`, `bar`, `both`, `none`)
- `background-opacity` (`0.0`–`1.0` or `0%`–`100%`)
- `minimum-contrast` (`1`–`21`; defaults to `5.0` on highlighted/colored-background cells; setting a value explicitly applies it to all text, and `1` disables contrast adjustment)
- `widget-position` (`inline`, `right`, `bar`, `none`), `widgets` (`cpu`, `ram`, `temp`, `gpu`, `no-spark`), `shell-integration` (`true`/`false`)
- `scrollback-limit`, `scroll-lines`, `scroll-on-output`, `scroll-on-keystroke`, `visual-bell`, `shell`
- Color overrides: `background`, `foreground`, `accent`, `cursor-color`, `cursor-text`, `selection-background`, `selection-foreground`, and `palette = <0-15>=#RRGGBB`

## Testing

```sh
make test
make build && ./build/shade --smoke-test
```

## License

Copyright 2026 buntatoes. Licensed under the [BSD 3-Clause License](LICENSE) (`BSD-3-Clause`).
