# PROFILE.md: pengaturan

```yaml
instance: <slug, huruf kecil, mis. kuliner>   # nama instance; unik per akun di OpenBot ini
data_root: <path absolut repo data di VPS>
timezone: <mis. Asia/Jakarta>
content_language: <mis. id>   # bahasa naskah dan caption
notify_language: <mis. id>    # bahasa pesan Telegram

posting_tool: <tebar | postiz | buffer>   # adapter di crew/tools/posting-<tool>.md
posting_api_base: <hanya untuk tool self-host, mis. https://postiz.example.com/api/public/v1>

platforms:                    # hapus satu baris untuk berhenti posting di sana; account_id dari operasi accounts di adapter
  tiktok:    { account_id: <id>, per_week: 5, post_time: "19:00", draft: false }   # draft: true mengirim ke aplikasi TikTok sebagai draf, bukan langsung posting
  instagram: { account_id: <id>, per_week: 5, post_time: "19:00" }
  linkedin:  { account_id: <id>, per_week: 3, post_time: "10:00" }
  x:         { account_id: <id>, per_week: 5, post_time: "12:00" }

pieces_per_day: 1             # berapa brief baru yang dimulai WF1 per run
bank_min_ideas: 10            # Planner mengisi ulang content-bank.md jika di bawah angka ini

voice_tool: <elevenlabs>      # adapter di crew/tools/voice-<tool>.md
voice:
  voice_id: <voice id>
  model_id: <mis. eleven_multilingual_v2>
  monthly_char_budget: <mis. 100000>   # bagian instance ini dari kuota voice; total semua instance ≤ kuota akun vendor

analytics_spreadsheet_id: <id Google Sheet dengan tab bernama Snapshots; lihat CREW.md "Sheet analitik">
drive_root_folder_id: <id folder Google Drive; media disimpan di produksi/<id>/ di sini>

schedules:                    # jadwal trigger workflow, dalam timezone di atas; ubah sesuai ritmemu
  wf1_produksi:  { cron: "0 6 * * *",   aktif: true }   # harian 06:00
  wf2_publikasi: { cron: "0 15 * * *",  aktif: true }   # harian 15:00; minimal 3 jam sebelum post_time paling awal
  wf3_analisis:  { cron: "0 7 * * 1",   aktif: true }   # Senin 07:00
  wf4_snapshot:  { cron: "0 */6 * * *", aktif: true }   # tiap 6 jam
  # workflow opsional atau buatan sendiri: tambahkan baris di sini (lihat workflows/opsional.md dan workflows/_template.md)

research_sources:             # titik awal riset Planner; sumber primer untuk niche-mu
  - <URL situs atau feed>
```
