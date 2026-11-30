# WF2 Publikasi (harian)

Video final → caption → gate G2 → jadwal lewat posting tool. Video masuk di luar workflow: owner mengirim `final.mp4` atau link ke Publisher di kanal pesan owner (INTAKE memindahkannya ke Drive), atau menaruhnya langsung di folder Drive `produksi/<id>/` (FIND menemukannya).

| # | node | konfigurasi |
|---|---|---|
| 1 | Trigger: jadwal | `PROFILE.md` → `schedules.wf2_publikasi` (dalam `timezone`) |
| 2 | Agent: Publisher | pesan: `Jalankan CONFIRM, lalu FIND.` |
| 2b | Agent: Analyst | pesan: `Jalankan STUCK.` (memberi tahu owner hanya jika ada konten macet) |
| 3 | Kondisi | balasan Publisher di node 2 tidak menyebut <id> berstatus `captioned` → akhiri run. |
| 4 | Approval: G2 | tampilkan 3 pilihan caption + hashtag dan waktu rencana dari Publisher; owner menyebut nomor pilihan. Approve → node 5. Deny → node 6. |
| 5 | Agent: Publisher | pesan: `G2 disetujui untuk <ids> dengan caption pilihan nomor <nomor>. Catat di APPROVAL, lalu jalankan SCHEDULE.` |
| 6 | Agent: Publisher | pesan: `Owner menolak <ids> di G2 dengan alasan: <catatan deny>. Tulis rejected ke STATUS dan REJECTION.md (baris pertama gate: G2, lalu alasannya), lalu commit.` |

Untuk LinkedIn, kartu G2 menampilkan caption LinkedIn, dan media yang dikirim adalah slideshow PDF (carousel), bukan video. Aturan slide ada di CREW.md "Format per platform".

Aturan jadwal: minimal 3 jam sebelum `post_time` paling awal di `PROFILE.md`, supaya ada waktu approve G2 sebelum slot. Approve setelah slot lewat mendapat slot berikutnya (dihitung FIND).

Catatan:
- Jika kanvas tidak punya node kondisi, biarkan node 4 jalan dengan kartu kosong lalu Deny.
- Host tanpa approval bawaan → gate lewat chat (CREW.md "Gate"): node 3–6 hilang, Publisher mengirim kartu dari FIND, dan pesan node 2 menjadi `Jalankan CONFIRM, SCHEDULE untuk captioned yang punya G2 approve di APPROVAL, lalu FIND.`
