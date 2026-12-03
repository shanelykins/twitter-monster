# X Scout

Browse X to find high-performing posts for inspiration.

## Sources (pick one per scout run)
1. Home feed (For You tab)
2. Inspiration accounts from `config.json`
3. Search terms from `config.json`
4. Bookmarks

## Qualifying Criteria
- Posted last 24-48 hours
- Strong engagement relative to account size
- In niche: AI, UGC, creators, founders, growth, startups
- Good formats: hooks, lists, hot takes, contrarian, stories

## Output
Save to `inspo/YYYY-MM-DD.json`:
```json
{
  "scout_id": "feed|accounts|search|bookmarks",
  "posts": [
    {
      "author": "@handle",
      "text": "full text",
      "url": "https://x.com/...",
      "likes": 123,
      "views": 5000,
      "format": "one-liner|list|thread|hot-take|story",
      "why_good": "brief note"
    }
  ]
}
```

## Rules
- Read only - no likes, follows, clicks
- Max 15 posts
- Human-like pace
- Stop on login/captcha/rate-limit

## Browser
```bash
cd /Users/shanelykins/wozcode-main && npx tsx src/browser/browser.ts
open https://x.com/home
accessibility-tree
```
