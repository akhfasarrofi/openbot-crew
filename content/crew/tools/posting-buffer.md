# Posting adapter: Buffer

- Docs: https://developers.buffer.com (source of truth for queries and field names).
- API: GraphQL, `POST https://api.buffer.com`. Buffer also lists an MCP server (setup page unverified).
- Auth: `Authorization: Bearer $POSTING_API_KEY` (personal API key from https://publish.buffer.com/settings/api). Use a personal key, not OAuth: metrics are readable only with a personal key.
- Rate limit per account: Free 150 / 15 min and 600 / 24 h; higher on paid plans. 429 carries `Retry-After`.

## accounts
Get the organization id (organizations query, see docs), then:
```graphql
query { channels(input: { organizationId: "<org>" }) { id name service } }
```
`id` → `account_id`, `service` → platform.

## media_handoff
Buffer has no upload endpoint and fetches the file **at publish time**. Share the Drive file as "anyone with the link" and use `https://drive.google.com/uc?export=download&id=<drive_file_id>` as the media reference. The link must stay public and stable until `post_status` says `published`. Drive serves a confirm page for large files instead of the video; if Buffer reports a fetch error, host the file at a direct public URL (unverified workaround: keep videos small).

## create_post
```graphql
mutation { createPost(input: {
  channelId: "<account_id>", text: "<caption>",
  schedulingType: automatic, mode: customScheduled, dueAt: "<ISO 8601 UTC>",
  assets: [{ video: { url: "<media reference>" } }]
}) { ... on PostActionSuccess { post { id dueAt } } ... on MutationError { message } } }
```
Per-platform options go in `metadata` (`instagram`, `tiktok`, `linkedin`, `twitter`, …). Instagram Reel and TikTok field names: unverified, read `PostInputMetaData` in the docs before first use. TikTok draft to app: unverified.

## post_status
`post(input: { id: "<post id>" })`, or `posts(first: 20, input: { organizationId, filter: { channelIds: [...] } })`. Status values: scheduled, sent → published, error → failed.

## retry
Recreate with `create_post`.

## account_posts
`posts(...)` with `filter: { status: [sent], channelIds: [...] }`, cursor pagination.

## post_metrics
`Post.metrics` → items `{type, value}`: `views`, `reach`, `impressions`, `comments`, `shares`, `reposts`, `reactions`, `saves` (Instagram, Pinterest), `follows` (Instagram), `totalTimeWatched` (LinkedIn). Map by type; others stay empty. Metrics refresh about daily (new posts need ~24 h). X and TikTok coverage: unverified.

## external_posts
Not available.

## sync
Not available.

## Rules
- Idempotency: none. Before `create_post`, list scheduled posts for the channel and skip when one with the same caption start and day exists.
- Media sharing: public until `published`, then private.
- Cost notes: API keys per plan (Free 1, Essentials 3, Team 5); posting limits follow your Buffer plan.
- LinkedIn personal profile support: unverified.
