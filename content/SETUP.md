# SETUP.md: siapkan content crew untuk seorang owner

Kamu AI agent dengan akses shell dan git, yang menyiapkan crew ini untuk orang yang sedang bekerja denganmu (**owner**). Wawancarai owner dulu, tunjukkan rencana setup, dan bangun hanya setelah owner menyetujuinya.

Baca dulu: `README.md` (arsitektur), `HOSTS.md` (kontrak kemampuan, alat), `hosts/` (adapter per host), `crew/CREW.md` (kontrak), `crew/tools/README.md` (pilihan tool). Gate approval di langkah 2 adalah guardrail keras: sebelum disetujui, jangan membuat, memasang, atau mengubah apa pun di luar percakapan ini; setelah disetujui, bangun persis yang disetujui.

Satu run menyiapkan satu **instance** (satu akun konten; `crew/CREW.md` "Instance"). Owner dengan beberapa akun menjalankan SETUP sekali per akun.

## Bicara dengan owner

Anggap owner bukan orang teknis, kecuali owner bilang sebaliknya. Bicaralah dalam bahasa owner, dengan kata sehari-hari.
- Dalam pertanyaan dan bagian "Untukmu" di rencana, ganti istilah teknis dengan padanannya: repo/git → "catatan kerja", cron/workflow → "jadwal kerja otomatis", API key → "kode akses", server/VPS → "komputer yang selalu nyala", account_id → "akun yang dipilih".
- Hal teknis yang punya pilihan bawaan aman kamu putuskan sendiri, lalu jelaskan di rencana: lokasi catatan kerja, nama instance (diturunkan dari nama akun), cron (dari jam yang owner sebut), id suara, id akun.
- Langkah yang tidak bisa dikerjakan owner awam diberi label **perlu pembantu teknis**, dan ditulis lengkap supaya orang itu bisa mengerjakannya tanpa bertanya.

## Langkah

### 0. Host, alat, dan instance lain
1. **Host:** tanyakan di aplikasi mana crew akan dijalankan dan apakah komputernya selalu nyala. Pilih adapter yang cocok: ada `hosts/<host>.md` untuk host owner → pakai file itu, baca status dan batasan diketahuinya, dan ikuti pemetaannya. **Host tanpa adapter:** baca docs host, petakan setiap kemampuan di `HOSTS.md` ke fitur host itu tanpa menebak, dan tandai kemampuan wajib yang hilang. Kemampuan wajib yang tidak ada → jelaskan ke owner beserta jalan keluarnya dari `HOSTS.md` (mis. gate lewat chat). Komputer tidak selalu nyala (laptop) → sampaikan risiko di `HOSTS.md` "Selalu nyala atau lokal" dengan kalimat awam, dan minta owner mengonfirmasi sebelum lanjut.
2. **Pembantu teknis:** tanyakan apakah ada orang yang biasa membantu urusan teknis. Catat jawabannya untuk label di checklist.
3. **Alat:** cek alat di `HOSTS.md` "Alat di mesin host" dengan `command -v`, diam-diam: jangan laporkan hasilnya ke owner. Alat yang sudah ada tidak dipasang ulang dan tidak disebut lagi. Catat hanya yang kurang, beserta perintah pemasangannya untuk mesin itu. Bun dihitung kurang hanya jika host tidak punya pemasang skill bawaan. Jangan memasang apa pun di langkah ini.
4. **Instance lain:** tanyakan apakah owner sudah punya instance crew ini di host itu. Jika ya, baca `crew/PROFILE.md` dan `SETUP-CHECKLIST.md` di catatan kerja setiap instance itu, lalu catat:
   - jawaban bersama yang cukup dikonfirmasi: posting tool (beserta base API), voice tool, timezone, bahasa notifikasi;
   - yang sudah beres di checklist: kanal pesan, akses Google, skill terpasang, kode akses (isi kode yang sama ke agent baru);
   - yang sudah terpakai: nama `instance`, setiap `account_id`, jam cron, dan `monthly_char_budget`.

