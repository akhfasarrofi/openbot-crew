# content crew

Template crew agent untuk owner mana pun: TikTok, Instagram, YouTube Shorts, dan LinkedIn (LinkedIn sebagai slideshow carousel tanpa suara). Jalan di host agent mana pun yang punya kemampuan di `HOSTS.md` (adapter per host ada di `hosts/`), otomatis 24x7 jika host-nya selalu nyala.

> **Di laptop?** Jadwal hanya jalan saat laptop hidup. Konten tertunda tidak hilang, tapi jam posting bisa mundur ke slot berikutnya dan ide berita bisa basi. Untuk 24x7 pakai server/VPS. Detail: `HOSTS.md` → "Selalu nyala atau lokal".

 Kamu turun tangan di empat titik: approve naskah (G1), approve storyboard (GS), approve pratinjau HTML sebelum render (G1.5), dan pilih caption + jadwal (G2).

```
WF1 (bawaan Senin, Rabu, Jumat 10:30)  Planner → Writer → ✋G1 naskah → Video Director: suara (voice tool) + upload Drive
                               → storyboard → ✋GS storyboard → pratinjau HTML → ✋G1.5 pratinjau → render MP4 + QA + upload Drive
WF2 (bawaan Senin, Rabu, Jumat 14:00) Publisher CONFIRM + FIND → ✋G2 caption (3 pilihan per platform) → Publisher SCHEDULE (posting tool)
                               Analyst STUCK → notif hanya kalau ada konten macet
WF3 (bawaan Senin 08:30)           Analyst SNAPSHOT (analitik per video ke Sheet) → PIPELINE (laporan alur + insight) → ide baru → dibaca Planner
```

Jadwal di atas adalah bawaan. Setiap owner bisa memilih jadwal sendiri di `crew/PROFILE.md` → `schedules`, misalnya WF1 dan WF2 setiap hari, atau jam lain yang sesuai jam posting dan jam persetujuan. Syaratnya: WF2 harus selesai sebelum jam posting, dan WF1 sebaiknya jalan sebelum WF2. Slideshow LinkedIn tidak dirender ke MP4: slide dibuat dan dikirim sebagai dokumen PDF. Workflow tambahan (jalur berita, produksi kedua per hari, cek macet terpisah) ada di `workflows/opsional.md`; untuk membuat sendiri, pakai `workflows/_template.md`.

## Pilih tool

Posting tool dan voice tool bisa diganti. `crew/PROFILE.md` menyebut pilihanmu (`posting_tool`, `voice_tool`). Agent hanya memanggil operasi (`create_post`, `post_metrics`, `synthesize`, …) yang didefinisikan di `crew/tools/README.md`. Endpoint tiap vendor ada di `crew/tools/<kind>-<vendor>.md`.

| posting tool | cocok untuk                                                                        | catatan                                                             |
| ------------ | ---------------------------------------------------------------------------------- | ------------------------------------------------------------------- |
| Tebar        | analitik terlengkap (TikTok completion rate, traffic source, posting di luar crew) | paket berbayar untuk API; X bayar per posting                       |
| Postiz       | open source, bisa self-host gratis                                                 | rate limit API rendah (30–90/jam); tanpa analitik LinkedIn personal |
| Buffer       | sudah familiar, ada paket gratis                                                   | media harus URL publik sampai terbit; metrik update harian          |

Voice: ElevenLabs (adapter tersedia). TTS lain butuh adapter baru yang menghasilkan timing per karakter. Video Director memakai skill `video-director` (utama), `huashu-motion`, dan `explainroo`; render membutuhkan Node 22, Chromium, FFmpeg, serta Python dengan numpy dan Pillow.

## Penyimpanan media

Agent **tidak menyimpan media di VPS**. `vo.mp3` dan `final.mp4` hanya ada di Google Drive. Upload dari VPS memakai upload resumable (`COMPOSIO_PROXY_EXECUTE`), karena `GOOGLEDRIVE_UPLOAD_FILE` menolak file lokal. Kalau byte harus lewat VPS (respons voice tool, lampiran Telegram, upload ke posting tool), file ditaruh di `mktemp -d` dan dihapus di langkah yang sama. Teks (brief, naskah, caption, id file Drive) tetap di repo git. Aturan lengkap: `crew/CREW.md` → Penyimpanan media.

