#!/usr/bin/env bash

SESSION_NAME="$(tmux display-message -p '#S')"
invalid=(neovim irssi slite)

for i in "${invalid[@]}"; do
  if [[ "$i" = "$SESSION_NAME" ]]; then
    timew stop
    exit 0
  fi
done

timew stop
timew start "$SESSION_NAME"
