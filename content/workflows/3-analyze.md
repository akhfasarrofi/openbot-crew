# WF3 Analisis (mingguan)

Laporan kesehatan alur produksi, lalu metrik → satu insight + ide baru. Menutup loop: Planner membaca `insights.md` dan baris bank baru di run berikutnya.

| # | node | konfigurasi |
|---|---|---|
| 1 | Trigger: jadwal | setiap Senin 07:00 |
| 2 | Agent: Analyst | pesan: `Jalankan PIPELINE, lalu langkahmu untuk 14 hari terakhir.` |

Tanpa gate: Analyst hanya menulis `pipeline-report.md`, `insights.md`, dan baris `idea` baru, dan semuanya tetap melewati G1/G2 sebelum ada yang tayang.
