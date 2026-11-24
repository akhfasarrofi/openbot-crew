# WF3 Analisis (mingguan)

Laporan kesehatan alur produksi, lalu metrik → satu insight + ide baru. Menutup loop: Planner membaca `insights.md` dan baris bank baru di run berikutnya.

| # | node | konfigurasi |
|---|---|---|
| 1 | Trigger: jadwal | `PROFILE.md` → `schedules.wf3_analisis` (dalam `timezone`) |
| 2 | Agent: Analyst | pesan: `Jalankan PIPELINE, lalu langkahmu untuk 14 hari terakhir.` |

Aturan jadwal: seminggu sekali, setelah minggu sebelumnya penuh (Senin pagi cocok), karena laporan membandingkan minggu ini dengan minggu lalu.

Tanpa gate: Analyst hanya menulis `pipeline-report.md`, `insights.md`, dan baris `idea` baru, dan semuanya tetap melewati G1/G2 sebelum ada yang tayang.
