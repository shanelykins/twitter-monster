# X Post

Post approved drafts from queue using WozCode browser.

## Pre-flight Checks
1. If `PAUSED` file exists → exit
2. If no approved drafts (marked `[x]`) → exit
3. If draft already marked `POSTED` → skip

## Browser Setup

Start WozCode browser if not running:
```bash
cd /Users/shanelykins/wozcode-main && npx tsx src/browser/browser.ts &
sleep 3
```

## Posting Flow

For each approved draft:

1. Navigate to X compose:
```
open https://x.com/compose/post
```

2. Wait for composer, then find textarea:
```
accessibility-tree
```

3. Type the post text:
```
type '[data-testid="tweetTextarea_0"]' 'POST TEXT HERE'
```

4. Click post button:
```
click '[data-testid="tweetButtonInline"]'
```

5. Wait 3 seconds for post to go live

6. Take screenshot for receipt:
```
screenshot receipts/YYYY-MM-DD-HHMM.png
```

7. Update queue file: change `- [x]` to `- [x] POSTED`

## Stop Conditions
- Login prompt appears
- CAPTCHA
- Rate limit warning
- Any unexpected UI

On any stop condition: create `PAUSED` file, do not continue.

## Important
- X must already be logged in (you log in manually once)
- Never type passwords
- Never click anything except compose and post button
