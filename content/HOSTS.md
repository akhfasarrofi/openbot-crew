# HOSTS.md: menjalankan crew di host agent mana pun

**Host** adalah aplikasi yang menjalankan agent crew ini: OpenBot, Hermes, OpenClaw, atau yang lain. Crew ini ditulis dalam istilah kemampuan, bukan nama produk. Agent setup (`SETUP.md`) memetakan setiap kemampuan ke fitur host yang dipakai owner.

## Kemampuan yang dibutuhkan

| kemampuan | dipakai untuk | jika host tidak punya |
|---|---|---|
| agent dengan instruksi sendiri, shell, git | 5 agent crew | tidak bisa dipakai |
| jadwal (cron) yang memicu agent dengan pesan | WF1–WF3 | jalankan manual dengan mengirim pesan workflow ke agent |
| gate approval manusia | G1 (naskah), GS (storyboard), G1.5 (pratinjau), G2 (caption) | gate lewat chat (di bawah) |
| kanal pesan ke owner (Telegram, WhatsApp, atau chat host) | notifikasi, kartu gate, kirim video final | tidak bisa dipakai |
| akses Google Drive dan Google Sheets | media, analitik | Composio, atau integrasi Google lain di host; tool bernama `GOOGLEDRIVE_*` di `crew/CREW.md` disesuaikan |
| secret sebagai environment variable | `POSTING_API_KEY`, `VOICE_API_KEY` | file env milik host yang tidak masuk git |
| skill | skill marketingskills per agent | tempel isi `SKILL.md` ke instruksi agent |

## Pemetaan host

| host | instruksi agent | jadwal + gate | secret | skill | status |
|---|---|---|---|---|---|
| OpenBot | tempel blok "Tempel ke instruksi agent" | OpenBot Workflows: trigger jadwal, node agent, node approval ke Telegram | form kunci per agent | Settings → Skills → Local skills | rancangan rujukan; nama node dan dukungan cron belum diverifikasi |
| OpenClaw | blok instruksi dijadikan `SOUL.md` per agent | belum diuji | belum diuji | belum diuji | belum diuji |
| Hermes | belum diuji | belum diuji | belum diuji | belum diuji | belum diuji |
| lainnya | — | — | — | — | agent setup membaca docs host dan mengisi baris ini di `SETUP-CHECKLIST.md` |

Kolom "belum diuji": agent setup memverifikasi dari docs host yang terpasang dan tidak menebak. Kemampuan wajib yang tidak ditemukan → beri tahu owner sebelum rencana setup.

## Gate lewat chat

Untuk host tanpa node approval: owner menyetujui dengan membalas `setuju <id>` atau `tolak <id>: alasan` di chat. Aturannya ada di `crew/CREW.md` "Gate"; susunan workflow-nya ada di catatan `workflows/1-produce.md` dan `workflows/2-publish.md`.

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
