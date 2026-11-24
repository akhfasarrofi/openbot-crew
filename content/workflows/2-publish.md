# WF2 Publikasi (harian)

Video final → caption → gate G2 → jadwal lewat posting tool. Video masuk di luar workflow: owner mengirim `final.mp4` atau link ke Publisher di chat Telegram (INTAKE memindahkannya ke Drive), atau menaruhnya langsung di folder Drive `produksi/<id>/` (FIND menemukannya).

| # | node | konfigurasi |
|---|---|---|
| 1 | Trigger: jadwal | setiap hari 15:00 |
| 2 | Agent: Publisher | pesan: `Jalankan CONFIRM, lalu FIND.` |
| 2b | Agent: Analyst | pesan: `Jalankan STUCK.` (memberi tahu owner hanya jika ada konten macet) |
| 3 | Kondisi | balasan Publisher di node 2 tidak menyebut <id> berstatus `captioned` → akhiri run. |
| 4 | Approval: G2 | tampilkan caption dan waktu rencana dari Publisher. Approve → node 5. Deny → node 6. |
| 5 | Agent: Publisher | pesan: `G2 disetujui untuk <ids>. Jalankan SCHEDULE.` |
| 6 | Agent: Publisher | pesan: `Owner menolak <ids> di G2 dengan alasan: <catatan deny>. Tulis rejected ke STATUS dan REJECTION.md (baris pertama gate: G2, lalu alasannya), lalu commit.` |

Catatan:
- Jam 15:00 memberi waktu untuk approve sebelum slot 19:00. Approve setelah slot lewat mendapat slot berikutnya (dihitung FIND).
- Jika kanvas tidak punya node kondisi, biarkan node 4 jalan dengan kartu kosong lalu Deny.
