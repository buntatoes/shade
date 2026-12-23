# shade

[![License: BSD-3-Clause](https://img.shields.io/badge/License-BSD--3--Clause-green.svg)](LICENSE)
**Linux and FreeBSD only for now**

A fast terminal emulator written in [H](https://github.com/hlangdev/h-lang), with Ghostty-style config, Nerd Font icons, and a built-in status bar for your OS logo, directory, git branch, and active command.

Runs natively on **Wayland** and **X11** on any GPU (NVIDIA, AMD, Intel, or software).

> [!NOTE]
> **Developer's Note:** AI was used throughout development of this project.

## Install

With [Homebrew](https://brew.sh) (Linux):

```sh
brew trust hlangdev/hlang
brew install hlangdev/hlang/shade
```

Launch **Shade** from your Applications menu, or run `shade` in a terminal (`nohup shade >/dev/null 2>&1 &` if you plan to close that terminal).

With `hlpkg` (binary + Linux desktop entry):

```sh
hlpkg install buntatoes/shade
```

Or build from source:

```sh
make build
./build/shade
```

## Features

- Native Wayland and X11 support on any GPU (`--backend=wayland` or `--backend=x11`)
- Built-in inline Powerline prompt right at your cursor (`Logo > Directory > Git > CPU% > RAM > CPU°C > GPU°C`) for `bash` and `zsh` with zero external prompt tools required
- Optional right-aligned sparkline HUD or status-bar hardware widgets (`Ctrl+Shift+H` to cycle)
- Built-in status bar with OS icon (Arch, Omarchy, FreeBSD, Linux, etc.), live folder path, git branch, and active process
- Auto-detected Nerd Font rendering (`JetBrainsMono NF`, `Maple Mono NF`, etc.) with bold, italic, and symbol fallbacks
- Ghostty-style config at `~/.config/shade/config` with live reload (`Ctrl+Shift+,`) and Omarchy theme auto-sync
- Tabs, horizontal/vertical splits, 24-bit truecolor, scrollback, mouse selection, and clipboard

## Shortcuts

- `Ctrl+Shift+T` / `Ctrl+Shift+W` — New tab / close pane
- `Ctrl+Shift+D` / `Ctrl+Shift+E` — Split right / split down
- `Ctrl+Shift+Z` — Zoom active split
- `Ctrl+Shift+C` / `Ctrl+Shift+V` — Copy / paste
- `Ctrl+=` / `Ctrl+-` / `Ctrl+0` — Font size zoom
- `Ctrl+Shift+H` — Cycle extra hardware HUD (`inline` / `right` / `bar` / `none`)
- `Ctrl+Shift+,` — Reload config
- `F11` — Fullscreen

## Config

`~/.config/shade/config`:

```ini
theme = auto
font-family = JetBrainsMono Nerd Font
font-size = 15
cursor-style = block
status-bar = bottom
```

## License

Copyright 2026 buntatoes. Licensed under the [BSD 3-Clause License](LICENSE) (`BSD-3-Clause`).
