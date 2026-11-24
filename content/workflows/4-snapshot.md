# WF4 Snapshot (every 6 hours)

Per-video analytics at 24 h and 7 d after posting, written to the owner's Google Sheet and summarised on Telegram. Covers every TikTok and Instagram post on the connected accounts, including posts made outside the crew.

| # | node | config |
|---|---|---|
| 1 | Trigger: schedule | every 6 hours (00:00, 06:00, 12:00, 18:00 in `timezone`) |
| 2 | Agent: Analyst | message: `Run SNAPSHOT.` |

Notes:
- Every 6 hours matches Tebar's refresh rate for posts up to 14 days old. A snapshot can land up to 6 hours after its checkpoint.
- TikTok and Meta can report with up to 48 h delay, so the `24h` row may undercount; the `7d` row is the reliable one.
- No gate: the Analyst writes only to the sheet, `analytics-ledger.md`, and Telegram.
