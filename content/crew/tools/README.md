# Tool adapters: the contract

Agents name **operations**, never a vendor. `PROFILE.md` picks the vendor (`posting_tool`, `voice_tool`); the agent then reads `crew/tools/<kind>-<vendor>.md` for endpoints and quirks. Only adapter files mention vendors.

Every adapter section uses the operation names below as headings, so an agent can jump to `## create_post` in any adapter.

## Posting operations

| operation | input | output | required |
|---|---|---|---|
| `accounts` | — | account id per platform (goes into `PROFILE.md` `platforms.<p>.account_id`) | yes |
| `media_handoff` | Drive file id of `final.mp4` | the tool's media reference, saved in `posting.json` | yes |
| `create_post` | account id, caption, media reference, scheduled time (ISO 8601 with offset), draft flag | post id per platform, saved in `posting.json` | yes |
| `post_status` | post ids from `posting.json` | per post: `scheduled`, `published` (+ URL), or `failed` (+ error) | yes |
| `retry` | failed post id | new or same post id | yes |
| `account_posts` | account id, date range | posts with id, URL, published_at, caption | yes |
| `post_metrics` | post id | metrics mapped to the Analytics sheet columns in `CREW.md` | yes |
| `external_posts` | account id, date range | posts made outside the crew (outside this tool) | optional |
| `sync` | — | asks the tool to refresh metrics now | optional |

Rules every adapter states:
- **Idempotency:** how to avoid a duplicate post when `create_post` is retried (a key header, or "list first, create only if missing").
- **Media sharing:** how long the Drive link must stay public (until `media_handoff` returns, or until `published`).
- **Metric coverage:** which platforms return which metrics; anything missing stays empty in the sheet.
- **Cost notes:** anything that costs money per post or per plan.

## Capability summary

| | Tebar | Postiz | Buffer |
|---|---|---|---|
| media_handoff | upload, or fetch from URL | upload, or upload-from-url + status poll | public URL only, fetched at publish time |
| idempotency | `Idempotency-Key` header | list first | list first |
| retry | retry endpoint | recreate | recreate |
| post_metrics | TikTok incl. completion + traffic source; Instagram incl. skip rate; YouTube; Threads; Facebook | per post label series; LinkedIn personal not covered | daily refresh, personal key only |
| external_posts | yes (45 days) | no | no |
| LinkedIn / X metrics | no / no | no (personal) / per docs | partial / unverified |
| TikTok draft to app | yes | `content_posting_method: UPLOAD` | unverified |
| cost notes | paid plan for API; X per post | self-host free, or cloud plan | plan limits on API keys |

Details and unverified points live in each adapter.

## Voice operation

| operation | input | output |
|---|---|---|
| `synthesize` | VO text, voice settings from `PROFILE.md` `voice:` | an audio file in a temp directory + `timestamps.json` |

`timestamps.json` shape, always:
```json
{"characters": ["H","a"], "character_start_times_seconds": [0.0, 0.1], "character_end_times_seconds": [0.1, 0.2]}
```
A TTS without timings needs a forced-alignment step in its adapter that produces this shape; Voice's Shot list timing depends on it.

## Keys

`POSTING_API_KEY` and `VOICE_API_KEY`, set in OpenBot's key form. Adapters reference only these names.

## Adding an adapter

Copy the closest adapter to `<kind>-<vendor>.md`, fill every required operation with the vendor's endpoint or MCP tool, state the four rules, add a column to the capability summary, and mark anything not confirmed in the vendor docs as `unverified`.
