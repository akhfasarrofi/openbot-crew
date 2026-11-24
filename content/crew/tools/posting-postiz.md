# Posting adapter: Postiz

- Docs: https://docs.postiz.com/public-api (source of truth for request bodies).
- REST base: cloud `https://api.postiz.com/public/v1`; self-hosted `https://<your-domain>/api/public/v1` (set `posting_api_base` in PROFILE.md). MCP server also available (docs.postiz.com/mcp).
- Auth: `Authorization: $POSTING_API_KEY` (the raw key, **no** `Bearer` prefix).
- Rate limit: docs conflict between 30 and 90–100 requests per hour (self-host: `API_LIMIT`). Batch work and keep calls few; on 429 wait and retry later.

## accounts
`GET /integrations` → `id`, `name`, `identifier` (platform key: `tiktok`, `instagram` (Facebook Business-linked), `instagram-standalone`, `linkedin`, `linkedin-page`, `x`, `youtube`, …), `disabled`.

## media_handoff
1. Share the Drive file as "anyone with the link", then `POST /upload-from-url` with `{"url": "https://drive.google.com/uc?export=download&id=<drive_file_id>"}` (public HTTPS only).
2. If it fails → download to a temp dir (CREW.md "Media storage") and `POST /upload` (multipart field `file`).
3. Response `status` `processing` → poll `GET /media/{id}/status` until `ready`. Save `id` and `path`.
4. Make the Drive file private again.
Request body of `POST /posts` max 50 MB: reference media by id/path, never inline base64.

## create_post
`POST /posts`:
```json
{
  "type": "schedule",
  "date": "<ISO 8601 UTC>",
  "shortLink": false,
  "tags": [],
  "posts": [{
    "integration": {"id": "<account_id>"},
    "value": [{"content": "<caption>", "image": [{"id": "<media id>", "path": "<media path>"}]}],
    "settings": {"__type": "<platform key>"}
  }]
}
```
Per-platform `settings`:
- TikTok: `content_posting_method: "DIRECT_POST"` (publishes) or `"UPLOAD"` (draft to the TikTok inbox, when `draft: true`); `privacy_level: "PUBLIC_TO_EVERYONE"`; `duet`, `stitch`, `comment`; `title` max 90.
- Instagram: `post_type: "post"` (a single video posts as a Reel) or `"story"`.
- X: `who_can_reply_post: "everyone"`.
- LinkedIn: no required settings for a video post.
Response: `[{postId, integration}]` → save per platform in `posting.json`.

## post_status
`GET /posts?startDate=&endDate=` (UTC ISO, both required), match ids: `state` `QUEUE` → scheduled, `PUBLISHED` → published (`releaseURL`), `ERROR` → failed (`error`).

## retry
Recreate with `create_post` after `DELETE /posts/{id}` of the failed one (deleting removes the whole group).

## account_posts
`GET /posts?startDate=&endDate=`, filter by `integration.id`.

## post_metrics
`GET /analytics/post/{postId}?date=<days>` → `[{label, data:[{total, date}], percentageChange}]`. Map labels to sheet columns by name (views, likes, comments, shares, saves, reach); unmatched labels are dropped. A post with a missing release id has no metrics until Postiz records it.
Coverage: about 10 platforms report analytics (list in Postiz docs, unverified here); LinkedIn personal profiles have none.

## external_posts
Not available.

## sync
Not available.

## Rules
- Idempotency: none in the API. Before `create_post`, run `post_status` for the planned date and skip platforms that already have a post for this `<id>` (match caption start).
- Media sharing: public only until `media_handoff` returns.
- Cost notes: self-hosted is free (your server); cloud has paid plans.
