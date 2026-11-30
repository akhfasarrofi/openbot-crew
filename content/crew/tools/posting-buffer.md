# Posting adapter: Buffer

- Docs: https://developers.buffer.com (acuan utama untuk query dan nama field).
- API: GraphQL, `POST https://api.buffer.com`. Buffer juga menyebut MCP server (halaman setup belum terverifikasi).
- Auth: `Authorization: Bearer $POSTING_API_KEY` (API key personal dari https://publish.buffer.com/settings/api). Pakai key personal, bukan OAuth: metrik hanya bisa dibaca dengan key personal.
- Rate limit per akun: Free 150 / 15 menit dan 600 / 24 jam; lebih tinggi di paket berbayar. 429 disertai `Retry-After`.

## accounts
Ambil id organisasi (query organizations, lihat docs), lalu:
```graphql
query { channels(input: { organizationId: "<org>" }) { id name service } }
```
`id` → `account_id`, `service` → platform.

## media_handoff
Buffer tidak punya endpoint upload dan mengambil file **saat jadwal terbit**. Bagikan file Drive sebagai "siapa saja dengan link" dan pakai `https://drive.google.com/uc?export=download&id=<drive_file_id>` sebagai referensi media. Link harus tetap publik dan stabil sampai `post_status` menyatakan `published`. Untuk file besar, Drive menampilkan halaman konfirmasi alih-alih videonya; jika Buffer melaporkan gagal mengambil file, taruh file di URL publik langsung (solusi belum terverifikasi: jaga ukuran video tetap kecil).

## create_post
```graphql
mutation { createPost(input: {
  channelId: "<account_id>", text: "<caption>",
  schedulingType: automatic, mode: customScheduled, dueAt: "<ISO 8601 UTC>",
  assets: [{ video: { url: "<referensi media>" } }]
}) { ... on PostActionSuccess { post { id dueAt } } ... on MutationError { message } } }
```
Opsi per platform ada di `metadata` (`instagram`, `tiktok`, `linkedin`, `twitter`, …). Nama field Reel Instagram dan TikTok: belum terverifikasi, baca `PostInputMetaData` di docs sebelum pertama kali dipakai. Draf TikTok ke aplikasi: belum terverifikasi.

YouTube Shorts: Buffer hanya mendukung YouTube Shorts (bukan video panjang), satu video per post, sampai 3 menit, 1:1 atau 9:16. Judul maks 100 (otomatis dari baris pertama caption), deskripsi maks 5.000, tanpa field tag (hashtag di caption), tanpa thumbnail kustom. Batas harian per channel: Free 2, berbayar tanpa email terverifikasi 5, dengan email terverifikasi 100. Dukungan API untuk channel YouTube dan cara mengisi judul lewat API: belum terverifikasi (docs API tidak menyebut YouTube). Sebelum dipakai, uji dengan satu posting; jika API menolak, posting YouTube lewat app Buffer dan tandai di `posting.json`.

## post_status
`post(input: { id: "<id posting>" })`, atau `posts(first: 20, input: { organizationId, filter: { channelIds: [...] } })`. Nilai status: scheduled, sent → published, error → failed.

## retry
Buat ulang dengan `create_post`.

## account_posts
`posts(...)` dengan `filter: { status: [sent], channelIds: [...] }`, paginasi cursor.

## post_metrics
`Post.metrics` → item `{type, value}`: `views`, `reach`, `impressions`, `comments`, `shares`, `reposts`, `reactions`, `saves` (Instagram, Pinterest), `follows` (Instagram), `totalTimeWatched` (LinkedIn). Petakan berdasarkan type; sisanya dibiarkan kosong. Metrik diperbarui sekitar harian (posting baru butuh ~24 jam). Cakupan X dan TikTok: belum terverifikasi.

## external_posts
Tidak tersedia.

## sync
Tidak tersedia.

## Aturan
- Idempotensi: tidak ada. Sebelum `create_post`, daftar posting terjadwal di channel itu dan lewati jika sudah ada yang awal caption dan harinya sama.
- Berbagi media: publik sampai `published`, lalu private.
- Catatan biaya: jumlah key API per paket (Free 1, Essentials 3, Team 5); batas posting mengikuti paket Buffer-mu.
- Dukungan profil LinkedIn personal: belum terverifikasi.