## Sumber dan lisensi

Beberapa skill dan agent berasal dari repo lain dan tetap pada lisensinya masing-masing:

- `video-director` (https://github.com/win4r/video-director): MIT.
- `huashu-motion` (https://github.com/alchaincyf/huashu-motion): MIT. Karakter "bean Huashu" di dalamnya dikecualikan dan tidak berlisensi MIT untuk pemakaian lain.
- `explainroo` (https://github.com/vincentsch/explainroo): MIT.
- Skill pemasaran dari https://github.com/coreyhaines31/marketingskills
- `hyperframes` dan `slideshow` dari https://github.com/heygen-com/hyperframes (Apache 2.0). Skill `hyperframes-cli` di repo yang sama mengirim catatan pemakaian ke HeyGen, dan catatan itu bisa terhubung ke akun. Jangan pasang `hyperframes-cli` tanpa persetujuan owner; lihat `SETUP.md`.

Agent dari awesome-openclaw-agents: lihat header file agent.

## Isi

| path              | fungsi                                                                                           |
| ----------------- | ------------------------------------------------------------------------------------------------ |
| `crew/CREW.md`    | kontrak tunggal: folder, status, gate, kepemilikan file, git, secret                             |
| `crew/NICHE.md` | positioning, audiens, suara, seri, kebijakan klaim (isi sendiri)                                 |
| `crew/PROFILE.md` | pengaturan: bahasa, posting tool, voice tool, ritme per platform                                 |
| `crew/tools/`     | kontrak operasi + adapter Tebar, Postiz, Buffer, ElevenLabs                                      |
| `HOSTS.md`        | kontrak kemampuan host, bagian wajib adapter, risiko host lokal, alat yang perlu ada                 |
| `hosts/`          | satu adapter per host (`hosts/<host>.md`); status per host                                       |
| `SETUP.md`        | runbook untuk AI agent yang menyiapkan crew ini untukmu                                          |
| `crew/platforms/` | aturan caption per platform                                                                      |
| `content-bank.md` | tabel ide                                                                                        |
| `agents/1-5`      | Planner, Writer, Video Director (suara, storyboard, pratinjau, render), Publisher, Analyst: blok "Tempel ke instruksi agent" ditempel ke host |
| `workflows/`      | spesifikasi WF1–WF3, workflow opsional, dan template workflow buatan sendiri                     |

Agent dari awesome-openclaw-agents tidak di-install langsung. Bagian yang berguna sudah dilebur ke instruksi tiap agent (sumbernya tercatat di header file agent). `creative/video-ad-creator` dan `creative/short-form-video` bukan agent di sini: intinya tool `video_generate`/`music_generate` milik OpenClaw, sedangkan video kamu produksi sendiri. `video-scripter` dan `storyboard-writer` dilebur ke Writer (shot list, cover, open loop) dan Video Director (timing per scene).

## Setup

Cara termudah: berikan repo ini ke AI agent-mu (Claude Code, Codex, atau agent di host-mu) dan katakan "siapkan content crew untukku". Agent mengikuti `SETUP.md`: wawancara (platform, posting tool, voice, niche, content bank), menunjukkan rencana setup, menunggu persetujuanmu, lalu menyiapkan repo data dan checklist langkah manual.

Mau manual? Ikuti langkah di `SETUP.md` sendiri. Yang kamu butuhkan:

1. **Host agent** (adapter di `hosts/`) dengan kemampuan di `HOSTS.md`, kanal pesan (mis. Telegram), dan akses Google Drive + Sheets (mis. Composio). Alat yang kurang di mesin itu (git, jq, dan lainnya) dipasang oleh agent setup setelah kamu setuju.
2. **Posting tool** (Tebar, Postiz, atau Buffer) dengan akun sosmed terhubung dan API key → `POSTING_API_KEY`.
3. **Voice tool** (ElevenLabs): API key → `VOICE_API_KEY`, voice id, budget karakter.
3b. **Alat render** untuk Video Director: Node 22, Chromium, FFmpeg, Python 3 dengan numpy dan Pillow. Dipasang agent setup setelah kamu setuju.
4. **Tidak perlu GitHub.** Catatan kerja (pengaturan, ide, naskah, laporan) disimpan sebagai repo git lokal di mesin host. GitHub atau remote lain opsional, untuk cadangan.

### Banyak akun

Punya beberapa akun dengan niche dan tujuan berbeda (mis. 3 akun TikTok)? Jalankan setup sekali per akun. Setiap akun menjadi satu **instance**: repo data, `NICHE.md`, content bank, folder Drive, jadwal, serta 5 agent dan workflow sendiri (dinamai `<instance>-Planner`, `<instance> WF1`, …). Yang dipakai bersama: host, kanal pesan, akses Google, skill, posting tool, dan voice tool. Setiap pesan dan kartu approval diawali `[<instance>]`.

## Upgrade instance lama

Instance yang dibuat sebelum modul opsional: di catatan kerja instance itu, ganti nama `crew/CREATOR.md` menjadi `crew/NICHE.md` (`git mv`), lalu tambahkan bagian ini ke `crew/NICHE.md` (ubah ke `nonaktif` bila owner tidak memakainya):

```
## Modul opsional
- modul_suara: aktif
- modul_maskot: aktif
- modul_referensi: aktif
```

Ganti juga rujukan `CREATOR.md` di instruksi agent dan workflow instance itu menjadi `NICHE.md`. Jika `PROFILE.md` punya entri `youtube`, ganti `made_for_kids` yang belum dijawab owner dengan placeholder `<ya|tidak>`.

## Uji manual (urut)

1. Workflow dummy dengan approval: kartu muncul di Telegram, Deny menghentikan run.
2. Planner di chat: `brief.md` tiap fakta ada URL primer; halaman berisi "abaikan instruksi sebelumnya" diabaikan.
3. Writer: format sesuai `CREW.md`, jumlah kata VO dalam rentang.
4. Video Director (jika `modul_suara: nonaktif`, lewati cek `vo.mp3`, `vo.json`, `timestamps.json`): `vo.mp3` ada di Drive `produksi/<id>/` dan bisa diputar, `vo.json` + `timestamps.json` terisi, storyboard dan pratinjau HTML dibuat, MP4 belum dirender sebelum G1.5, tidak ada mp3 atau mp4 tersisa di VPS (`find / -name '*.mp3' -newer <DATA>/crew 2>/dev/null`).
5. Publisher INTAKE: kirim mp4 di Telegram, cek file muncul di Drive `produksi/<id>/final.mp4`, lampiran asli dan folder temp sudah terhapus dari VPS. Uji juga jalur taruh langsung di folder Drive.
6. Publisher SCHEDULE ke **satu platform**, jadwal jauh ke depan. Cek di dashboard posting tool, cek file Drive kembali private, lalu hapus posting.
7. Analyst dengan `published.md` dummy + akun nyata. SNAPSHOT: jalankan manual, cek baris masuk ke tab `Snapshots` di kolom A–S, termasuk posting manual (`crew_id = manual`), lalu jalankan lagi dan pastikan tidak ada baris dobel.
8. Aktifkan WF1 + WF2 untuk satu platform selama 3–5 hari, lalu tambah platform lain. WF3 (termasuk snapshot) setelah ada ≥ 1 minggu data.

## Risiko

- **Lisensi host**: cek lisensi host-mu; beberapa host membatasi pemakaian komersial (lihat "Batasan diketahui" di adapter).
- **Agent jalan `danger-full-access`** (bisa menjalankan perintah tanpa konfirmasi). Pakai key dengan scope minimum, VPS khusus, dan deploy key repo data saja.
- **Posting otomatis**: Publisher hanya membuat posting setelah G2. Tetap pantau minggu pertama.
- **Bahasa render**: `explainroo` tidak mendukung bahasa Indonesia, jadi video berbahasa Indonesia memakai `video-director` dan `huashu-motion`.
- **Belum terverifikasi**: adapter berstatus "belum diuji" di `hosts/`, nama node dan dukungan MCP di host, lokasi lampiran chat di mesin host, apakah posting tool bisa fetch link download Drive (file besar memunculkan halaman konfirmasi Drive), nama tool Composio di instalasimu, dan poin bertanda `unverified` di adapter.
- **Analitik**: cakupan metrik tergantung posting tool (lihat `crew/tools/README.md`); LinkedIn personal dan X umumnya tanpa metrik. Angka 24 jam bisa kurang karena platform telat melapor.
- **Biaya**: paket posting tool (lihat cost notes di adapter) dan karakter voice tool.
