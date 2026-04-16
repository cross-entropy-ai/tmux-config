#!/bin/bash
# Toggle a sidebar pane on the left side of the current window

SIDEBAR_WIDTH=${1:-30}

# Get sidebar pane ID stored in window option
SIDEBAR_PANE=$(tmux show-window-option -v @sidebar_pane 2>/dev/null)

# Toggle off if sidebar exists and is alive
if [ -n "$SIDEBAR_PANE" ]; then
    if tmux list-panes -F '#{pane_id}' | grep -qF "$SIDEBAR_PANE"; then
        tmux kill-pane -t "$SIDEBAR_PANE"
        tmux set-window-option -u @sidebar_pane
        exit 0
    fi
    # Stale reference, clean up
    tmux set-window-option -u @sidebar_pane
fi

# Only split if there's room (need at least sidebar + 40 cols for main)
WINDOW_WIDTH=$(tmux display-message -p '#{window_width}')
MIN_WIDTH=$((SIDEBAR_WIDTH + 40))
if [ "$WINDOW_WIDTH" -lt "$MIN_WIDTH" ]; then
    tmux display-message "Window too narrow for sidebar (need ${MIN_WIDTH} cols)"
    exit 1
fi

# Get current pane's working directory
DIR=$(tmux display-message -p '#{pane_current_path}')

# Create sidebar on the left (-b = before, -h = horizontal split, -d = don't focus)
NEW_PANE=$(tmux split-window -hbdPF '#{pane_id}' -l "$SIDEBAR_WIDTH" -c "$DIR")

# Store sidebar pane ID in window option
tmux set-window-option @sidebar_pane "$NEW_PANE"

# Show session/window tree with auto-refresh
tmux send-keys -t "$NEW_PANE" "watch -t -n 2 'tmux ls -F \"#{?session_attached,▸,·} #S (#{session_windows}w)\" 2>/dev/null; echo; tmux lsw -a -F \"  #{?window_active,▸,·} #S:#I #{window_name}#{?window_zoomed_flag, [Z],}#{?window_bell_flag, !,}\" 2>/dev/null'" Enter
