# HOSTS.md: menjalankan crew di host agent mana pun

**Host** adalah aplikasi yang menjalankan agent crew ini. Dokumen ini adalah kontrak kemampuan yang tidak terikat host: crew ditulis dalam istilah kemampuan, bukan nama produk. Pemetaan ke fitur satu host ada di adapternya (`hosts/<host>.md`); agent setup (`SETUP.md`) memilih adapter sesuai host owner.

## Kemampuan yang dibutuhkan

| kemampuan | dipakai untuk | jika host tidak punya |
|---|---|---|
| agent dengan instruksi sendiri, shell, git | 5 agent crew | tidak bisa dipakai |
| jadwal (cron) yang memicu agent dengan pesan | WF1–WF3 | jalankan manual dengan mengirim pesan workflow ke agent |
| gate approval manusia (bawaan host atau lewat chat) | G1 (naskah), GS (storyboard), G1.5 (pratinjau), G2 (caption) | gate lewat chat (di bawah) |
| kanal pesan ke owner (Telegram, WhatsApp, atau chat host) | notifikasi, kartu gate, kirim video final | tidak bisa dipakai |
| akses Google Drive dan Google Sheets | media, analitik | Composio, atau integrasi Google lain di host; tool bernama `GOOGLEDRIVE_*` di `crew/CREW.md` disesuaikan |
| secret sebagai environment variable | `POSTING_API_KEY`, `VOICE_API_KEY` | file env milik host yang tidak masuk git |
| skill | skill marketingskills per agent | tempel isi `SKILL.md` ke instruksi agent |

## Adapter host

Setiap host punya satu file `hosts/<host>.md` (**adapter host**, lihat `GLOSSARY.md`). Adapter baru (Hermes, OpenClaw, GrokBot, Muse, dan lainnya) cukup menambah satu file di `hosts/`, tanpa mengubah dokumen lain. Nama fitur khusus host hanya boleh muncul di adapter dan di dokumen ini; `check.sh` menjaganya.

### Bagian wajib adapter

Setiap adapter memuat tepat bagian berikut sebagai heading `##`, dengan nama persis:

| bagian | isi |
|---|---|
| `## Instruksi agent` | cara membuat 5 agent dan memasang blok "Tempel ke instruksi agent" |
| `## Jadwal` | cara membuat jadwal (cron) yang memicu agent dengan pesan workflow |
| `## Gate` | cara gate berjalan: approval bawaan host, atau gate lewat chat (di bawah) |
| `## Secret` | tempat menyimpan `POSTING_API_KEY` dan `VOICE_API_KEY`, dan cara mengambilnya |
| `## Skill` | cara memasang skill dan menghubungkannya ke agent |
| `## Status` | satu baris `status: teruji` atau `status: belum diuji`, lalu bukti atau catatan |
| `## Batasan diketahui` | hal yang tidak jalan, belum diverifikasi, atau berbatas di host itu (mis. lisensi) |

### Status

- `status: teruji`: owner sudah menjalankan pemetaan itu di host asli. Saat ini hanya `hosts/openbot.md`.
- `status: belum diuji`: pemetaan berasal dari docs atau rancangan. Agent setup memverifikasi dari docs host yang terpasang dan tidak menebak.

Adapter baru mulai dari `belum diuji`. Mengubahnya menjadi `teruji` butuh bukti bahwa jadwal dan gate benar-benar jalan di host itu, dan perubahan aturan `check.sh` oleh owner.

### Host tanpa adapter

Agent setup membaca docs host, memetakan setiap kemampuan di tabel atas ke fitur host, dan mencatat hasilnya di `SETUP-CHECKLIST.md`. Kemampuan wajib yang tidak ditemukan → beri tahu owner sebelum rencana setup.

## Gate lewat chat

Bawaan semua host kecuali host yang adapternya menyatakan approval bawaan yang teruji (ADR 0001). Owner menyetujui dengan membalas `setuju <id>` atau `tolak <id>: alasan` di chat. Aturannya ada di `crew/CREW.md` "Gate"; susunan workflow-nya ada di catatan `workflows/1-produce.md` dan `workflows/2-publish.md`.

## Selalu nyala atau lokal

Jadwal hanya berjalan saat mesin host hidup dan terhubung internet. Di laptop (mis. Hermes lokal), tidak ada yang berjalan saat laptop mati atau tidur.
- **Tidak hilang:** setiap run memindai semua status, jadi konten yang tertunda dilanjutkan run berikutnya.
- **Yang terdampak:**
  - jam posting yang sudah lewat pindah ke slot berikutnya;
  - ide berita bisa basi;
  - snapshot 24 jam tercatat telat;
  - approval baru diproses saat host hidup lagi.
- **Data teks:** tanpa remote git, catatan kerja hanya ada di mesin itu. Laptop rusak berarti brief, naskah, dan laporan hilang. Media tetap aman di Drive.
- **Rekomendasi:** server atau VPS untuk 24x7. Laptop cocok untuk mencoba atau ritme santai.

## Alat di mesin host

Perintah agent memakai bash dengan alat berikut. Agent setup mengecek di `SETUP.md` langkah 0 dan, jika owner memilih, memasang hanya yang kurang di langkah 6. Alat yang sudah ada tidak dipasang ulang.

| alat | dipakai untuk |
|---|---|
| `git` | semua agent |
| `curl`, `jq`, `base64` | voice tool dan posting tool |
| bun (`bunx`) | hanya jika host tidak punya pemasang skill bawaan; tanpa bun, skill diunduh dengan `curl` |

Windows: butuh WSL atau Git Bash, karena perintah agent berbasis bash.
