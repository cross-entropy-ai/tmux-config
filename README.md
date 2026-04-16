# tmux-config

A batteries-included tmux configuration with vi keybindings, right-click context menus, and macOS light/dark theme auto-detection.

## Install

```bash
git clone https://github.com/cross-entropy-ai/tmux-config.git ~/.config/tmux
```

## Features

- **Prefix: `Ctrl+a`**
- Vi-style navigation and copy mode
- Mouse support (scroll, select, resize)
- Right-click context menus for panes, windows, and sessions
- Auto light/dark theme (Tokyo Night, detects macOS appearance)
- Extended keys support (Shift+Enter in Claude Code, etc.)

## Requirements

- tmux 3.2+
- macOS (for auto light/dark detection; defaults to light on other platforms)
