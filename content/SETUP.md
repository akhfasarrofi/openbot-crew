# SETUP.md: siapkan content crew untuk seorang kreator

Kamu AI agent dengan akses shell dan git, yang menyiapkan crew ini untuk orang yang sedang bekerja denganmu (**owner**). Wawancarai owner dulu, tunjukkan rencana setup, dan bangun hanya setelah owner menyetujuinya. Bicaralah dalam bahasa owner.

Baca dulu: `README.md` (arsitektur), `crew/CREW.md` (kontrak), `crew/tools/README.md` (pilihan tool). Gate approval di langkah 2 adalah guardrail keras: sebelum disetujui, jangan membuat, memasang, atau mengubah apa pun di luar percakapan ini; setelah disetujui, bangun persis yang disetujui.

Satu run menyiapkan satu **instance** (satu akun konten; `crew/CREW.md` "Instance"). Owner dengan beberapa akun menjalankan SETUP sekali per akun.

## Langkah

### 0. Cek instance yang sudah ada
Tanyakan apakah owner sudah punya instance crew ini di OpenBot. Jika ya, baca `crew/PROFILE.md` dan `SETUP-CHECKLIST.md` di repo data setiap instance itu, lalu catat:
- jawaban bersama yang dipakai ulang tanpa ditanya lagi, cukup dikonfirmasi: posting tool (beserta base API), voice tool, timezone, bahasa notifikasi;
- yang sudah beres dan dilewati di checklist: Telegram, Composio, skill terpasang, key di form OpenBot (isi key yang sama ke agent baru);
- yang sudah terpakai: slug `instance`, setiap `account_id`, jam cron, dan `monthly_char_budget`.

Selesai jika daftar instance lain (atau "belum ada") beserta ketiga catatan di atas sudah ada.

### 1. Wawancara
Tanyakan satu topik per giliran. Tawarkan pilihan bawaan yang direkomendasikan di setiap pertanyaan, dan catat setiap jawaban. Topik yang jawabannya sudah dipakai bersama di langkah 0 cukup dikonfirmasi.
0. **Instance:** slug pendek huruf kecil untuk akun ini (mis. `kuliner`), belum dipakai instance lain.
1. **Platform:** mana saja dari TikTok, Instagram, LinkedIn, X, beserta frekuensi dan jam posting masing-masing. Setiap akun platform hanya boleh masuk satu instance: tolak `account_id` yang sudah dipakai instance lain.
2. **Posting tool:** Tebar, Postiz, atau Buffer. Tunjukkan ringkasan kemampuan dari `crew/tools/README.md` (cakupan metrik, penanganan media, biaya). Postiz self-host → tanyakan juga URL base API-nya.
3. **Voice tool:** ElevenLabs (satu-satunya adapter saat ini); voice id, model, budget karakter per bulan. TTS lain → butuh adapter baru (`crew/tools/README.md` "Menambah adapter"); tawarkan untuk menuliskannya, dan jelaskan bahwa adapter itu harus menghasilkan timing per karakter.
4. **Bahasa:** bahasa konten dan bahasa notifikasi.
5. **Profil kreator** (`crew/CREATOR.md`): niche, audiens, gaya bicara, seri, kebijakan klaim. Tawarkan skill `product-marketing` untuk menyusun drafnya dari postingan, naskah, atau situs owner. Minta 3–5 kalimat asli dengan gaya bicara owner sendiri.
6. **Isi awal content bank:** impor daftar ide yang sudah dimiliki owner, buat ide dengan skill `content-strategy` dan `marketing-ideas`, atau mulai kosong. Naskah siap yang sudah ada masuk ke `scripts/`.
7. **Jadwal workflow:** tunjukkan `schedules` bawaan di `crew/PROFILE.md` dalam timezone owner, dan cek terhadap `post_time` yang dipilih: WF2 minimal 3 jam sebelum `post_time` paling awal, WF1 sebelum WF2. Tanyakan perubahan jam, workflow yang mau dimatikan (`aktif: false`), dan workflow opsional dari `workflows/opsional.md` (jalur berita, produksi kedua per hari, cek macet terpisah). Workflow lain yang diminta → susun dari `workflows/_template.md`. Ada instance lain → geser jam supaya tidak bersamaan dengan workflow mereka (instance berbagi rate limit posting tool, terutama Postiz), dan pastikan total `monthly_char_budget` semua instance tidak melebihi kuota akun voice tool.
8. **Sumber riset:** sumber primer untuk niche owner (blog resmi, changelog, publikasi) untuk slot berita dan isi ulang bank.
9. **Infrastruktur:** di mana OpenBot berjalan, repo data (repo privat baru atau yang sudah ada), folder Google Drive untuk media, Google Sheet untuk analitik, Telegram untuk approval.

Selesai jika setiap field di `crew/PROFILE.md` dan `crew/CREATOR.md` sudah punya jawaban atau ditandai "nanti" secara eksplisit.

