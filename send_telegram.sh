#!/data/data/com.termux/files/usr/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_FILE="$SCRIPT_DIR/.sms_forwarder.conf"

if [ -f "$CONFIG_FILE" ]; then
	source "$CONFIG_FILE"
else
	echo "Config file not found: $CONFIG_FILE"
	exit 1
fi


# Get message from argument (accept without qutoe) or from pipe
MESSAGE="$*"
[ -z "$MESSAGE" ] && [ ! -t 0 ] && \
	MESSAGE="$(cat)"

if [ -z "$MESSAGE" ]; then
	echo $(date) "No message provided"
	exit 1
fi

curl -s -X POST "https://api.telegram.org/bot$BOT_TOKEN/sendMessage" \
	-d chat_id="$CHAT_ID_UAT" \
	-d text="$MESSAGE" > /dev/null
    
curl -s -X POST "https://api.telegram.org/bot$BOT_TOKEN/sendMessage" \
	-d chat_id="$CHAT_ID_PROD" \
	-d text="$MESSAGE" > /dev/null

