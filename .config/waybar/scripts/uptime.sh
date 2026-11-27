#!/usr/bin/env bash
# ~/.config/waybar/scripts/uptime.sh  (chmod +x)
secs=$(cut -d. -f1 /proc/uptime)
d=$((secs / 86400)); h=$(((secs % 86400) / 3600)); m=$(((secs % 3600) / 60))

if   ((d > 0)); then text="${d}d ${h}h ${m}m"
elif ((h > 0)); then text="${h}h ${m}m"
else                 text="${m}m"
fi

printf '{"text":"%s","tooltip":"Up since %s"}\n' "$text" "$(uptime -s)"
