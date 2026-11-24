# Posting adapter: Tebar

- Docs: https://docs.tebar.app/api (source of truth for request bodies).
- REST base: `https://api.tebar.app/v1`. MCP: `https://api.tebar.app/mcp` (use it when MCP works in OpenBot; same operations).
- Auth: `Authorization: Bearer $POSTING_API_KEY` (key format `tb_live_…`, read or read-write). API and MCP need a paid plan (Starter and up); Free returns 403 `plan_required`.
- Rate limit: 60 requests/min + 5 per connected account (max 600), shared by REST and MCP. 429 carries `Retry-After`.

## accounts
`GET /v1/accounts` → id per connected account.
Account rules: Instagram needs a Business or Creator account; LinkedIn is personal profile only; Facebook Pages only.

## media_handoff
1. Share the Drive file as "anyone with the link", then `POST /v1/media/from-url` with `{"url": "https://drive.google.com/uc?export=download&id=<drive_file_id>"}`.
2. Tebar rejects the URL (Drive shows a confirm page for large files) → download to a temp dir (CREW.md "Media storage"), then `POST /v1/media/upload` (raw body, under 100 MB) or the chunked upload: `POST /v1/media/uploads`, `PUT /v1/media/{id}/parts/{n}`, `POST /v1/media/{id}/complete`.
3. Make the Drive file private again.
Plan file caps: Starter 500 MB, Basic/Pro 1 GB. Platform caps also apply (Instagram 300 MB, LinkedIn 500 MB). TikTok video max 10 minutes; LinkedIn MP4 max 30 minutes.

## create_post
`POST /v1/posts` with account id, caption, media id, `scheduled_at` (e.g. `2026-11-25T19:00:00+07:00`). TikTok draft (`draft: true` in PROFILE.md) → use Tebar's send-to-TikTok-app draft option.

## post_status
`GET /v1/posts` (filters per docs), match the post ids from `posting.json`.

## retry
`POST /v1/posts/{id}/retry`.

## account_posts
`GET /v1/accounts/{id}/posts?limit=&cursor=` (posts with their latest numbers).

## post_metrics
`GET /v1/posts/{id}/insights`. Field map to the Analytics sheet: `views`, `reach`, `likes`, `comments`, `shares`, `saves`, `follows`, `average_view_duration` → avg_view_s, `completion_rate` → completion_pct (TikTok only), `skip_rate` → skip_rate_pct (Instagram Reels only), `traffic_sources` → largest share (TikTok only). `null` = not reported.
Coverage: TikTok, Instagram, YouTube, Threads, Facebook. LinkedIn and X: none.
Freshness: posts under 2 days refresh hourly, up to 14 days every 6 hours, then daily; TikTok/Meta can lag up to 48 h.

## external_posts
`GET /v1/platform-posts?from=&to=` (max 45 days), posts made outside Tebar.

## sync
`POST /v1/insights/sync` (max once per 5 minutes; 202 `running` → poll the same path with GET until `done`).

## Rules
- Idempotency: header `Idempotency-Key: <id>-<platform>` on `create_post`.
- Media sharing: public only until `media_handoff` returns.
- Cost notes: X posts are paid from the Tebar balance, Rp400 per post, Rp4.000 when the post contains a link (failed posts refunded).
