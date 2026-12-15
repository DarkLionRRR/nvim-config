#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMMAND="nvim"
TEMPLATE=(-F "#{session_name}:#{window_id}:#{pane_current_command}:#{pane_id}")
CMD="NVIM_APPNAME=nvim-dev nvim init.lua"

# search by command + path
result="$(tmux list-panes -a \
    -f "#{&&:#{==:$SCRIPT_DIR,#{pane_current_path}},#{==:$COMMAND,#{pane_current_command}}}" \
    "${TEMPLATE[@]}")"

# search by path
if [[ -z "$result" ]]; then
    mapfile -t result < <(tmux list-panes -a \
        -f "#{==:$SCRIPT_DIR,#{pane_current_path}}" \
        "${TEMPLATE[@]}")

    result="${result[0]:-}"
fi
result="${result#"${result%%[! \"]*}"}"
result="${result%"${result##*[! \" ]}"}"

IFS=':' read -r session_name window_id pane_current_command pane_id <<< "$result" || true
if [ -z "$pane_id" ]; then
    session_name="$(tmux list-clients -f '#{m:*focused*,#{client_flags}}' -F '#{session_name}')"
    if ! tmux has-session -t "=$session_name" 2>/dev/null; then
        ps="$(tmux new-session -d -s "$session_name" -c "$SCRIPT_DIR" -P -F '#{pane_id}')"
    else
        ps="$(tmux new-window -t "=$session_name" -c "$SCRIPT_DIR" -P -F '#{pane_id}')"
    fi
    tmux send-keys -t "$ps" "$CMD" Enter
else
    if [[ ! "$pane_current_command" == "$COMMAND" ]]; then
        tmux send-keys -t "$pane_id" "$CMD" Enter
    fi
    tmux select-pane -t "$pane_id"
    tmux select-window -t "$window_id"
    tmux switch-client -t "=$session_name"
fi
