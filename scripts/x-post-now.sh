#!/bin/bash
# Post to X using clipboard (reliable)

POST_TEXT="$1"

if [ -z "$POST_TEXT" ]; then
    echo "Usage: x-post-now.sh 'Your post text'"
    exit 1
fi

# Copy text to clipboard
echo -n "$POST_TEXT" | pbcopy

# Open compose, paste, post
osascript <<EOF
tell application "Google Chrome"
    activate
    open location "https://x.com/compose/post"
    delay 3
end tell

tell application "System Events"
    tell process "Google Chrome"
        -- Paste from clipboard
        keystroke "v" using command down
        delay 1
        -- Post with Cmd+Enter
        keystroke return using command down
    end tell
end tell
EOF

echo "Posted: $POST_TEXT"
