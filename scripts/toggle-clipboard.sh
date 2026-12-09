#!/bin/sh

pgrep fuzzel >/dev/null 2>&1 && killall fuzzel || cliphist list | fuzzel --dmenu --lines 32 --border-color=#31748fff --namespace="clipboard-history" | cliphist decode | wl-copy
