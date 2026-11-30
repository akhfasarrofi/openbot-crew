# Content bank

Planner memilih baris teratas berstatus `idea` (prioritas tertinggi dulu, lalu yang paling lama, lalu urutan tabel). Analyst dan Planner menambah baris. Owner boleh menambah atau mengurutkan ulang baris kapan saja.

- `type`: `evergreen` = bisa diproduksi kapan saja. `news` = slot dengan `[placeholder]`; dipilih hanya jika ada kejadian yang cocok dalam 72 jam terakhir, dan terbit dalam 24–72 jam.
- `script`: naskah siap di repo data (`scripts/<file>.md#<heading>`), atau `-` jika Writer menulis dari brief.
- Nilai status: `idea`, `in-progress`, `done`, `dropped`.
- `platform`: target posting tiap ide, dipisah `+` (mis. `tiktok+linkedin`). Platform yang tidak ada di `PROFILE.md` tidak dipakai.
- Urutan pengerjaan: ide dengan nomor id terkecil yang berstatus `idea`.

| id | idea | series | type | priority | source | script | status | added | platform |
|---|---|---|---|---|---|---|---|---|---|
| idea-01 | <ide yang naskahnya sudah kamu tulis> | <seri> | evergreen | 1 | owner | scripts/<file>.md#<heading> | idea | <YYYY-MM-DD> | tiktok+linkedin |
| idea-02 | <ide satu baris> | <seri> | evergreen | 2 | owner | - | idea | <YYYY-MM-DD> | tiktok |
| idea-03 | <[kejadian] terjadi: artinya buat audiensmu> | <seri> | news | 2 | owner | - | idea | <YYYY-MM-DD> | tiktok+instagram |
