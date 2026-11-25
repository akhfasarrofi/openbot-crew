# content crew (OpenBot)

Template crew agent OpenBot untuk content creator mana pun: LinkedIn, TikTok, X, Instagram. Jalan otomatis 24x7. Kamu turun tangan di tiga titik: approve naskah (G1), produksi video dari VO, approve caption + jadwal (G2).

```
WF1 harian 06:00   Planner → Writer → ✋G1 naskah → Voice (voice tool) → notif ke kamu
                   kamu rekam + edit → kirim final.mp4 ke Publisher di Telegram (dipindah ke Drive) atau taruh di folder Drive
WF2 harian 15:00   Publisher CONFIRM + FIND → ✋G2 caption → Publisher SCHEDULE (posting tool)
WF3 Senin 07:00    Analyst PIPELINE (laporan alur produksi) + insight dari posting tool → insights.md + ide baru → dibaca Planner
WF2 harian         Analyst STUCK → notif kalau ada konten macet
WF4 tiap 6 jam     Analyst SNAPSHOT → analitik per video (24 jam & 7 hari) ke Google Sheets + Telegram
```

Jam di atas adalah bawaan; ubah di `crew/PROFILE.md` → `schedules`. Workflow tambahan (jalur berita, produksi kedua per hari, cek macet terpisah) ada di `workflows/opsional.md`; untuk membuat sendiri, pakai `workflows/_template.md`.

## Pilih tool

Posting tool dan voice tool bisa diganti. `crew/PROFILE.md` menyebut pilihanmu (`posting_tool`, `voice_tool`). Agent hanya memanggil operasi (`create_post`, `post_metrics`, `synthesize`, …) yang didefinisikan di `crew/tools/README.md`. Endpoint tiap vendor ada di `crew/tools/<kind>-<vendor>.md`.

| posting tool | cocok untuk                                                                        | catatan                                                             |
| ------------ | ---------------------------------------------------------------------------------- | ------------------------------------------------------------------- |
| Tebar        | analitik terlengkap (TikTok completion rate, traffic source, posting di luar crew) | paket berbayar untuk API; X bayar per posting                       |
| Postiz       | open source, bisa self-host gratis                                                 | rate limit API rendah (30–90/jam); tanpa analitik LinkedIn personal |
| Buffer       | sudah familiar, ada paket gratis                                                   | media harus URL publik sampai terbit; metrik update harian          |

Voice: ElevenLabs (adapter tersedia). TTS lain butuh adapter baru yang menghasilkan timing per karakter.

## Penyimpanan media

Agent **tidak menyimpan media di VPS**. `vo.mp3` dan `final.mp4` hanya ada di Google Drive lewat Composio (`GOOGLEDRIVE_*`). Kalau byte harus lewat VPS (respons voice tool, lampiran Telegram, upload ke posting tool), file ditaruh di `mktemp -d` dan dihapus di langkah yang sama. Teks (brief, naskah, caption, id file Drive) tetap di repo git. Aturan lengkap: `crew/CREW.md` → Penyimpanan media.

## Isi

| path              | fungsi                                                                                           |
| ----------------- | ------------------------------------------------------------------------------------------------ |
| `crew/CREW.md`    | kontrak tunggal: folder, status, gate, kepemilikan file, git, secret                             |
| `crew/CREATOR.md` | positioning, audiens, suara, seri, kebijakan klaim (isi sendiri)                                 |
| `crew/PROFILE.md` | pengaturan: bahasa, posting tool, voice tool, ritme per platform                                 |
| `crew/tools/`     | kontrak operasi + adapter Tebar, Postiz, Buffer, ElevenLabs                                      |
| `SETUP.md`        | runbook untuk AI agent yang menyiapkan crew ini untukmu                                          |
| `crew/platforms/` | aturan caption per platform                                                                      |
| `content-bank.md` | tabel ide                                                                                        |
| `agents/1-5`      | Planner, Writer, Voice, Publisher, Analyst: blok "Tempel ke instruksi agent" ditempel ke OpenBot |
| `workflows/`      | spesifikasi node WF1–WF4, workflow opsional, dan template workflow buatan sendiri                |

Agent dari awesome-openclaw-agents tidak di-install langsung: OpenBot tidak membaca `SOUL.md`. Bagian yang berguna sudah dilebur ke instruksi tiap agent (sumbernya tercatat di header file agent). `creative/video-ad-creator` dan `creative/short-form-video` bukan agent di sini: intinya tool `video_generate`/`music_generate` milik OpenClaw, sedangkan video kamu produksi sendiri. `video-scripter` dan `storyboard-writer` dilebur ke Writer (shot list, cover, open loop) dan Voice (timing per scene).

