# PROFILE.md: settings

```yaml
data_root: <absolute path to the data repo on the VPS>
timezone: <e.g. Asia/Jakarta>
content_language: <e.g. id>   # language of scripts and captions
notify_language: <e.g. id>    # language of Telegram messages

posting_tool: <tebar | postiz | buffer>   # adapter in crew/tools/posting-<tool>.md
posting_api_base: <only for self-hosted tools, e.g. https://postiz.example.com/api/public/v1>

platforms:                    # remove a line to stop posting there; account_id comes from the adapter's accounts operation
  tiktok:    { account_id: <id>, per_week: 5, post_time: "19:00", draft: false }   # draft: true sends to the TikTok app instead of posting
  instagram: { account_id: <id>, per_week: 5, post_time: "19:00" }
  linkedin:  { account_id: <id>, per_week: 3, post_time: "10:00" }
  x:         { account_id: <id>, per_week: 5, post_time: "12:00" }

pieces_per_day: 1             # how many new briefs WF1 starts per run
bank_min_ideas: 10            # Planner refills content-bank.md below this

voice_tool: <elevenlabs>      # adapter in crew/tools/voice-<tool>.md
voice:
  voice_id: <voice id>
  model_id: <e.g. eleven_multilingual_v2>
  monthly_char_budget: <e.g. 100000>

analytics_spreadsheet_id: <Google Sheet id with a tab named Snapshots; see CREW.md "Analytics sheet">
drive_root_folder_id: <Google Drive folder id; media lives under produksi/<id>/ here>

research_sources:             # Planner starts here; primary sources for your niche
  - <site or feed URL>
```