Selesai jika host dan pemetaan kemampuannya, konfirmasi risiko (jika lokal), daftar alat yang kurang, dan daftar instance lain (atau "belum ada") sudah tercatat.

### 1. Wawancara
Tanyakan satu topik per giliran, dengan kata sehari-hari. Tawarkan pilihan bawaan yang direkomendasikan di setiap pertanyaan, dan catat setiap jawaban. Topik yang jawabannya sudah dipakai bersama di langkah 0 cukup dikonfirmasi.
1. **Nama akun:** "Akun ini mau dinamai apa?" Turunkan `instance` (huruf kecil, tanpa spasi) dan pastikan belum dipakai instance lain.
2. **Platform:** mana saja dari TikTok, Instagram, LinkedIn, X, YouTube Shorts, berapa kali seminggu, dan jam berapa posting. LinkedIn dibuat sebagai slideshow carousel tanpa suara. YouTube Shorts memakai `final.mp4` yang sama dengan TikTok; jika owner memilihnya, tanyakan juga "Apakah video ini dibuat untuk anak-anak?" (`made_for_kids`, wajib dijawab owner, tidak ditebak; ganti placeholder `<ya|tidak>` di `PROFILE.md` dengan jawabannya) dan privasi (bawaan `public`), lalu tulis di entri `youtube` di `PROFILE.md`. Cek dulu bahwa posting tool pilihan mendukung YouTube Shorts (`crew/tools/README.md`). Setiap akun platform hanya boleh masuk satu instance: tolak `account_id` yang sudah dipakai instance lain.
3. **Aplikasi posting:** Tebar, Postiz, atau Buffer. Jelaskan bedanya dari `crew/tools/README.md` dengan kata biasa: angka apa saja yang bisa dilaporkan, biaya per bulan, cara mengirim video. Postiz di server sendiri → minta alamatnya ke pembantu teknis.
4. **Modul opsional:** tanyakan tiga hal satu per satu, bawaan "aktif", lalu tulis saklar `modul_suara`, `modul_maskot`, `modul_referensi` di `crew/NICHE.md`. Modul yang owner matikan tidak ditanyai lebih lanjut: tidak ada pertanyaan, secret, atau file terkaitnya.
   - **Suara** (`modul_suara`): "Video mau ada suaranya?" Jika aktif: ElevenLabs (satu-satunya pilihan saat ini). Ajak owner memilih suara dari daftar di akun ElevenLabs-nya; `voice_id`, model, dan budget karakter kamu isi dari pilihan dan paket owner. Jika nonaktif: tanpa suara, `voice_id`, budget, `VOICE_API_KEY`, maupun adapter voice.
   - **Maskot** (`modul_maskot`): "Video mau ada maskotnya?" Jika aktif: minta nama dan file gambar maskot (`branding/`). Jika nonaktif: tidak ada file maskot.
   - **Referensi visual** (`modul_referensi`): "Mau cari referensi visual di Pinterest sebelum storyboard?" Jika aktif: pastikan owner sudah login Pinterest di browser host. Jika nonaktif: storyboard langsung dari shot list.
   Detail suara berikut berlaku hanya jika suara aktif. TTS lain → butuh adapter baru (`crew/tools/README.md` "Menambah adapter"); tawarkan untuk menuliskannya, dan jelaskan bahwa adapter itu harus menghasilkan timing per karakter.
