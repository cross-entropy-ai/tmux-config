# tmux-config

A batteries-included tmux configuration with vi keybindings, right-click context menus, macOS light/dark theme auto-detection, and more.

## Features

- **Prefix: `Ctrl+a`** (instead of `Ctrl+b`)
- **Vi-style** keybindings for navigation and copy mode
- **Mouse support** — scroll, select panes, resize
- **Right-click context menus** — separate menus for panes, windows, and sessions
- **Auto light/dark theme** — detects macOS appearance, uses Tokyo Night colors
- **Sidebar** — toggleable session/window tree (`prefix + b`)
- **Extended keys** — supports `Shift+Enter` in tools like Claude Code
- **Cheatsheet** — shown on new session creation

## Install

```bash
git clone https://github.com/cross-entropy-ai/tmux-config.git ~/tmux-config
cd ~/tmux-config
chmod +x install.sh scripts/*.sh
./install.sh
```

## Key Bindings

| Key | Action |
|-----|--------|
| `prefix + \|` | Split horizontally |
| `prefix + -` | Split vertically |
| `prefix + h/j/k/l` | Navigate panes (vim-style) |
| `prefix + H/J/K/L` | Resize panes |
| `Shift + ←/→` | Previous/next window |
| `Alt + ←/→/↑/↓` | Navigate panes (no prefix) |
| `prefix + Space` | Last window |
| `prefix + b` | Toggle sidebar |
| `prefix + S` | Sync panes (broadcast) |
| `prefix + T` | Refresh theme |
| `prefix + r` | Reload config |
| Right-click pane | Pane context menu |
| Right-click status bar | Window context menu |
| Right-click session name | Session context menu |

## Requirements

- tmux 3.2+ (for `display-menu` and `menu-border-lines`)
- macOS (for auto light/dark detection; theme defaults to light on other platforms)
- Optional: `reattach-to-user-namespace` (for macOS clipboard integration)
