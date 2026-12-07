#!/bin/sh

pgrep fuzzel >/dev/null 2>&1 && killall fuzzel || mullvad-exclude fuzzel --placeholder "Launch with split tunnel..."
