# Content bank

Planner picks the top row with status `idea` (highest priority first, then oldest, then table order). Analyst and Planner append rows. Owner may add or reorder rows anytime.

- `type`: `evergreen` = can be produced anytime. `news` = slot with a `[placeholder]`; picked only when a matching event from the last 72 h is found, and published within 24–72 h.
- `script`: ready script in the data repo (`file#number` = the `## <number>.` heading), or `-` when Writer writes from the brief.
- Status values: `idea`, `in-progress`, `done`, `dropped`.

| id | idea | series | type | priority | source | script | status | added |
|---|---|---|---|---|---|---|---|---|
| intro | Siapa aku dan kenapa akun ini ada (untuk pinned) | Intro | evergreen | 1 | owner | scripts-batch-01.md#00 | idea | 2026-11-24 |
| cek-bug-kritikal | Project kamu kena bug kritikal? Cek dalam 1 menit (`composer audit`, `npm audit`, `pip-audit`, Trivy) | Tech Radar | evergreen | 1 | owner | scripts-batch-01.md#01 | idea | 2026-11-24 |
| skor-cvss | Cara baca skor CVSS: kapan harus panik, kapan santai | Tech Radar | evergreen | 2 | owner | scripts-batch-02.md#05 | idea | 2026-11-24 |
| bug-kritikal-minggu-ini | Bug kritikal [bahasa/framework] minggu ini: kamu kena atau nggak, dan langkah patch-nya | Tech Radar | news | 2 | owner | - | idea | 2026-11-24 |
| rilis-framework | [Framework] rilis versi baru: 3 perubahan yang ngaruh ke kerjaan kamu | Tech Radar | news | 2 | owner | - | idea | 2026-11-24 |
| dependabot-vs-renovate | Dependabot vs Renovate: biar dependency update sendiri | Tech Radar | evergreen | 2 | owner | - | idea | 2026-11-24 |
| supply-chain | Satu library kecil bisa bikin ribuan app rusak (left-pad 2016, backdoor xz 2024) | Tech Radar | evergreen | 2 | owner | - | idea | 2026-11-24 |
| ai-coding-tool | AI coding tool baru minggu ini: Pakai, Tunggu, atau Skip? | Tech Radar | news | 2 | owner | - | idea | 2026-11-24 |
| push-protection | GitHub bisa nahan kamu sebelum push API key (secret scanning + push protection) | Tech Radar | evergreen | 3 | owner | - | idea | 2026-11-24 |
| rekap-mingguan | Rekap Tech Radar: 3 berita minggu ini dalam 60 detik (mingguan) | Tech Radar | news | 2 | owner | - | idea | 2026-11-24 |
| log4shell | Log4Shell 2021: bug yang bikin internet panik, dan pelajarannya buat kamu | Tech Radar | evergreen | 3 | owner | - | idea | 2026-11-24 |
| docker-slim | Docker image kamu penuh CVE? Coba image slim atau distroless | Tech Radar | evergreen | 3 | owner | - | idea | 2026-11-24 |
| update-dependency-aman | Cara update dependency tanpa bikin production down (lockfile, changelog, staging) | Tech Radar | evergreen | 3 | owner | - | idea | 2026-11-24 |
| uptime-kuma | Uptime Kuma: monitoring website gratis, self-host, satu command | Repo Minggu Ini | evergreen | 1 | owner | scripts-batch-01.md#02 | idea | 2026-11-24 |
| bruno | Bruno: API client alternatif Postman, koleksinya disimpan di Git | Repo Minggu Ini | evergreen | 2 | owner | - | idea | 2026-11-24 |
| coolify | Coolify: deploy app ala Heroku/Vercel di VPS sendiri | Repo Minggu Ini | evergreen | 2 | owner | - | idea | 2026-11-24 |
| pocketbase | PocketBase: backend lengkap (DB, auth, file) dalam satu file | Repo Minggu Ini | evergreen | 2 | owner | - | idea | 2026-11-24 |
| n8n | n8n: otomasi ala Zapier yang bisa kamu host sendiri | Repo Minggu Ini | evergreen | 2 | owner | - | idea | 2026-11-24 |
| ollama | Ollama: jalanin LLM di laptop sendiri, tanpa API berbayar | Repo Minggu Ini | evergreen | 2 | owner | - | idea | 2026-11-24 |
| lazygit | lazygit: pakai Git di terminal tanpa hafal command | Repo Minggu Ini | evergreen | 3 | owner | - | idea | 2026-11-24 |
| umami | Umami: analytics website tanpa Google Analytics | Repo Minggu Ini | evergreen | 3 | owner | - | idea | 2026-11-24 |
| build-in-public-bot | Seri build in public: aku bikin bot perangkum berita tech pakai n8n + LLM (3-4 part) | Repo Minggu Ini | evergreen | 2 | owner | - | idea | 2026-11-24 |
| float-uang | Simpan uang pakai float: kenapa 0.1 + 0.2 bukan 0.3 | Junior Jangan Gini | evergreen | 1 | owner | scripts-batch-01.md#03 | idea | 2026-11-24 |
| push-env | Nggak sengaja push `.env` ke GitHub: hapus commit itu nggak cukup | Junior Jangan Gini | evergreen | 1 | owner | scripts-batch-01.md#04 | idea | 2026-11-24 |
| stack-trace | Cara baca stack trace: cari baris kode kamu sendiri dulu | Junior Jangan Gini | evergreen | 2 | owner | - | idea | 2026-11-24 |
| nanya-di-grup | Nanya di grup tanpa konteks: template pertanyaan yang pasti dijawab senior | Junior Jangan Gini | evergreen | 2 | owner | - | idea | 2026-11-24 |
| select-star-n-plus-1 | `SELECT *` dan N+1 query: kenapa app lambat begitu datanya banyak | Junior Jangan Gini | evergreen | 2 | owner | - | idea | 2026-11-24 |
| bug-timezone | Bug timezone: simpan waktu dalam UTC, konversi di tampilan | Junior Jangan Gini | evergreen | 3 | owner | - | idea | 2026-11-24 |
| catch-kosong | `catch` kosong: error ditelan, debugging jadi neraka | Junior Jangan Gini | evergreen | 3 | owner | - | idea | 2026-11-24 |
| junior-vs-mid | Junior vs mid: bedanya bukan di skill coding (ownership, estimasi, komunikasi) | Junior Jangan Gini | evergreen | 2 | owner | - | idea | 2026-11-24 |
| roadmap-2027 | Roadmap 2027 buat yang baru masuk tech: yang perlu dipelajari dan yang boleh di-skip | Junior Jangan Gini | evergreen | 2 | owner | - | idea | 2026-11-24 |
