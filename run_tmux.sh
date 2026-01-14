#!/bin/bash
set -xe

tmux has-session -t demo 2>/dev/null && tmux kill-session -t demo

tmux new-session -d -s demo
tmux set-option -g mouse on

tmux split-window -v -t demo
tmux split-window -v -t demo
tmux split-window -v -t demo

tmux select-layout -t demo even-vertical

tmux send-keys -t demo.0 "clear" C-m
tmux send-keys -t demo.1 "clear" C-m
tmux send-keys -t demo.2 "clear" C-m
tmux send-keys -t demo.3 "clear" C-m

tmux select-pane -t 0
tmux attach -t demo
