# WF3 Analisis (mingguan)

Snapshot analitik lalu laporan kesehatan alur produksi, lalu metrik → satu insight + ide baru. Menutup loop: Planner membaca `insights.md` dan baris bank baru di run berikutnya.

| # | node | konfigurasi |
|---|---|---|
| 1 | Trigger: jadwal | `PROFILE.md` → `schedules.wf3_analisis` (dalam `timezone`) |
| 2 | Agent: Analyst | pesan: `Jalankan SNAPSHOT.` (analitik per video ke tab `Snapshots`) |
| 3 | Agent: Analyst | pesan: `Jalankan PIPELINE, lalu langkahmu untuk 14 hari terakhir.` |

Aturan jadwal: seminggu sekali, setelah minggu sebelumnya penuh (Senin pagi cocok). Snapshot dijalankan lebih dulu supaya laporan memakai data terbaru. Tab `Dashboard` di spreadsheet analitik membaca tab `Snapshots` lewat rumus, jadi tidak perlu diisi manual.

Tanpa gate: Analyst hanya menulis `pipeline-report.md`, `insights.md`, baris `idea` baru, dan baris `Snapshots`. Semuanya tetap melewati G1/G2 sebelum ada yang tayang.