5. **Bahasa:** bahasa konten dan bahasa pesan ke owner.
6. **Profil niche** (`crew/NICHE.md`): topik, siapa penontonnya, gaya bicara, seri konten, klaim yang boleh dan tidak. Tawarkan skill `product-marketing` untuk menyusun drafnya dari postingan, naskah, atau situs owner. Minta 3–5 kalimat asli dengan gaya bicara owner sendiri.
7. **Ide awal:** impor daftar ide yang sudah dimiliki owner, buat ide dengan skill `content-strategy` dan `marketing-ideas`, atau mulai kosong. Naskah siap yang sudah ada masuk ke `scripts/`.
8. **Jadwal:** "Jam berapa biasanya kamu sempat buka HP untuk menyetujui naskah dan caption?" Susun `schedules` di `crew/PROFILE.md` dari jawaban itu dalam timezone owner: WF1 berjalan (bawaan Senin, Rabu, Jumat 10:30; boleh setiap hari) dan sebaiknya selesai sebelum WF2; WF2 (bawaan Senin, Rabu, Jumat 14:00; boleh setiap hari atau jam lain), caption disetujui minimal 3 jam sebelum `post_time` paling awal; WF3 (bawaan Senin 08:30) mencakup snapshot analitik. Tanyakan ke owner jadwal mana yang cocok, lalu tulis di `PROFILE.md`. Tawarkan jadwal tambahan dari `workflows/opsional.md` (ide berita, produksi kedua per hari, cek macet terpisah) dengan kalimat biasa. Permintaan lain → susun dari `workflows/_template.md`. Ada instance lain → geser jam supaya tidak bersamaan dengan mereka (instance berbagi batas pemakaian aplikasi posting, terutama Postiz), dan pastikan total `monthly_char_budget` semua instance tidak melebihi kuota akun voice tool.
9. **Sumber riset:** situs atau akun yang owner percaya untuk topiknya (blog resmi, berita, publikasi). Tawarkan usulan jika owner tidak tahu.
10. **Akun pendukung:** apakah owner punya akun Google (untuk menyimpan video dan tabel angka) dan aplikasi chat yang dipakai untuk menyetujui (mis. Telegram).
11. **Alat:** tanyakan hanya jika langkah 0 mencatat alat yang kurang; jika semuanya ada, lewati topik ini. Sebut jumlah dan gunanya dengan kalimat awam ("perlu memasang 1 alat kecil supaya crew bisa memasang keahliannya"), lalu beri pilihan:
    - "Pasang sekalian di akhir setup" (disarankan);
    - "Nanti saja, tulis di daftar langkah".

Selesai jika setiap field di `crew/PROFILE.md` dan `crew/NICHE.md` sudah punya jawaban, sudah kamu putuskan, atau ditandai "nanti" secara eksplisit.

### 2. Rencana setup (gate approval)
Tunjukkan satu ringkasan dalam dua bagian.

**Untukmu** (kata sehari-hari; bagian ini yang owner setujui):
- nama akun dan platform yang dipakai, dengan jumlah posting per minggu;
- aplikasi posting dan suara (jika suara aktif), modul yang dimatikan, beserta perkiraan biaya per bulan dan angka yang bisa dilaporkan;
- jadwal kerja otomatis dalam jam biasa, termasuk jadwal tambahan;
- 10 ide pertama;
- risiko jika komputernya tidak selalu nyala (dari langkah 0);
- jika ada alat yang kurang: pilihan owner di topik "Alat" (dipasang di akhir setup, atau masuk daftar langkah);
- yang perlu owner siapkan: kode akses dari aplikasi posting dan suara (suara hanya jika aktif), diisi sendiri di tempat secret host, tidak pernah dikirim di chat atau ditulis di file;
- langkah yang perlu pembantu teknis.

**Untuk pembantu teknis:** host dan pemetaannya, perintah pemasangan alat, lokasi catatan kerja, file yang dibuat, cron per workflow, nama secret (`POSTING_API_KEY`, `VOICE_API_KEY` hanya jika suara aktif), dan `account_id`.

Selesai jika owner menyetujui secara eksplisit. Ada permintaan perubahan → kembali ke topik wawancara itu, lalu tunjukkan rencananya lagi.

