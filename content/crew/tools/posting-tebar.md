# Posting adapter: Tebar

- Docs: https://docs.tebar.app/api (acuan utama untuk isi request).
- REST base: `https://api.tebar.app/v1`. MCP: `https://api.tebar.app/mcp` (pakai jika host mendukung MCP; operasinya sama).
- Auth: `Authorization: Bearer $POSTING_API_KEY` (format key `tb_live_…`, read atau read-write). API dan MCP butuh paket berbayar (Starter ke atas); paket Free mengembalikan 403 `plan_required`.
- Rate limit: 60 request/menit + 5 per akun terhubung (maks 600), dipakai bersama oleh REST dan MCP. 429 disertai `Retry-After`.

## accounts
`GET /v1/accounts` → id per akun terhubung.
Aturan akun: Instagram wajib akun Business atau Creator; LinkedIn hanya profil personal; Facebook hanya Page.

## media_handoff
1. Bagikan file Drive sebagai "siapa saja dengan link", lalu `POST /v1/media/from-url` dengan `{"url": "https://drive.google.com/uc?export=download&id=<drive_file_id>"}`.
2. Tebar menolak URL itu (Drive menampilkan halaman konfirmasi untuk file besar) → unduh ke folder sementara (CREW.md "Penyimpanan media"), lalu `POST /v1/media/upload` (raw body, di bawah 100 MB) atau upload bertahap: `POST /v1/media/uploads`, `PUT /v1/media/{id}/parts/{n}`, `POST /v1/media/{id}/complete`.
3. Jadikan file Drive private lagi.
Batas file per paket: Starter 500 MB, Basic/Pro 1 GB. Batas platform juga berlaku (Instagram 300 MB, LinkedIn 500 MB). Video TikTok maksimal 10 menit; MP4 LinkedIn maksimal 30 menit.

## create_post
`POST /v1/posts` dengan id akun, caption, id media, `scheduled_at` (mis. `2026-11-25T19:00:00+07:00`). Draf TikTok (`draft: true` di PROFILE.md) → pakai opsi draf Tebar yang mengirim ke aplikasi TikTok.

Opsi YouTube Shorts (di `targets[].options`; kunci tak dikenal ditolak `400 invalid_options`): `title` wajib (1–100, tanpa `<` `>`), `made_for_kids` wajib (dari `PROFILE.md`, tidak ditebak), deskripsi = caption (maks 5.000), `privacy` `public|unlisted|private`, `tags` (total maks 500 karakter). Satu video per post, MP4 atau MOV; video vertikal atau persegi sampai 3 menit otomatis jadi Short. Maksimal 10 video/hari per akun Tebar. Thumbnail (`cover_media_id`): dua halaman docs bertentangan untuk Shorts, jangan dipakai.

## post_status
`GET /v1/posts` (filter sesuai docs), cocokkan dengan id posting di `posting.json`.

## retry
`POST /v1/posts/{id}/retry`.

## account_posts
`GET /v1/accounts/{id}/posts?limit=&cursor=` (posting beserta angka terbarunya).

## post_metrics
`GET /v1/posts/{id}/insights`. Peta field ke Sheet analitik: `views`, `reach`, `likes`, `comments`, `shares`, `saves`, `follows`, `average_view_duration` → avg_view_s, `completion_rate` → completion_pct (hanya TikTok), `skip_rate` → skip_rate_pct (hanya Instagram Reels), `traffic_sources` → porsi terbesar (hanya TikTok). `null` = tidak dilaporkan.
Cakupan: TikTok, Instagram, YouTube, Threads, Facebook. LinkedIn dan X: tidak ada.
Kesegaran data: posting di bawah 2 hari diperbarui per jam, sampai 14 hari tiap 6 jam, setelahnya harian; TikTok/Meta bisa telat sampai 48 jam.

## external_posts
`GET /v1/platform-posts?from=&to=` (maks 45 hari), posting yang dibuat di luar Tebar. Respons mencakup semua akun di workspace Tebar: ambil hanya `account_id` di `PROFILE.md`.

## sync
`POST /v1/insights/sync` (maks sekali per 5 menit; 202 `running` → cek path yang sama dengan GET sampai `done`).

## Aturan
- Idempotensi: header `Idempotency-Key: <instance>-<id>-<platform>` di `create_post`.
- Berbagi media: publik hanya sampai `media_handoff` selesai.
- Catatan biaya: posting X dibayar dari saldo Tebar, Rp400 per posting, Rp4.000 jika berisi link (posting gagal dikembalikan).
