#!/usr/bin/env bash

SESSION_NAME="$(tmux display-message -p '#S')"

timew stop
timew start "$SESSION_NAME"
