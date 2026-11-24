# WF4 Snapshot (berkala)

Analitik per video 24 jam dan 7 hari setelah tayang, ditulis ke Google Sheet owner dan diringkas di Telegram. Mencakup setiap posting di platform yang metriknya dilaporkan posting tool, termasuk posting di luar crew jika adapter mendukung `external_posts`.

| # | node | konfigurasi |
|---|---|---|
| 1 | Trigger: jadwal | `PROFILE.md` → `schedules.wf4_snapshot` (dalam `timezone`) |
| 2 | Agent: Analyst | pesan: `Jalankan SNAPSHOT.` |

Aturan jadwal: jangan lebih sering dari kecepatan update metrik posting tool (lihat adapter); bawaan tiap 6 jam.

Catatan:
- Tiap 6 jam cukup untuk posting tool yang memperbarui metrik per jam sampai harian (lihat adapter). Snapshot bisa masuk sampai 6 jam setelah checkpoint-nya; dengan tool yang update harian, baris `24h` bisa masih berisi angka hari sebelumnya.
- TikTok dan Meta bisa telat melapor sampai 48 jam, jadi baris `24h` bisa lebih rendah dari aslinya; baris `7d` yang bisa dipegang.
- Tanpa gate: Analyst hanya menulis ke sheet, `analytics-ledger.md`, dan Telegram.
