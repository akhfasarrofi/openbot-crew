# Adapter OpenClaw

Memetakan kemampuan di `HOSTS.md` ke fitur [OpenClaw](https://docs.openclaw.ai). Mode penuh: multi-agent, cron, skill, dan kanal pesan semua ada. Gateway OpenClaw harus hidup agar jadwal berjalan (lihat `HOSTS.md` "Selalu nyala atau lokal").

## Instruksi agent

Satu agent crew = satu agent OpenClaw dengan workspace sendiri ([multi-agent](https://docs.openclaw.ai/concepts/multi-agent), [workspace](https://docs.openclaw.ai/concepts/agent-workspace)).

1. Buat 5 agent, satu per `agents/*.md`, dinamai `<instance>-Planner` dan seterusnya:
   `openclaw agents add <instance>-Planner --workspace <dir> --non-interactive`
   Tiap agent punya `workspace` dan `agentDir` sendiri; jangan satu `agentDir` untuk dua agent. Workspace bukan sandbox.
2. Tempel blok "Tempel ke instruksi agent" tiap file ke **`AGENTS.md`** di workspace agent itu, dengan `<DATA>` diganti path catatan kerja. `AGENTS.md` memuat aturan operasional dan dimuat tiap sesi. Catatan lingkungan lokal (path, alat) ditaruh di bagian `## Tools` dalam `AGENTS.md`.
3. **`SOUL.md` hanya untuk nada dan batasan** (kepribadian agent, gaya bicara, hal yang tidak boleh). Instruksi operasional tidak masuk `SOUL.md`. Ini mengoreksi pemetaan lama "blok instruksi dijadikan `SOUL.md`".
4. Batas injeksi: default 20.000 karakter per file dan 60.000 total; file lebih besar dipotong. Jika blok instruksi sebuah agent melewati batas itu, ringkas isinya atau pecah sebagian ke skill workspace.
5. Cek: `openclaw agents list --bindings`.

## Jadwal

Satu cron job per workflow (WF1, WF2, WF3), dinamai `<instance> WF1` dan seterusnya, dengan `--agent` agent pertama workflow itu dan pesan workflow sebagai `--message` ([cron jobs](https://docs.openclaw.ai/automation/cron-jobs), [managing jobs](https://docs.openclaw.ai/automation/cron-jobs/managing-jobs)):

```
openclaw automations add --name "<instance> WF1" --cron "30 10 * * 1,3,5" --tz "<timezone owner>" --session isolated --message "<pesan WF1 dari workflows/1-produce.md>" --agent <instance>-Planner --announce --channel telegram --to "<chat id owner>"
```

- Cron diambil dari `crew/PROFILE.md` → `schedules`. Cron 5 field masuk `--cron` dan timezone owner masuk `--tz`. Tanpa `--tz`, OpenClaw memakai timezone mesin Gateway.
- `openclaw cron` adalah alias `openclaw automations`; subcommand `add` beralias `create`.
- Job dan histori disimpan di database SQLite OpenClaw, bukan di file `cron/jobs.json`. Jangan membuat atau mengedit file itu.
- Jadwal mulai mati: jalankan `openclaw automations disable <id>` setelah `add`, lalu `enable <id>` setelah owner mengonfirmasi (`SETUP.md`). `add` dan `disable` dua perintah terpisah, tidak atomik (opsi membuat job dalam keadaan disabled tidak terverifikasi): job aktif sesaat. Buat job di luar menit terjadwalnya, lalu langsung `disable`. Uji satu job dengan `run <id> --wait`. Lihat histori dengan `runs <id>`.
- Menit 0 dengan jam wildcard di-stagger sampai 5 menit; `--exact` mematikannya.
- Day-of-month dan day-of-week bersamaan dihitung OR, bukan AND.
- Satu job memicu satu agent. Langkah agent berikutnya di `workflows/*.md` dipicu job tambahan atau oleh agent itu sendiri (belum diverifikasi, lihat Batasan diketahui).

## Gate

Gate lewat chat (`HOSTS.md` "Gate lewat chat"). OpenClaw tidak dipakai untuk approval bawaan.

- Kanal: Telegram (bawaan, cukup bot token): `openclaw channels add --channel telegram --token <token>`. Alternatif: WhatsApp (QR), Discord, Slack, dan lainnya ([channels](https://docs.openclaw.ai/channels)). Cek: `openclaw channels status --probe`.
- Ikat kanal ke agent dengan `--bind <channel[:accountId]>` atau `bindings[]`, supaya balasan owner sampai ke agent yang menunggu gate.
- Agent mengirim kartu gate ke owner; owner membalas `setuju <id>` atau `tolak <id>: alasan`. Aturan lengkap di `crew/CREW.md` "Gate" dan catatan `workflows/1-produce.md` dan `workflows/2-publish.md`.

## Secret

`POSTING_API_KEY` dan `VOICE_API_KEY` disimpan sebagai environment variable proses Gateway, bukan di git ([secrets](https://docs.openclaw.ai/gateway/secrets)).

- Pilihan terbaik: SecretRef (provider `env`, `file`, `exec`, atau `store`). Atur dengan `openclaw secrets configure`, cek dengan `openclaw secrets audit`, terapkan dengan `openclaw secrets apply`.
- Plaintext di `openclaw.json` atau `.env` bisa dibaca agent; pakai hanya jika SecretRef tidak memungkinkan, dan jangan masukkan ke repo catatan kerja.
- Per skill: `skills.entries.<nama>.env` di `~/.openclaw/openclaw.json`. Nilainya diinjeksi ke proses host, bukan ke sandbox.
- Perintah agent memuat kunci ke variabel di perintah yang sama dengan pemanggilan API, tanpa mencetaknya.
- Path pasti `.env` dan sintaks blok `env` tidak dinyatakan di halaman docs itu; agent setup membaca [SecretRef contract](https://docs.openclaw.ai/gateway/secrets/secretref-contract) sebelum menulis konfigurasi.

## Skill

Skill = folder dengan `SKILL.md` (`name` dan `description` wajib), format AgentSkills ([skills](https://docs.openclaw.ai/tools/skills)).

- Pasang per agent ke `<workspace>/skills` (prioritas tertinggi): `openclaw skills install git:owner/repo@ref` atau `openclaw skills install ./path --as <nama>`. `--global` memasang ke `~/.openclaw/skills` untuk semua agent.
- Urutan prioritas: `<workspace>/skills`, `<workspace>/.agents/skills`, `~/.agents/skills`, `~/.openclaw/skills`, bawaan, `skills.load.extraDirs`.
- Hubungkan ke agent sesuai tabel di `SETUP.md` langkah 4: pasang hanya skill milik agent itu di workspace-nya. Cek dengan `openclaw skills verify`; perbarui dengan `openclaw skills update --all`.
- OpenClaw punya pemasang skill bawaan, jadi bun tidak diperlukan.

## Status

status: belum diuji

Pemetaan berasal dari docs.openclaw.ai; belum dijalankan di OpenClaw asli. Agent setup memverifikasi perintah dengan `--help` dari versi OpenClaw yang terpasang dan tidak menebak.

## Batasan diketahui

- Belum diuji: jadwal, gate lewat chat, dan pengiriman video final belum dijalankan di host asli.
- Gateway harus hidup agar jadwal jalan. Job yang telat saat Gateway menyala dijadwal ulang, tidak diputar ulang langsung (opsi `cron.skipMissedJobs`). Run terputus dicatat gagal; agent-turn berbasis waktu dapat satu retry. `OPENCLAW_SKIP_CRON=1` mematikan run otomatis.
- Batas `AGENTS.md`: 20.000 karakter per file dan 60.000 total; instruksi agent panjang terpotong.
- Belum diverifikasi di docs: arti field ke-6 cron (detik?), cara job memakai workspace agent dari `--agent`, pengiriman file video lewat kanal (halaman delivery belum dibaca), lokasi `.env`, dan cara satu job memicu rantai beberapa agent.
- Workspace bukan sandbox: agent bisa membaca file di luar workspace dan plaintext secret di `openclaw.json`.