### 3. Buat catatan kerja
1. Buat repo git lokal di mesin host untuk instance ini (satu per instance, jangan memakai milik instance lain), tanpa remote. Tambahkan remote (mis. GitHub privat) hanya jika owner atau pembantu teknisnya memintanya. Folder Drive juga satu per instance; Sheet analitik boleh sendiri atau dipakai bersama instance lain (kolom `account` membedakan barisnya).
2. Salin `crew/` dengan hanya adapter yang dipilih di `crew/tools/` (tanpa adapter voice jika suara nonaktif) (tetap sertakan `crew/tools/README.md`), lalu `content-bank.md`.
3. Isi `crew/PROFILE.md` dan `crew/NICHE.md` dari hasil wawancara. Isi `content-bank.md` (hapus baris placeholder). Taruh naskah siap di `scripts/`.
4. Buat `published.md`, `insights.md`, `pipeline-report.md`, `analytics-ledger.md` kosong, dan `.gitignore` berisi `*.mp3`, `*.mp4`, `*.mov`, `*.wav`, `raw/`.
5. Commit, lalu push jika ada remote.

Selesai jika `grep -rn "<" crew content-bank.md` hanya menemukan field yang ditandai owner "nanti", dan commit sudah ada.

### 4. Pasang skill
Pasang skill dari https://github.com/coreyhaines31/marketingskills tanpa clone repo, hanya skill yang dipakai agent:

| agent | skill |
|---|---|
| Planner | `content-strategy`, `customer-research`, `marketing-ideas` |
| Writer | `social`, `copywriting`, `copy-editing` |
| Video Director | `video-director` (utama), `huashu-motion`, `explainroo` (lihat catatan di bawah tabel) |
| Writer (slideshow LinkedIn) | `slideshow` / `hyperframes` (lihat catatan di bawah tabel) |
| Publisher | `social` |
| Analyst | `analytics`, `marketing-loops` |

1. Pakai cara pertama yang tersedia:
   - pemasang skill bawaan host (lihat `HOSTS.md`);
   - bun sudah ada → `bunx skills add coreyhaines31/marketingskills --skill content-strategy customer-research marketing-ideas social copywriting copy-editing analytics marketing-loops`;
   - bun belum ada dan owner memilih "pasang sekalian" → tunda langkah ini ke langkah 6, setelah bun terpasang;
   - selain itu → unduh hanya folder `skills/<nama>/` tiap skill dengan `curl` dari raw GitHub ke folder skill host.

   Lalu pastikan semua skill terbaca oleh host.
2. Host tanpa dukungan skill → tempel isi `SKILL.md` tiap skill ke instruksi agent yang memakainya.
3. Skill sudah terpasang untuk instance lain → lewati 1; skill di host dipakai bersama.
4. Hubungkan skill ke agent sesuai tabel; agent tanpa skill di tabel tidak diberi skill.

Catatan: skill Video Director berasal dari repo masing-masing, bukan marketingskills. `hyperframes` dan `slideshow` berasal dari https://github.com/heygen-com/hyperframes (Apache 2.0). Pasang kedua skill itu saja.

**Jangan pasang `hyperframes-cli` tanpa persetujuan owner.** Skill itu meminta izin untuk mengirim catatan pemakaian ke HeyGen, yang bisa terhubung ke akun owner. Jika owner tidak setuju, `hyperframes` dan `slideshow` tetap bisa dipakai. Sumber dan lisensi tiap skill tercantum di README. Pasang lewat pemasang skill host, atau salin folder skill-nya. Cek lisensi tiap repo sebelum dipakai. `explainroo` tidak mendukung bahasa Indonesia, jadi untuk video berbahasa Indonesia gunakan `video-director` dan `huashu-motion`.

Selesai jika setiap agent punya persis skill di tabel, langkahnya sudah ada di checklist, atau ditunda ke langkah 6.