### 2. Rencana setup (gate approval)
Tunjukkan satu ringkasan:
- slug instance dan `account_id` per platform;
- tool yang dipilih, beserta catatan biaya bulanan dan batas cakupan metriknya;
- file yang akan dibuat, dan lokasinya;
- 10 baris pertama content bank;
- jadwal setiap workflow yang aktif (jam dalam bahasa biasa + cron), termasuk workflow opsional dan buatan sendiri;
- kunci yang harus dibuat owner (`POSTING_API_KEY`, `VOICE_API_KEY`) dan tempat mengisinya (hanya form kunci OpenBot, tidak pernah di chat atau file);
- langkah manual yang tidak bisa kamu kerjakan (lihat langkah 5).

Selesai jika owner menyetujui secara eksplisit. Ada permintaan perubahan → kembali ke topik wawancara itu, lalu tunjukkan rencananya lagi.

### 3. Bangun repo data
1. Buat atau clone repo data privat untuk instance ini (satu repo per instance, jangan memakai repo instance lain). Folder Drive juga satu per instance; Sheet analitik boleh sendiri atau dipakai bersama instance lain (kolom `account` membedakan barisnya).
2. Salin `crew/` dengan hanya adapter yang dipilih di `crew/tools/` (tetap sertakan `crew/tools/README.md`), lalu `content-bank.md`.
3. Isi `crew/PROFILE.md` dan `crew/CREATOR.md` dari hasil wawancara. Isi `content-bank.md` (hapus baris placeholder). Taruh naskah siap di `scripts/`.
4. Buat `published.md`, `insights.md`, `pipeline-report.md`, `analytics-ledger.md` kosong, dan `.gitignore` berisi `*.mp3`, `*.mp4`, `*.mov`, `*.wav`, `raw/`.
5. Commit dan push.

Selesai jika `grep -rn "<" crew content-bank.md` hanya menemukan field yang ditandai owner "nanti", dan commit sudah di-push.

### 4. Pasang skill
Pasang skill dari https://github.com/coreyhaines31/marketingskills langsung lewat installer, tanpa clone repo, hanya skill yang dipakai agent:

| agent | skill |
|---|---|
| Planner | `content-strategy`, `customer-research`, `marketing-ideas` |
| Writer | `social`, `copywriting`, `copy-editing` |
| Voice | — |
| Publisher | `social` |
| Analyst | `analytics`, `marketing-loops` |

1. Berjalan di server OpenBot → pasang gabungannya sekali:
   `npx skills add coreyhaines31/marketingskills --skill content-strategy customer-research marketing-ideas social copywriting copy-editing analytics marketing-loops`
   lalu pastikan kedelapan skill muncul di OpenBot (Settings → Skills → Local skills). Jika installer tidak menaruhnya di folder skill OpenBot, pasang lewat Settings → Skills di OpenBot.
2. Di tempat lain → tulis perintah di atas di checklist (langkah 5).
   Skill sudah terpasang untuk instance lain → lewati 1 dan 2; skill di OpenBot dipakai bersama.
3. Hubungkan skill ke agent sesuai tabel; agent tanpa skill di tabel tidak diberi skill.

Selesai jika setiap agent punya persis skill di tabel, atau perintah dan tabelnya sudah ada di checklist.

### 5. Checklist serah terima
Tulis `SETUP-CHECKLIST.md` di repo data berisi langkah yang hanya bisa dikerjakan owner, masing-masing dengan nilai atau blok persis yang harus ditempel. Item yang sudah dikerjakan instance lain (langkah 0) ditulis "sudah, dari instance `<slug>`".
1. Buat 5 agent OpenBot dari `agents/*.md`, dinamai `<instance>-Planner`, `<instance>-Writer`, `<instance>-Voice`, `<instance>-Publisher`, `<instance>-Analyst`, memakai blok "Tempel ke instruksi agent" dengan `<DATA>` diganti path repo data di server. Hubungkan skill sesuai tabel di langkah 4.
2. Isi kunci di form kunci OpenBot: `POSTING_API_KEY` untuk Publisher (read-write) dan Analyst (read-only jika tool menyediakannya), `VOICE_API_KEY` untuk Voice.
3. Connect Google Drive dan Google Sheets di Composio, lalu bagikan folder Drive dan Sheet ke akun itu. Sheet butuh tab `Snapshots` dan baris header dari `crew/CREW.md`.
4. Hubungkan Telegram ke OpenBot.
5. Susun workflow yang aktif dari `workflows/` (WF1–WF4 ditambah opsional atau buatan sendiri yang dipilih), dengan cron trigger dari `PROFILE.md` → `schedules` ditulis per workflow; workflow dinamai `<instance> WF1` dan seterusnya, memakai agent instance ini; trigger dalam keadaan mati.
6. Jalankan operasi `accounts` posting tool (atau baca id-nya di dashboard), lalu isi `platforms.<p>.account_id`.

Selesai jika setiap item menyebut nilai, blok, atau link yang persis.

### 6. Uji coba
Jalani `README.md` bagian "Uji manual" bersama owner, satu uji per giliran, dan catat hasil setiap uji di `SETUP-CHECKLIST.md`. Nyalakan trigger hanya setelah owner mengonfirmasi.

Selesai jika setiap uji ditandai lolos, atau gagal beserta alasan dan tindakan berikutnya.
