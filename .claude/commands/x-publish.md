# X Publish

Post approved drafts from queue to X.

## Pre-flight
1. Check `PAUSED` file - if exists, exit
2. Check `config.json` - if `auto_post: false`, only post drafts marked `[x]`
3. Check current time vs scheduled times

## Process

For each approved draft at/past its scheduled time:

1. **Open X composer**:
```bash
open https://x.com/compose/post
```

2. **Wait for composer to load**:
```bash
accessibility-tree | grep -i "what's happening"
```

3. **Fill text**:
```bash
fill '[data-testid="tweetTextarea_0"]' 'POST TEXT HERE'
```

4. **Click post**:
```bash
click '[data-testid="tweetButtonInline"]'
```

5. **Confirm posted** (wait 3 seconds, check for status URL)

6. **Screenshot receipt**:
Save to `receipts/YYYY-MM-DD-HHMM.png`

7. **Update state**:
Add to `state/posted.json`

8. **Mark done in queue**:
Change `- [x]` to `- [x] POSTED`

## Stop Conditions
- Login prompt
- CAPTCHA
- Rate limit
- Any error
- Unexpected UI

On stop: Create `PAUSED` file, log error, alert Shane.

## Browser
```bash
cd /Users/shanelykins/wozcode-main && npx tsx src/browser/browser.ts
```
