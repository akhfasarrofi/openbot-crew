# Adapter Muse

Memetakan kemampuan di `HOSTS.md` ke Muse (Meta Muse, muse.ai). Muse berjalan dalam **mode ringan**: satu tugas terjadwal per workflow, bukan 5 agent terpisah.

## Mode dan alasan

Mode penuh butuh agent dengan shell dan git. Dokumentasi resmi Meta tidak membuktikan keduanya untuk owner:
- Tiap akun mendapat "dedicated cloud machine ... an isolated linux box with a browser", tetapi akses shell untuk owner tidak disebut. Git di Muse tidak terdokumentasi.
- Tidak ada environment variable atau file env yang bisa diisi owner. Kredensial connector disimpan di VM, dan model tidak melihat token asli.
- Tidak ada API atau CLI untuk membuat jadwal.

Karena shell tidak terbukti, adapter memakai mode ringan. Jika owner kemudian membuktikan shell dan git di Muse, adapter ini diperbarui ke mode penuh.

## Instruksi agent

Muse tidak punya 5 agent terpisah. Satu tugas terjadwal per workflow memuat instruksi peran yang dipakai workflow itu. Crew tetap satu sumber (ADR 0001): jangan menyalin isi `agents/*.md` atau `crew/*` ke dokumen lain. Gabungkan lewat rujukan, dengan langkah ini:

1. Taruh dokumen crew di Google Drive sebagai file yang sama dengan sumbernya (unggah ulang dari sumber, jangan ditulis ulang). `<DATA>` = folder Drive itu.
2. Tulis prompt tugas dari tiga bagian:
   - satu kalimat pembuka: "Jalankan workflow <WF> untuk <instance>, peran berurutan sesuai daftar";
   - daftar peran workflow dengan urutan node di `workflows/<n>-*.md`; tiap peran merujuk `agents/<n>-*.md` dan pesan node-nya (kolom "konfigurasi" di tabel workflow);
   - perintah: "Baca `crew/CREW.md` lebih dulu; file itu menang atas teks ini."
3. Peran per workflow:

| workflow | peran yang digabung, berurutan |
|---|---|
| WF1 | Planner, Writer, lalu Video Director sesuai status (`approved`, `storyboard-approved`, `preview-approved`) |
| WF2 | Publisher (CONFIRM, FIND), Analyst (STUCK), Publisher (SCHEDULE setelah G2) |
| WF3 | Analyst (snapshot, laporan, insight), lalu Planner |

4. Jika Muse membatasi panjang prompt, prompt cukup menyuruh Muse membaca file `agents/<n>-*.md` dan menjalankan blok "Tempel ke instruksi agent" di dalamnya.

Tiap peran tetap satu langkah dengan tanggung jawab sendiri. Tugas gabungan tidak menjalankan langkah yang gate-nya belum disetujui.

## Jadwal

Tugas berulang dibuat lewat percakapan di app Muse. Tab "Upcoming" menampilkannya, dan tugas berulang jalan sampai dibatalkan. Buat tiga tugas: WF1, WF2, WF3, dengan jam dari `PROFILE.md` → `schedules.*`. Sintaks cron atau interval kustom tidak terverifikasi; sebut hari dan jam dalam bahasa biasa.

Muse Code `/loop` tidak dipakai: pekerjaan berulangnya kedaluwarsa otomatis setelah 7 hari (docs Muse Code), jadi tidak cocok untuk jadwal permanen.

## Gate

Gate lewat chat (`crew/CREW.md` "Gate", `HOSTS.md` "Gate lewat chat"): Muse mengirim kartu G1, GS, G1.5, G2 lewat chat atau WhatsApp; owner membalas `setuju <id>` atau `tolak <id>: alasan`. Run berikutnya membaca balasan itu dan mencatat approval.
- Muse punya kartu approval sendiri untuk aksi connector ("nothing publishes, sends, or spends without your approval"). Itu terpisah dari gate crew, yang tetap lewat balasan chat.
- Apakah tugas terjadwal memakai connector tanpa kartu approval tiap run: tidak terverifikasi.

## Secret

Tidak ada tempat env var untuk owner, jadi `POSTING_API_KEY` dan `VOICE_API_KEY` tidak bisa dimuat sebagai variabel. Posting dilakukan manual oleh owner, atau lewat connector Muse. Suara ElevenLabs: tanpa kunci, `modul_suara` dinonaktifkan di `crew/NICHE.md` kecuali owner memasang connector-nya. Jangan menaruh kunci di prompt tugas atau file Drive.

## Skill

Skill Muse berupa instruksi per connector; pembuatan skill sendiri oleh owner tidak terverifikasi. Skill marketingskills tidak dipasang: tempel isi `SKILL.md` yang dibutuhkan ke prompt tugas, atau rujuk filenya di Drive.

## Catatan kerja di Drive

Tanpa git, catatan kerja (`<DATA>`: STATUS, brief, naskah, laporan) disimpan di Google Drive. Google Drive dan Sheets tidak tercantum sebagai connector bawaan di halaman Meta yang terbaca; owner mengecek Settings app Muse, dan jika tidak ada, memakai connector custom. Tanpa riwayat git, aturan kepemilikan file di `crew/CREW.md` dijaga ketat: satu peran menulis satu file.

## Status

status: belum diuji

Pemetaan dari docs resmi Meta dan riset; owner belum menjalankannya di Muse.

Sumber:
- https://about.fb.com/news/2026/09/introducing-muse-small-business/ (approval, ketersediaan)
- https://muse.ai/blog/security-and-safety-for-ai-agents-our-approach-with-muse (cloud machine, kredensial)
- https://www.meta.com/help/artificial-intelligence/1484325780075655/ (tugas terjadwal; isi halaman tidak terbaca, diambil dari ringkasan pencarian)
- https://dev.meta.ai/docs/muse-code/interactive (`/loop`, kedaluwarsa 7 hari)

## Batasan diketahui

- Tanpa git: tidak ada riwayat atau remote; catatan kerja hanya di Drive.
- Tanpa posting otomatis lewat `curl`: posting manual atau lewat connector.
- Muse Code `/loop` tidak dipakai: kedaluwarsa setelah 7 hari.
- Tidak terverifikasi (owner membaca di browser): isi 4 halaman Help Center Meta (tugas terjadwal, skill, approval, connector); shell, git, `curl`, secret env di Muse konsumen; WhatsApp sebagai kanal approval resmi; sintaks jadwal kustom.
- Ketersediaan: US dan Kanada (resmi); gratis untuk kebanyakan pemakaian, ada paket berbayar.
