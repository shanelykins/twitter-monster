#!/bin/bash
# X Agent Morning Research Run
# Runs at 7am daily - generates drafts for the day

set -e

AGENT_DIR="$HOME/x-agent"
LOG_FILE="$AGENT_DIR/logs/cron.log"

echo "$(date): Starting morning run" >> "$LOG_FILE"

# Check kill switch
if [ -f "$AGENT_DIR/PAUSED" ]; then
    echo "$(date): PAUSED file exists, skipping" >> "$LOG_FILE"
    exit 0
fi

# Run the pipeline
cd "$AGENT_DIR"
claude --dangerously-skip-permissions "/x-run" >> "$LOG_FILE" 2>&1

echo "$(date): Morning run complete" >> "$LOG_FILE"
