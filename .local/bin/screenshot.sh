#!/bin/sh

# Use: screenshot.sh [region]
if [ "$1" = "region" ]; then
	geometry=$(slurp) || exit 0
	set -- -g "$geometry"
else
	set --
fi

dir="$(xdg-user-dir PICTURES)/screenshots"
mkdir -p "$dir"

file="$dir/screenshot-$(date +'%Y-%m-%d_%H-%M-%S').png"
grim "$@" "$file" && wl-copy --type image/png < "$file"
