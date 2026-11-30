# Workflow opsional

Tambahan yang bisa dipasang di samping WF1–WF3. Semuanya hanya memakai mode agent yang sudah ada. Untuk memasang: tambahkan baris jadwal di `PROFILE.md` → `schedules`, lalu susun node-nya di kanvas jadwal host (lihat adapter di `hosts/`).

## WF-berita: jalur berita

Slot `news` di content bank harus terbit dalam 24–72 jam, dan WF1 harian bisa terlambat menangkapnya. Workflow ini mengecek berita lebih sering.

| # | node | konfigurasi |
|---|---|---|
| 1 | Trigger: jadwal | `schedules.wf_berita` (mis. `0 9,13,17 * * *`) |
| 2 | Agent: Planner | pesan: `Jalankan langkahmu hanya untuk baris news.` |
| 3 | Kondisi | Planner tidak menyebut <id> baru → akhiri run. |
| 4–6 | sama dengan WF1 node 3–6 | Writer → Approval G1 → Voice / Deny |

## WF-produksi-2: produksi kedua per hari

Untuk owner yang posting lebih dari sekali sehari. Salin WF1 dengan trigger `schedules.wf1_produksi_2` (mis. `0 12 * * *`). Naikkan juga `per_week` di `PROFILE.md` supaya Publisher punya slot.

## WF-macet: cek macet terpisah

Notifikasi konten macet di jam pilihanmu sendiri, bukan ikut WF2. Pasang ini lalu **hapus node 2b dari WF2** supaya notifikasi tidak dobel.

| # | node | konfigurasi |
|---|---|---|
| 1 | Trigger: jadwal | `schedules.wf_macet` (mis. `0 20 * * *`) |
| 2 | Agent: Analyst | pesan: `Jalankan STUCK.` |
