#!/bin/sh

out=$(quickshell ipc call launcher toggle 2>&1)
[ $? -eq 0 ] && [ -z "$out" ] && exit 0

dir="$HOME/.config/rofi"

exec rofi \
	-show drun \
	-theme "${dir}/rofi.rasi"
