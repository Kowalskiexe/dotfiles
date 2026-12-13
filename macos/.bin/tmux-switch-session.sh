#!/usr/bin/env bash
set -u
SELECTED="$(tmux list-sessions -F '#S' | fzf)"
[[ -n "$SELECTED" ]]  && tmux switch-client -t "${SELECTED}:"
