#!/bin/bash
# X Agent Post Run
# Posts approved drafts at scheduled times

set -e

AGENT_DIR="$HOME/x-agent"
LOG_FILE="$AGENT_DIR/logs/cron.log"

echo "$(date): Starting post run" >> "$LOG_FILE"

# Check kill switch
if [ -f "$AGENT_DIR/PAUSED" ]; then
    echo "$(date): PAUSED file exists, skipping" >> "$LOG_FILE"
    exit 0
fi

# Check if WozCode browser is running, start if not
if ! pgrep -f "browser.ts" > /dev/null; then
    echo "$(date): Starting WozCode browser" >> "$LOG_FILE"
    cd /Users/shanelykins/wozcode-main
    npx tsx src/browser/browser.ts &
    sleep 5
fi

# Get today's queue file and post using clipboard method
QUEUE_FILE="$AGENT_DIR/queue/$(date +%Y-%m-%d).md"
if [ -f "$QUEUE_FILE" ]; then
    # Extract first unposted draft (between ``` markers)
    POST_TEXT=$(grep -A1 '```' "$QUEUE_FILE" | grep -v '```' | head -1)
    if [ -n "$POST_TEXT" ]; then
        "$AGENT_DIR/scripts/x-post-now.sh" "$POST_TEXT" >> "$LOG_FILE" 2>&1
    fi
fi

echo "$(date): Post run complete" >> "$LOG_FILE"
