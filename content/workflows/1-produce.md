# WF1 Produksi (3x seminggu: Senin, Rabu, Jumat)

Ide → brief → naskah → gate G1 → referensi Pinterest + storyboard (hyperframes) → gate GS → suara ElevenLabs → pratinjau HTML → gate G1.5 → render. Berakhir dengan aset per platform di Drive (`final.mp4` untuk TikTok/Instagram; `linkedin/slide-*.png` + `slides.pdf` untuk LinkedIn, dibuat dengan hyperframes slideshow); Publisher mengambil alih di WF2.

| # | node | konfigurasi |
|---|---|---|
| 1 | Trigger: jadwal | `PROFILE.md` → `schedules.wf1_produksi` (dalam `timezone`) |
| 2 | Agent: Planner | pesan: `Jalankan langkahmu.` |
| 3 | Agent: Writer | pesan: `Jalankan langkahmu untuk STATUS briefed.` Teruskan balasan Planner sebagai konteks. Durasi 80–100 detik, hook dari kebingungan penonton. |
| 4 | Approval: G1 | tampilkan balasan Writer. Approve → node 5. Deny → node 6. |
| 5 | Agent: Video Director | pesan: `Tulis approved ke STATUS untuk <ids>, lalu jalankan langkah S1 sampai S3 (referensi Pinterest + storyboard; jika brief menargetkan LinkedIn, storyboard juga memuat rencana slideshow). Jangan buat suara.` |
| 5a | Approval: GS | tampilkan pesan storyboard dari Video Director (lampiran `storyboard.html`). Approve → node 5a-ok. Deny dengan catatan → node 5a-fix. |
| 5a-ok | Agent: Video Director | pesan: `GS disetujui untuk <ids>. Tulis storyboard-approved ke STATUS, lalu jalankan langkah 1 sampai 6 (suara, pratinjau video; jika `modul_suara` nonaktif: langkah 4 sampai 6 saja; jika brief menargetkan LinkedIn, juga pratinjau slideshow; jika hanya LinkedIn, tanpa suara).` |
| 5a-fix | Agent: Video Director | pesan: `Owner meminta perbaikan storyboard <ids>: <catatan>. Perbaiki sekali per catatan dan kirim storyboard baru (STATUS tetap storyboarded).` |
| 5b | Approval: G1.5 | tampilkan pesan pratinjau dari Video Director (lampiran `preview.html`). Approve → node 5c. Deny dengan catatan → node 5d. |
| 5c | Agent: Video Director | pesan: `G1.5 disetujui untuk <ids>. Tulis preview-approved ke STATUS, lalu jalankan langkah 7 sampai 9 (render video; jika brief menargetkan LinkedIn, juga ekspor slide PNG + slides.pdf ke Drive).` |
| 5d | Agent: Video Director | pesan: `Owner meminta perbaikan pratinjau <ids>: <catatan>. Perbaiki sekali per catatan dan kirim pratinjau baru (STATUS tetap previewed).` |
| 6 | Agent: Writer | pesan: `Owner menolak <ids> di G1 dengan alasan: <catatan deny>. Tulis rejected ke STATUS dan REJECTION.md (baris pertama gate: G1, lalu alasannya), lalu commit.` |

Modul opsional (`NICHE.md` → `modul_suara`, `modul_maskot`, `modul_referensi`): Video Director membaca saklar di setiap node 5, 5a-ok, 5c. Modul nonaktif dilewati, bukan ditunggu; node dan gate tetap sama.
- `modul_referensi: nonaktif`: node 5 melewati S1, storyboard langsung dari Shot list; kartu GS tanpa referensi.
- `modul_suara: nonaktif`: node 5a-ok melewati langkah 1 sampai 3 (tanpa ElevenLabs, STATUS `voiced` tidak ditulis); pratinjau dibuat dari `storyboard-approved` dan STATUS menjadi `previewed`.
- `modul_maskot: nonaktif`: storyboard, pratinjau, dan render tanpa maskot; nama akun tetap tampil.
- Gate G1, GS, G1.5 dan nilai STATUS lain tidak berubah untuk kombinasi modul apa pun.

Aturan jadwal: jalankan sebelum WF2 di hari yang sama, supaya video yang sudah dirender hari ini bisa masuk produksi caption.

Catatan:
- Jika approval bawaan host bisa menyetujui per item, pakai per <id>; jika tidak, satu kartu mencakup seluruh run, jadi pakai `pieces_per_day: 1` dulu.
- Menjalankan ulang ide yang ditolak: owner mengembalikan baris bank-nya ke `idea` (Planner memilihnya lagi dan membawa alasan REJECTION.md lama ke brief baru).
- Node ditulis generik; petakan ke fitur host lewat `HOSTS.md`. Host tanpa approval bawaan → gate lewat chat (CREW.md "Gate"): node 4–6, 5a, dan 5b–5d hilang. Writer mengirim kartu G1; Video Director dijalankan di awal run untuk setiap `approved` (storyboard), setiap `storyboard-approved` (suara + pratinjau), dan setiap `preview-approved` (render).
- Video Director mengirim pratinjau dengan cara di `PROFILE.md` → `preview_delivery`. MP4 tidak pernah dirender sebelum G1.5, dan suara ElevenLabs tidak pernah dibuat sebelum GS.
