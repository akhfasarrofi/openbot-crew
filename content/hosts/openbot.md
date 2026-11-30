# Adapter OpenBot

Memetakan kemampuan di `HOSTS.md` ke fitur [OpenBot](https://openbot.run). Hanya adapter ini yang berstatus teruji.

## Instruksi agent

Buat 5 agent di OpenBot dari `agents/*.md`, lalu tempel blok "Tempel ke instruksi agent" tiap file ke instruksi agent itu, dengan `<DATA>` diganti path catatan kerja.

## Jadwal

OpenBot Workflows: trigger jadwal (cron) memicu node agent dengan pesan workflow. Satu OpenBot Workflows per workflow (WF1, WF2, WF3), dinamai `<instance> WF1` dan seterusnya. Node di `workflows/*.md` ditulis generik; petakan satu per satu ke node OpenBot Workflows.

## Gate

Node approval OpenBot Workflows mengirim kartu ke Telegram dan meneruskan run hanya setelah owner menekan Approve; Deny menghentikan run. Agent yang dijalankan tepat setelah node approval G1 atau G2 mencatat approval itu (aturan di `crew/CREW.md` "Gate"). Gate lewat chat tidak dipakai di sini.
- Jika node approval bisa menyetujui per `<id>`, pakai per `<id>`; jika tidak, satu kartu mencakup seluruh run.

## Secret

Kunci disimpan di OpenBot Vault, satu form kunci per agent: `POSTING_API_KEY` (mis. dinamai `TEBAR_API_KEY`) dan `VOICE_API_KEY` (mis. dinamai `ELEVENLABS_API_KEY`). Ambil path file kunci dengan `openbot.list_api_keys`, lalu muat ke variabel di perintah yang sama dengan pemanggilan API, tanpa mencetaknya:

```
POSTING_API_KEY="$(cat <path TEBAR_API_KEY>)"
VOICE_API_KEY="$(cat <path ELEVENLABS_API_KEY>)"
```

## Skill

Pasang lewat Settings → Skills → Local skills, lalu hubungkan ke agent sesuai tabel di `SETUP.md` langkah 4.

Browser bawaan (`openbot_browser`) dipakai Video Director untuk referensi Pinterest; sesi login Pinterest owner tersimpan di browser itu.

## Status

status: teruji

Owner sudah menjalankan trigger jadwal dan node approval OpenBot Workflows.

## Batasan diketahui

- Lisensi: OpenBot memakai PolyForm Noncommercial; akun yang dimonetisasi butuh lisensi komersial.
- Upload Drive dari VPS: `GOOGLEDRIVE_UPLOAD_FILE` menolak file lokal; pakai upload resumable (`crew/CREW.md` "Penyimpanan media").
- Kanvas tanpa node kondisi: biarkan node 4 di `workflows/2-publish.md` jalan dengan kartu kosong lalu Deny.
