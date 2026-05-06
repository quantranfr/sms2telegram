#!/data/data/com.termux/files/usr/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

while true; do
	$SCRIPT_DIR/get_last_sms.sh | $SCRIPT_DIR/send_telegram.sh
	sleep 20;
done
