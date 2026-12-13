#!/usr/bin/env bash

SERVICES="a\nb\nc"

SELECTED_SERVICE=$(echo -e "$SERVICES" | fzf --prompt="Select Credential: ")

if [ -n "$SELECTED_SERVICE" ]; then
    PASSWORD=$(pass show "$SELECTED_SERVICE")

    if [ -n "$PASSWORD" ]; then
        tmux send-keys "$PASSWORD"
    else
        tmux display-message "Password not found in pass for: $SELECTED_SERVICE"
    fi
fi
