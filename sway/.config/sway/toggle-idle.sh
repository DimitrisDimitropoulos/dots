#!/usr/bin/env sh
# Toggle the swayidle systemd user unit. The timeouts live in
# swayidle.service so there is a single source of truth.

unit=swayidle.service

notify() {
	notify-send -u "$1" -t 2000 "Idle Management" "$2"
}

if systemctl --user is-active --quiet "$unit"; then
	action=stop
	wanted=disabled
else
	action=start
	wanted=enabled
fi

if err=$(systemctl --user "$action" "$unit" 2>&1); then
	notify low "swayidle $wanted"
else
	notify critical "Failed to $action $unit: ${err:-unknown error}"
	exit 1
fi