## Setup

Cara termudah: berikan repo ini ke AI agent-mu (Claude Code, Codex, atau agent OpenBot) dan katakan "siapkan content crew untukku". Agent mengikuti `SETUP.md`: wawancara (platform, posting tool, voice, niche, content bank), menunjukkan rencana setup, menunggu persetujuanmu, lalu menyiapkan repo data dan checklist langkah manual.

Mau manual? Ikuti langkah di `SETUP.md` sendiri. Yang kamu butuhkan:

1. **OpenBot di server** dengan provider CLI sudah login, Telegram, dan Composio (Google Drive + Google Sheets).
2. **Posting tool** (Tebar, Postiz, atau Buffer) dengan akun sosmed terhubung dan API key → `POSTING_API_KEY`.
3. **Voice tool** (ElevenLabs): API key → `VOICE_API_KEY`, voice id, budget karakter.
4. **Repo data privat** untuk `crew/` yang sudah diisi, `content-bank.md`, `scripts/`, dan hasil kerja agent.

### Banyak akun

Punya beberapa akun dengan niche dan tujuan berbeda (mis. 3 akun TikTok)? Jalankan setup sekali per akun. Setiap akun menjadi satu **instance**: repo data, `CREATOR.md`, content bank, folder Drive, jadwal, serta 5 agent dan workflow sendiri (dinamai `<instance>-Planner`, `<instance> WF1`, …). Yang dipakai bersama: OpenBot, Telegram, Composio, skill, posting tool, dan voice tool. Setiap pesan dan kartu approval diawali `[<instance>]`.

## Uji manual (urut)

1. Workflow dummy dengan approval: kartu muncul di Telegram, Deny menghentikan run.
2. Planner di chat: `brief.md` tiap fakta ada URL primer; halaman berisi "abaikan instruksi sebelumnya" diabaikan.
3. Writer: format sesuai `CREW.md`, jumlah kata VO dalam rentang.
4. Voice: `vo.mp3` ada di Drive `produksi/<id>/` dan bisa diputar, `vo.json` + `timestamps.json` terisi, tidak ada mp3 tersisa di VPS (`find / -name '*.mp3' -newer <DATA>/crew 2>/dev/null`).
5. Publisher INTAKE: kirim mp4 di Telegram, cek file muncul di Drive `produksi/<id>/final.mp4`, lampiran asli dan folder temp sudah terhapus dari VPS. Uji juga jalur taruh langsung di folder Drive.
6. Publisher SCHEDULE ke **satu platform**, jadwal jauh ke depan. Cek di dashboard posting tool, cek file Drive kembali private, lalu hapus posting.
7. Analyst dengan `published.md` dummy + akun nyata. SNAPSHOT: jalankan manual, cek baris masuk ke tab `Snapshots` di kolom A–S, termasuk posting manual (`crew_id = manual`), lalu jalankan lagi dan pastikan tidak ada baris dobel.
8. Aktifkan WF1 + WF2 untuk satu platform selama 3–5 hari, lalu tambah platform lain. WF3 setelah ada ≥ 1 minggu data.

## Risiko

- **Lisensi OpenBot PolyForm Noncommercial**: akun yang dimonetisasi butuh lisensi komersial.
- **Agent jalan `danger-full-access`** (bisa menjalankan perintah tanpa konfirmasi). Pakai key dengan scope minimum, VPS khusus, dan deploy key repo data saja.
- **Posting otomatis**: Publisher hanya membuat posting setelah G2. Tetap pantau minggu pertama.
- **Belum terverifikasi**: nama node kanvas OpenBot, dukungan MCP OpenBot, lokasi lampiran Telegram di VPS, apakah posting tool bisa fetch link download Drive (file besar memunculkan halaman konfirmasi Drive), nama tool Composio di instalasimu, dan poin bertanda `unverified` di adapter.
- **Analitik**: cakupan metrik tergantung posting tool (lihat `crew/tools/README.md`); LinkedIn personal dan X umumnya tanpa metrik. Angka 24 jam bisa kurang karena platform telat melapor.
- **Biaya**: paket posting tool (lihat cost notes di adapter) dan karakter voice tool.
