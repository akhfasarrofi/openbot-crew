# PROFILE.md: pengaturan

```yaml
instance: <slug>
data_root: <DATA>
timezone: Asia/Jakarta
content_language: id
notify_language: id

posting_tool: tebar
posting_api_base: -

platforms:
  tiktok:    { account_id: <account_id>, per_week: 3, post_time: "19:30", draft: false }
  instagram: { account_id: <account_id>, per_week: 3, post_time: "19:30" }
  linkedin:  { account_id: <account_id>, per_week: 3, post_time: "19:30" }

video_seconds: { min: 80, max: 100 }   # aturan owner: 1:20 sampai 1:40
pieces_per_day: 1

mascot:   # dipakai hanya jika modul_maskot: aktif (NICHE.md)
  name: <maskot>
  files: branding/maskot-final/<maskot>.png   # ikon kecil: <maskot>-256.png
  placement: kiri atas sepanjang video; besar di penutup

account_names:   # nama akun: tidak dibacakan di VO, tidak ada CTA; LinkedIn memakai maskot <maskot> saja di slide
  tiktok: "@<akun>"
  instagram: "@<akun>"
  linkedin: "<nama akun>"

preview_delivery: lampirkan preview.html ke kanal owner (chat ini), lalu minta penilaian (gate G1.5)
caption_options: 3   # G2: tampilkan 3 pilihan caption + hashtag, owner memilih
bank_min_ideas: 10

voice_tool: elevenlabs   # voice_tool dan voice dipakai hanya jika modul_suara: aktif (NICHE.md)
voice:
  voice_id: <voice_id>   # <suara> - Indonesia (pilihan owner)
  speed: 0.95                      # tempo yang dipakai; cek durasi tetap 80-100 detik
  model_id: eleven_multilingual_v2
  monthly_char_budget: 30000       # perkiraan awal; sesuaikan dengan paket ElevenLabs

analytics_spreadsheet_id: <sheet_id>
drive_root_folder_id: <folder_id>

schedules:
  wf1_produksi:  { cron: "30 10 * * 1,3,5", aktif: true }   # Senin, Rabu, Jumat 10:30 (3x seminggu, sesuai per_week: 3)
  wf2_publikasi: { cron: "0 13 * * *",  aktif: true }   # harian 13:00; sekitar 6,5 jam sebelum post_time 19:30
  wf3_analisis:  { cron: "30 8 * * 1",   aktif: true }   # Senin 08:30
  wf4_snapshot:  { cron: "0 9 * * 1",   aktif: false }  # nonaktif: digabung ke wf3 (snapshot lalu pipeline, Senin 08:30)

research_sources:
  - https://developer.mozilla.org/en-US/blog/
  - https://github.blog/
  - https://news.ycombinator.com/
  - https://nvd.nist.gov/
  - https://www.cisa.gov/known-exploited-vulnerabilities-catalog
  - blog resmi bahasa dan framework yang dibahas
```
