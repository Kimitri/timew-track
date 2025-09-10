#!/usr/bin/env bash

tmux set-hook -g client-session-changed "run-shell \"$TMUX_PLUGIN_MANAGER_PATH/timew-track/switch.sh\""
tmux set-hook -g client-attached "run-shell \"$TMUX_PLUGIN_MANAGER_PATH/timew-track/switch.sh\""
tmux set-hook -g session-created "run-shell \"$TMUX_PLUGIN_MANAGER_PATH/timew-track/switch.sh\""

tmux set-hook -g client-detached "run-shell \"timew stop\""
tmux set-hook -g session-closed "run-shell \"timew stop\""
