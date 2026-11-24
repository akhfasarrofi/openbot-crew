# PROFILE.md: settings

```yaml
data_root: <absolute path to the data repo on the VPS>
timezone: Asia/Jakarta
content_language: id          # language of scripts and captions
notify_language: id           # language of Telegram messages

platforms:                    # remove a line to stop posting there
  tiktok:    { tebar_account_id: <id>, per_week: 5, post_time: "19:00", draft: false }   # draft: true sends to the TikTok app instead of posting
  instagram: { tebar_account_id: <id>, per_week: 5, post_time: "19:00" }   # Business/Creator account required
  linkedin:  { tebar_account_id: <id>, per_week: 3, post_time: "08:00" }
  x:         { tebar_account_id: <id>, per_week: 5, post_time: "12:00" }   # paid per post from Tebar balance

pieces_per_day: 1             # how many new briefs WF1 starts per run
bank_min_ideas: 10            # Planner refills content-bank.md below this

elevenlabs:
  voice_id: <voice id>
  model_id: eleven_multilingual_v2
  monthly_char_budget: <e.g. 100000>

analytics_spreadsheet_id: <Google Sheet id with a tab named Snapshots; see CREW.md "Analytics sheet">
drive_root_folder_id: <Google Drive folder id; media lives under produksi/<id>/ here>

research_sources:             # Planner starts here
  - <site or feed URL>
```
