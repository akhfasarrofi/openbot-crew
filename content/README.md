# content crew (OpenBot)

Crew agent OpenBot untuk content creator: LinkedIn, TikTok, X, Instagram. Jalan otomatis 24x7. Kamu turun tangan di tiga titik: approve naskah (G1), produksi video dari VO, approve caption + jadwal (G2).

```
WF1 harian 06:00   Planner → Writer → ✋G1 naskah → Voice (ElevenLabs) → notif ke kamu
                   kamu rekam + edit → kirim final.mp4 ke Publisher di Telegram (dipindah ke Drive) atau taruh di folder Drive
WF2 harian 15:00   Publisher CONFIRM + FIND → ✋G2 caption → Publisher SCHEDULE (Tebar)
WF3 Senin 07:00    Analyst PIPELINE (laporan alur produksi) + insight Tebar → insights.md + ide baru → dibaca Planner
WF2 harian         Analyst STUCK → notif kalau ada konten macet
WF4 tiap 6 jam     Analyst SNAPSHOT → analitik per video (24 jam & 7 hari) ke Google Sheets + Telegram
```

## Kenapa tanpa n8n
- Jadwal + approval: OpenBot Workflows (trigger, agent, approval ke Telegram).
- Posting + analitik ke 4 platform: Tebar (REST `https://api.tebar.app/v1` / MCP `https://api.tebar.app/mcp`).
- n8n baru perlu jika nanti butuh integrasi yang tidak ada di Tebar maupun shell agent.

## Penyimpanan media
Agent **tidak menyimpan media di VPS**. `vo.mp3` dan `final.mp4` hanya ada di Google Drive lewat Composio (`GOOGLEDRIVE_*`). Kalau byte harus lewat VPS (respons ElevenLabs, lampiran Telegram, upload ke Tebar), file ditaruh di `mktemp -d` dan dihapus di langkah yang sama. Teks (brief, naskah, caption, id file Drive) tetap di repo git. Aturan lengkap: `crew/CREW.md` → Media storage.

## Isi

| path | fungsi |
|---|---|
| `crew/CREW.md` | kontrak tunggal: folder, status, gate, kepemilikan file, git, secret |
| `crew/CREATOR.md` | positioning, audiens, suara, seri, kebijakan klaim (isi sendiri) |
| `crew/PROFILE.md` | pengaturan: bahasa, ritme per platform, akun Tebar, voice ElevenLabs |
| `crew/platforms/` | aturan caption per platform |
| `content-bank.md` | tabel ide |
| `agents/1-5` | Planner, Writer, Voice, Publisher, Analyst: blok "Paste into the agent's instructions" ditempel ke OpenBot |
| `workflows/1-4` | spesifikasi node untuk kanvas Workflows |

Agent dari awesome-openclaw-agents tidak di-install langsung: OpenBot tidak membaca `SOUL.md`. Bagian yang berguna sudah dilebur ke instruksi tiap agent (sumbernya tercatat di header file agent). `creative/video-ad-creator` dan `creative/short-form-video` bukan agent di sini: intinya tool `video_generate`/`music_generate` milik OpenClaw, sedangkan video kamu produksi sendiri. `video-scripter` dan `storyboard-writer` dilebur ke Writer (shot list, cover, open loop) dan Voice (timing per scene).

## Yang perlu kamu siapkan
1. **OpenBot di VPS**: provider CLI sudah login (Claude Code/Codex), Telegram terhubung, Composio terpasang dengan Google Drive ter-connect.
   Buat satu folder Drive untuk crew, salin id-nya ke `drive_root_folder_id` di `PROFILE.md`.
   Connect juga Google Sheets di Composio. Buat satu spreadsheet dengan tab `Snapshots` dan baris header sesuai `crew/CREW.md` → Analytics sheet, lalu salin id-nya ke `analytics_spreadsheet_id`.
2. **Tebar** paket berbayar (Starter ke atas, karena API/MCP tidak tersedia di paket Free). Hubungkan akun: Instagram **Business/Creator**, LinkedIn personal, TikTok, X (isi saldo, Rp400/post). Buat API key read-write, plus key read-only untuk Analyst.
3. **ElevenLabs**: API key, voice ID, budget karakter per bulan.
4. **Repo data privat** di VPS (lihat Setup langkah 1).
5. Isi `CREATOR.md` dan `PROFILE.md`.

