# Adapter tool: kontrak

Agent menyebut **operasi**, tidak pernah nama vendor. `PROFILE.md` memilih vendornya (`posting_tool`, `voice_tool`); agent lalu membaca `crew/tools/<kind>-<vendor>.md` untuk endpoint dan keunikan vendor itu. Hanya file adapter yang menyebut nama vendor.

Setiap adapter memakai nama operasi di bawah sebagai judul bagian, jadi agent bisa langsung ke `## create_post` di adapter mana pun.

## Operasi posting

| operasi | input | output | wajib |
|---|---|---|---|
| `accounts` | — | id akun per platform (masuk ke `PROFILE.md` `platforms.<p>.account_id`) | ya |
| `media_handoff` | id file Drive `final.mp4` | referensi media di tool, disimpan di `posting.json` | ya |
| `create_post` | id akun, caption, referensi media, waktu jadwal (ISO 8601 dengan offset), flag draft | id posting per platform, disimpan di `posting.json` | ya |
| `post_status` | id posting dari `posting.json` | per posting: `scheduled`, `published` (+ URL), atau `failed` (+ error) | ya |
| `retry` | id posting yang gagal | id posting baru atau sama | ya |
| `account_posts` | id akun, rentang tanggal | posting dengan id, URL, published_at, caption | ya |
| `post_metrics` | id posting | metrik yang dipetakan ke kolom Sheet analitik di `CREW.md` | ya |
| `external_posts` | id akun, rentang tanggal | posting yang dibuat di luar crew (di luar tool ini) | opsional |
| `sync` | — | meminta tool memperbarui metrik sekarang | opsional |

Aturan yang wajib dinyatakan setiap adapter:
- **Idempotensi:** cara mencegah posting dobel saat `create_post` diulang (header kunci, atau "cek daftar dulu, buat hanya jika belum ada").
- **Berbagi media:** berapa lama link Drive harus publik (sampai `media_handoff` selesai, atau sampai `published`).
- **Cakupan metrik:** platform mana mengembalikan metrik apa; yang tidak ada dibiarkan kosong di sheet.
- **Catatan biaya:** apa saja yang berbayar per posting atau per paket.

## Ringkasan kemampuan

| | Tebar | Postiz | Buffer |
|---|---|---|---|
| media_handoff | upload, atau ambil dari URL | upload, atau upload-from-url + cek status | hanya URL publik, diambil saat terbit |
| idempotensi | header `Idempotency-Key` | cek daftar dulu | cek daftar dulu |
| retry | endpoint retry | buat ulang | buat ulang |
| post_metrics | TikTok termasuk completion + sumber traffic; Instagram termasuk skip rate; YouTube; Threads; Facebook | deret label per posting; LinkedIn personal tidak tercakup | update harian, hanya dengan key personal |
| external_posts | ya (45 hari) | tidak | tidak |
| YouTube Shorts | didukung, terverifikasi (video vertikal sampai 3 menit otomatis jadi Short; `title` dan `made_for_kids` wajib) | video didukung; Shorts tidak dibahas docs, belum terverifikasi | hanya di app Buffer; API belum terverifikasi |
| metrik LinkedIn / X | tidak / tidak | tidak (personal) / sesuai docs | sebagian / belum terverifikasi |
| draf TikTok ke aplikasi | ya | `content_posting_method: UPLOAD` | belum terverifikasi |
| catatan biaya | paket berbayar untuk API; X bayar per posting | self-host gratis, atau paket cloud | batas key API per paket |

Detail dan poin yang belum terverifikasi ada di setiap adapter.

## Operasi voice

| operasi | input | output |
|---|---|---|
| `synthesize` | teks VO, pengaturan voice dari `PROFILE.md` `voice:` | file audio di folder sementara + `timestamps.json` |

Bentuk `timestamps.json`, selalu:
```json
{"characters": ["H","a"], "character_start_times_seconds": [0.0, 0.1], "character_end_times_seconds": [0.1, 0.2]}
```
TTS tanpa timing butuh langkah forced alignment di adapter-nya yang menghasilkan bentuk ini; timing Shot list di Voice bergantung padanya.

## Kunci

`POSTING_API_KEY` dan `VOICE_API_KEY`, diisi lewat tempat secret host (`HOSTS.md`). Adapter hanya merujuk nama ini.

## Menambah adapter

Salin adapter yang paling mirip ke `<kind>-<vendor>.md`, isi setiap operasi wajib dengan endpoint atau tool MCP vendor itu, nyatakan empat aturan di atas, tambahkan kolom di ringkasan kemampuan, dan tandai hal yang belum dikonfirmasi di docs vendor sebagai `belum terverifikasi`.
