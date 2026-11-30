# Adapter Hermes

Memetakan kemampuan di `HOSTS.md` ke fitur Hermes Agent (Nous Research). Fakta berasal dari dokumentasi resmi, <https://hermes-agent.nousresearch.com/docs>. Mode penuh: jadwal, gate lewat chat, kanal pesan, skill, dan secret tersedia. Syaratnya: daemon gateway hidup.

## Instruksi agent

Satu agent = satu profile Hermes. Profile punya `config.yaml`, `.env`, `SOUL.md`, skill, cron, dan gateway sendiri ([profiles](https://hermes-agent.nousresearch.com/docs/user-guide/profiles)).

1. Buat 5 profile, satu per `agents/*.md`:
   ```
   hermes profile create <instance>-planner --description "Planner"
   ```
   Ulangi untuk writer, video-director, publisher, analyst. Alias `<nama>` menjalankan `hermes -p <nama>`.
2. Tempel blok "Tempel ke instruksi agent" dari `agents/*.md` ke `SOUL.md` profile itu (`~/.hermes/profiles/<nama>/SOUL.md`), dengan `<DATA>` diganti path catatan kerja.
3. Di `config.yaml` tiap profile, isi `terminal.cwd` dengan path absolut catatan kerja. Profile bukan sandbox; `cwd` menentukan file proyek yang terbaca ([context files](https://hermes-agent.nousresearch.com/docs/user-guide/features/context-files)).

`hermes profile create --clone` tidak menyalin cron job dan token bot, jadi buat keduanya per profile.

## Jadwal

Hermes punya cron bawaan ([cron](https://hermes-agent.nousresearch.com/docs/user-guide/features/cron)). Cron 5 field di `crew/PROFILE.md` → `schedules` dipakai langsung sebagai argumen jadwal. Satu cron job per workflow, dinamai `<instance> WF1` dan seterusnya, dibuat dengan profile agent yang menjalankan node pertama:

```
hermes -p <profile> cron create "<schedules.<kunci>.cron>" "<pesan workflow>" --name "<instance> WF1" --timezone <timezone> --deliver telegram:<chat_id>
```

Contoh WF1 bawaan (Senin, Rabu, Jumat 10:30):

```
hermes -p <instance>-planner cron create "30 10 * * 1,3,5" "<pesan node agent dari workflows/1-produce.md>" --name "<instance> WF1" --timezone Asia/Jakarta --deliver telegram:<chat_id>
```

- Pesan = teks pesan pada node agent di `workflows/*.md`. Langkah setelah gate dijalankan oleh balasan owner di chat (bagian Gate), bukan oleh cron.
- Satu cron job memakai satu profile. Node yang dijalankan agent lain dipicu lewat balasan gate atau pesan chat ke profile itu; atau buat cron job tambahan untuk profile itu dengan jam digeser berurutan.
- Jadwal dibuat dalam keadaan mati: `hermes cron pause <nama>` setelah `create`; `hermes cron resume <nama>` hanya setelah owner mengonfirmasi.
- Kelola: `hermes cron list`, `edit <job> --schedule "..."`, `run <job>` (uji manual), `pause`, `resume`, `remove`.
- Entri `schedules` dengan `aktif: false` tidak dibuat.
- Sesi cron tidak boleh membuat cron lain.
- Jadwal berjalan oleh daemon gateway (tick tiap 60 detik). Pasang `hermes gateway install` (systemd, launchd macOS, atau Scheduled Task Windows), atau jalankan `hermes gateway` di foreground. `hermes cron tick` saja tidak menjalankan job agent.

## Gate

Hermes tidak punya node approval untuk gate crew. Pakai gate lewat chat (`HOSTS.md` "Gate lewat chat", `crew/CREW.md` "Gate"): owner membalas `setuju <id>` atau `tolak <id>: alasan` di chat gateway (Telegram, WhatsApp, dll.). Balasan chat biasa masuk sebagai pesan ke agent profile itu.
- `/approve` dan `/deny` Hermes hanya untuk persetujuan perintah berbahaya. Jangan dipakai untuk gate crew.
- Kanal: `hermes gateway setup`, lalu `hermes gateway start|status|stop`. Satu bot token hanya untuk satu profile, jadi tiap profile yang menerima balasan gate butuh bot sendiri.
- Allowlist owner: `TELEGRAM_ALLOWED_USERS` (atau padanan platform lain) atau `GATEWAY_ALLOWED_USERS` di `.env`. Tanpa itu, user tidak dikenal ditolak. Alternatif: `hermes pairing approve <platform> <code>`.
- `--deliver telegram:<chat_id>` mengirim hasil cron ke chat owner. `[SILENT]` di jawaban akhir menahan kirim.

## Secret

Simpan di `.env` profile: `~/.hermes/profiles/<nama>/.env` ([configuration](https://hermes-agent.nousresearch.com/docs/user-guide/configuration)).

```
hermes -p <nama> config set POSTING_API_KEY <nilai>
hermes -p <nama> config set VOICE_API_KEY <nilai>
```

`config set` dengan nama UPPER_SNAKE menulis ke `.env`, bukan `config.yaml`. Agent memuat variabel dari lingkungan profile; jangan mencetak nilainya. Isi hanya profile yang memakai kunci itu: `POSTING_API_KEY` untuk Publisher, `VOICE_API_KEY` untuk Video Director.

## Skill

Pasang skill ke profile agent yang butuh, sesuai tabel `SETUP.md` langkah 4 ([skills](https://hermes-agent.nousresearch.com/docs/user-guide/features/skills)):

```
hermes -p <nama> skills install <id | https://.../SKILL.md> [--name <n>]
```

Lokasi: `~/.hermes/profiles/<nama>/skills/`; folder tambahan lewat `skills.external_dirs` di `config.yaml`. Skill di `<proyek>/.hermes/skills/` atau `<proyek>/.agents/skills/` butuh `hermes skills trust`. Format: `SKILL.md` dengan frontmatter YAML (`name`, `description`). Cron job dapat melampirkan skill dengan `--skill <nama>`. Alternatif: tempel isi `SKILL.md` ke `SOUL.md` agent.

## Status

status: belum diuji

Semua fakta di atas dari dokumentasi resmi; belum ada owner yang menjalankan adapter ini.

## Batasan diketahui

- Jadwal mati saat mesin atau gateway mati. Lihat `HOSTS.md` "Selalu nyala atau lokal".
- Pengiriman file video keluar lewat gateway (mis. `MEDIA:`) tidak didokumentasikan di halaman yang dibaca. Uji sebelum mengandalkannya; cadangan: kirim link Drive.
- Belum jelas apakah `AGENTS.md` subfolder terbaca saat cron job berjalan; karena itu instruksi ditaruh di `SOUL.md` dan `terminal.cwd` diisi.
- Satu cron job = satu profile. Workflow multi-agent memakai gate chat atau job tambahan; belum diuji.
- Sebagian halaman cron dan configuration tidak terbaca penuh; detail kompatibilitas agentskills.io tidak diverifikasi.
- Instalasi Hermes: ikuti <https://hermes-agent.nousresearch.com/docs/getting-started/installation>.
