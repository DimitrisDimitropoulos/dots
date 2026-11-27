#!/bin/sh
# Toggle the floating scratchpad terminal instead of spawning a new one
# every time. Requires jq.

if swaymsg -t get_tree | jq -e '.. | objects | select(.app_id? == "floating_scratchpad")' >/dev/null 2>&1; then
    exec swaymsg '[app_id="floating_scratchpad"] scratchpad show'
fi

exec foot --app-id=floating_scratchpad
