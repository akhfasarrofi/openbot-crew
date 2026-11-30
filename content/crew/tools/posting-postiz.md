# Posting adapter: Postiz

- Docs: https://docs.postiz.com/public-api (acuan utama untuk isi request).
- REST base: cloud `https://api.postiz.com/public/v1`; self-host `https://<domainmu>/api/public/v1` (isi `posting_api_base` di PROFILE.md). MCP server juga tersedia (docs.postiz.com/mcp).
- Auth: `Authorization: $POSTING_API_KEY` (key apa adanya, **tanpa** awalan `Bearer`).
- Rate limit: docs tidak konsisten, antara 30 dan 90–100 request per jam (self-host: `API_LIMIT`). Kumpulkan pekerjaan dan hemat panggilan; saat 429, tunggu lalu coba lagi nanti.

## accounts
`GET /integrations` → `id`, `name`, `identifier` (kunci platform: `tiktok`, `instagram` (terhubung lewat Facebook Business), `instagram-standalone`, `linkedin`, `linkedin-page`, `x`, `youtube`, …), `disabled`.

## media_handoff
1. Bagikan file Drive sebagai "siapa saja dengan link", lalu `POST /upload-from-url` dengan `{"url": "https://drive.google.com/uc?export=download&id=<drive_file_id>"}` (hanya HTTPS publik).
2. Jika gagal → unduh ke folder sementara (CREW.md "Penyimpanan media") dan `POST /upload` (field multipart `file`).
3. Respons `status` `processing` → cek `GET /media/{id}/status` sampai `ready`. Simpan `id` dan `path`.
4. Jadikan file Drive private lagi.
Body request `POST /posts` maksimal 50 MB: rujuk media lewat id/path, jangan pernah base64 di dalam body.

## create_post
`POST /posts`:
```json
{
  "type": "schedule",
  "date": "<ISO 8601 UTC>",
  "shortLink": false,
  "tags": [],
  "posts": [{
    "integration": {"id": "<account_id>"},
    "value": [{"content": "<caption>", "image": [{"id": "<id media>", "path": "<path media>"}]}],
    "settings": {"__type": "<kunci platform>"}
  }]
}
```
`settings` per platform:
- TikTok: `content_posting_method: "DIRECT_POST"` (langsung terbit) atau `"UPLOAD"` (draf ke inbox TikTok, saat `draft: true`); `privacy_level: "PUBLIC_TO_EVERYONE"`; `duet`, `stitch`, `comment`; `title` maks 90.
- Instagram: `post_type: "post"` (satu video terbit sebagai Reel) atau `"story"`.
- X: `who_can_reply_post: "everyone"`.
- YouTube: `{"__type":"youtube","title":"<2–100 karakter, wajib>","type":"public|unlisted|private","selfDeclaredMadeForKids":"yes|no","tags":[{"value":"x","label":"x"}]}`; tepat satu lampiran dan harus video. Docs tidak menyebut Shorts atau flag Shorts: apakah video vertikal di bawah 3 menit tayang sebagai Short belum terverifikasi. Uji dengan satu posting sebelum dipakai.
- LinkedIn: tidak ada pengaturan wajib untuk posting video.
Respons: `[{postId, integration}]` → simpan per platform di `posting.json`.

## post_status
`GET /posts?startDate=&endDate=` (UTC ISO, keduanya wajib), cocokkan id: `state` `QUEUE` → scheduled, `PUBLISHED` → published (`releaseURL`), `ERROR` → failed (`error`).

## retry
Buat ulang dengan `create_post` setelah `DELETE /posts/{id}` untuk posting yang gagal (penghapusan ikut menghapus seluruh grup).

## account_posts
`GET /posts?startDate=&endDate=`, filter berdasarkan `integration.id`.

## post_metrics
`GET /analytics/post/{postId}?date=<hari>` → `[{label, data:[{total, date}], percentageChange}]`. Petakan label ke kolom sheet berdasarkan nama (views, likes, comments, shares, saves, reach); label yang tidak cocok diabaikan. Posting yang release id-nya belum tercatat belum punya metrik sampai Postiz mencatatnya.
Cakupan: sekitar 10 platform melaporkan analitik (daftarnya di docs Postiz, belum terverifikasi di sini); profil LinkedIn personal tidak punya.

## external_posts
Tidak tersedia.

## sync
Tidak tersedia.

## Aturan
- Idempotensi: tidak ada di API. Sebelum `create_post`, jalankan `post_status` untuk tanggal rencana dan lewati platform yang sudah punya posting untuk `<id>` ini (cocokkan awal caption).
- Berbagi media: publik hanya sampai `media_handoff` selesai.
- Catatan biaya: self-host gratis (server sendiri); cloud punya paket berbayar.
