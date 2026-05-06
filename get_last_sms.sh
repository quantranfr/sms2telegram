#!/data/data/com.termux/files/usr/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CACHE_FILE="$SCRIPT_DIR/.forwarded"
touch "$CACHE_FILE"

msg=$(termux-sms-list -l 1 | jq '.[0]')

received=$(echo "$msg" | jq -r '.received')
number=$(echo "$msg" | jq -r '.number')
body=$(echo "$msg" | jq -r '.body')

if ! grep -q "$received" "$CACHE_FILE"; then
	echo -e "Received: $received\nNumber: $number\nBody: $body"
	echo "$received" >> "$CACHE_FILE"
fi