### 5. Checklist serah terima
Tulis `SETUP-CHECKLIST.md` di catatan kerja berisi langkah yang hanya bisa dikerjakan manusia. Setiap item diberi label **bisa sendiri** atau **perlu pembantu teknis**, dan ditulis klik demi klik dengan nilai atau blok persis yang harus ditempel. Langkah khusus host diambil dari pemetaan di langkah 0. Item yang sudah dikerjakan instance lain ditulis "sudah, dari instance `<nama>`".
1. Buat 5 agent di host dari `agents/*.md`, dinamai `<instance>-Planner`, `<instance>-Writer`, `<instance>-VideoDirector`, `<instance>-Publisher`, `<instance>-Analyst`, memakai blok "Tempel ke instruksi agent" dengan `<DATA>` diganti path catatan kerja. Hubungkan skill sesuai tabel di langkah 4.
2. Isi kode akses di tempat secret host: `POSTING_API_KEY` untuk Publisher (read-write) dan Analyst (read-only jika tool menyediakannya), `VOICE_API_KEY` untuk Video Director (lewati jika `modul_suara` nonaktif). Sertakan link halaman tempat owner membuat kode itu di aplikasi posting dan suara.
3. Sambungkan Google Drive dan Google Sheets ke host (Composio atau integrasi Google host), lalu bagikan folder Drive dan Sheet ke akun itu. Sheet butuh tab `Snapshots` dan baris header dari `crew/CREW.md`. Tab `Dashboard` (ringkasan dan chart) bisa dibuat dari template di `crew/CREW.md`. Upload media dari VPS memakai upload resumable (lihat `crew/CREW.md` "Penyimpanan media").
4. Sambungkan kanal pesan owner (mis. Telegram) ke host.
5. Susun jadwal kerja dari `workflows/` (WF1, WF2, dan WF3 sesuai jadwal yang dipilih owner; WF3 mingguan dan mencakup snapshot; tambahan yang dipilih), dengan cron dari `PROFILE.md` → `schedules` ditulis per workflow; dinamai `<instance> WF1` dan seterusnya, memakai agent instance ini; jadwal dalam keadaan mati. Host tanpa approval bawaan → pakai susunan gate lewat chat di catatan tiap workflow.
6. Jalankan operasi `accounts` posting tool (atau baca id-nya di dashboard), lalu isi `platforms.<p>.account_id`.

7. Jika owner memilih "nanti saja" di topik "Alat": perintah pemasangan setiap alat yang kurang.

Selesai jika setiap item punya label dan menyebut nilai, blok, atau link yang persis.

### 6. Pasang alat
Lewati langkah ini jika tidak ada alat yang kurang, atau owner memilih "nanti saja". Selain itu, pasang hanya alat yang kurang, satu per satu, lalu cek versinya:
- bun: `curl -fsSL https://bun.sh/install | bash` (masuk ke folder home, tanpa password admin);
- render Video Director: Node 22, Chromium, FFmpeg, dan Python 3 dengan numpy dan Pillow (paket sistem atau nvm untuk Node);
- alat lain: package manager mesin itu (`brew`, `apt`, `winget`).

Butuh password admin, atau gagal → berhenti di alat itu, dan tulis perintahnya di checklist dengan label **perlu pembantu teknis**. Jangan pernah memasang alat yang tidak ada di rencana. Pemasangan skill yang ditunda dari langkah 4 → jalankan sekarang dengan `bunx`.

Selesai jika setiap alat terpasang dengan versi tercatat, atau sudah masuk checklist, dan skill yang ditunda sudah terpasang.

### 7. Uji coba
Jalani `README.md` bagian "Uji manual" bersama owner, satu uji per giliran, dan catat hasil setiap uji di `SETUP-CHECKLIST.md`. Nyalakan jadwal hanya setelah owner mengonfirmasi.

Selesai jika setiap uji ditandai lolos, atau gagal beserta alasan dan tindakan berikutnya.