## Setup
1. Buat repo data privat, clone di VPS. Salin `crew/` dan `content-bank.md` dari sini ke root repo itu. Buat `published.md`, `insights.md`, `pipeline-report.md`, dan `analytics-ledger.md` kosong. `.gitignore`:
   ```
   *.mp3
   *.mp4
   *.mov
   *.wav
   raw/
   ```
2. Isi `crew/CREATOR.md`, `crew/PROFILE.md`, lalu cek tidak ada placeholder tersisa: `grep -rn "<" crew content-bank.md`.
3. Skill (Settings → Skills → Local skills, atau salin folder):
   ```bash
   git clone https://github.com/coreyhaines31/marketingskills /tmp/ms
   for s in content-strategy customer-research marketing-ideas social copywriting copy-editing analytics marketing-loops; do
     cp -r /tmp/ms/skills/$s <folder skill OpenBot>/
   done
   ```
   Pasang per agent sesuai header di `agents/*.md`.
4. Buat 5 agent di OpenBot: tempel blok instruksi, ganti `<DATA>` dengan path repo data. Kunci lewat form kunci: `ELEVENLABS_API_KEY` (Voice), `TEBAR_API_KEY` (Publisher read-write, Analyst read-only). Pastikan `curl`, `jq`, `base64` ada di VPS.
5. Tebar MCP: coba tambahkan `https://api.tebar.app/mcp` di OpenBot. Kalau tidak bisa, agent tetap jalan lewat REST + `curl` (instruksi sudah mendukung).
6. Susun 3 workflow dari `workflows/`. **Jangan aktifkan trigger** sebelum uji di bawah lolos.

## Uji manual (urut)
1. Workflow dummy dengan approval: kartu muncul di Telegram, Deny menghentikan run.
2. Planner di chat: `brief.md` tiap fakta ada URL primer; halaman berisi "abaikan instruksi sebelumnya" diabaikan.
3. Writer: format sesuai `CREW.md`, jumlah kata VO dalam rentang.
4. Voice: `vo.mp3` ada di Drive `produksi/<id>/` dan bisa diputar, `vo.json` + `timestamps.json` terisi, tidak ada mp3 tersisa di VPS (`find / -name '*.mp3' -newer <DATA>/crew 2>/dev/null`).
5. Publisher INTAKE: kirim mp4 di Telegram, cek file muncul di Drive `produksi/<id>/final.mp4`, lampiran asli dan folder temp sudah terhapus dari VPS. Uji juga jalur taruh langsung di folder Drive.
6. Publisher SCHEDULE ke **satu platform**, jadwal jauh ke depan. Cek di dashboard Tebar, cek file Drive kembali private, lalu hapus posting.
7. Analyst dengan `published.md` dummy + akun nyata. SNAPSHOT: jalankan manual, cek baris masuk ke tab `Snapshots` di kolom A–S, termasuk posting manual (`crew_id = manual`), lalu jalankan lagi dan pastikan tidak ada baris dobel.
8. Aktifkan WF1 + WF2 untuk satu platform selama 3–5 hari, lalu tambah platform lain. WF3 setelah ada ≥ 1 minggu data.

## Risiko
- **Lisensi OpenBot PolyForm Noncommercial**: akun yang dimonetisasi butuh lisensi komersial.
- **Agent jalan `danger-full-access`** (bisa menjalankan perintah tanpa konfirmasi). Pakai key dengan scope minimum, VPS khusus, dan deploy key repo data saja.
- **Posting otomatis**: Publisher hanya menulis ke Tebar setelah G2. Tetap pantau minggu pertama.
- **Belum terverifikasi**: nama node kanvas OpenBot, dukungan MCP OpenBot, lokasi lampiran Telegram di VPS, apakah Tebar bisa fetch link download Drive, nama tool Composio di instalasimu, dan analitik X/LinkedIn di Tebar (dokumentasi tidak menyebutnya).
- **Analitik**: Tebar tidak punya insight untuk LinkedIn dan X. Laporan per video hanya mencakup TikTok dan Instagram. Angka 24 jam bisa kurang karena TikTok/Meta telat sampai 48 jam.
- **Biaya**: Tebar (paket + saldo X) dan karakter ElevenLabs.
