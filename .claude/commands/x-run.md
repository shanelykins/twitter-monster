# X Pipeline Run

Full pipeline: Scout → Analyst → Writer → Reviewer

## Steps

1. **Check kill switch**: If `PAUSED` file exists in repo root, stop immediately

2. **Scout** (can run 3 in parallel with subagents):
   - Open X in browser (WozCode harness)
   - Check: home feed, inspiration accounts, search terms
   - Find posts from last 24-48h with strong engagement for account size
   - Save to `inspo/YYYY-MM-DD.json`
   - Max 15 posts per scout

3. **Analyze**:
   - Read all scout outputs for today
   - Dedupe, group by theme
   - Pick 5-8 best angles with Shane twist
   - Save to `inspo/YYYY-MM-DD-analysis.json`

4. **Write**:
   - Read analysis + `voice.md` + `never-post.md`
   - Write 4 drafts (2x daily target)
   - Save to `queue/YYYY-MM-DD-drafts.json`

5. **Review**:
   - Score drafts 1-10
   - Reject copycats, off-voice, never-post violations
   - Pick top 2, assign randomized times in posting windows
   - Save to `queue/YYYY-MM-DD.md`

6. **Log**: Append to `logs/runs.md`

7. **Report**: Write full report to `runs/YYYY-MM-DD-HHMM.md`

## Posting Windows (PST, randomize within)
- 6:00-7:00 AM
- 8:00-9:00 AM
- 12:00-1:00 PM
- 2:00-4:00 PM

## Caps
- 2 posts/day max
- 2 browse sessions/day max
- 8 subagents max per run

## Voice (compressed)
Punchy. Personal > abstract. Slight sass. No fluff words. No emoji. Under 200 chars ideal.

## Never Post
Client names, politics, negative mentions, crypto predictions, medical/legal advice.

## Browser
```bash
cd /Users/shanelykins/wozcode-main && npx tsx src/browser/browser.ts
```
