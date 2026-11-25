# WF1 Produksi (harian)

Ide → brief → naskah → gate G1 → voice-over. Berakhir dengan owner memproduksi video.

| # | node | konfigurasi |
|---|---|---|
| 1 | Trigger: jadwal | `PROFILE.md` → `schedules.wf1_produksi` (dalam `timezone`) |
| 2 | Agent: Planner | pesan: `Jalankan langkahmu.` |
| 3 | Agent: Writer | pesan: `Jalankan langkahmu untuk STATUS briefed.` Teruskan balasan Planner sebagai konteks. |
| 4 | Approval: G1 | tampilkan balasan Writer. Approve → node 5. Deny → node 6. |
| 5 | Agent: Voice | pesan: `Tulis approved ke STATUS untuk <ids>, lalu jalankan langkahmu.` |
| 6 | Agent: Writer | pesan: `Owner menolak <ids> di G1 dengan alasan: <catatan deny>. Tulis rejected ke STATUS dan REJECTION.md (baris pertama gate: G1, lalu alasannya), lalu commit.` |

Aturan jadwal: jalankan sebelum WF2 di hari yang sama, supaya naskah yang disetujui hari ini bisa masuk produksi.

Catatan:
- Jika node approval bisa menyetujui per item, pakai per <id>; jika tidak, satu kartu mencakup seluruh run, jadi pakai `pieces_per_day: 1` dulu.
- Menjalankan ulang ide yang ditolak: owner mengembalikan baris bank-nya ke `idea` (Planner memilihnya lagi dan membawa alasan REJECTION.md lama ke brief baru).
- Node ditulis generik (trigger, agent, approval, kondisi); petakan ke fitur host lewat `HOSTS.md`. Host tanpa node approval → gate lewat chat (CREW.md "Gate"): node 4–6 hilang, Writer mengirim kartu, dan Voice dijalankan di awal run untuk setiap `approved`.
