# Adapter GrokBot

Memetakan kemampuan di `HOSTS.md` ke fitur Grok Bot (xAI). Fakta dari dokumentasi resmi `https://docs.x.ai/grok-bot/`; halaman sumber dicatat di tiap bagian. Hal yang tidak ada di docs ditandai "belum terverifikasi" dan diverifikasi agent setup, bukan ditebak.

## Mode

Mode: **penuh dengan batasan.** Dua syarat terverifikasi di docs:
- Jadwal: routine terjadwal ada, dibuat lewat chat dengan bahasa natural ([skills-routines-and-automations](https://docs.x.ai/grok-bot/skills-routines-and-automations.md)).
- Shell: tiap owner punya persistent cloud computer dengan browser, command line, dan filesystem di `/workspace` ([computer-and-apps](https://docs.x.ai/grok-bot/computer-and-apps.md)).

Batasan di bawah (gate, instruksi, git/curl/jq) membuat sebagian langkah tetap manual atau perlu verifikasi. Jika owner tidak punya paket yang memenuhi syarat, atau routine tidak jalan, pakai mode manual (bagian "Jadwal").

## Instruksi agent

- Satu agent = satu Bot. Buat 5 Bot (New Bot) dari `agents/*.md`, satu per agent crew.
- Bot pribadi tidak punya field instruksi atau halaman settings. Instruksi diberikan lewat chat: tempel blok "Tempel ke instruksi agent" tiap file di chat pertama Bot itu, dengan `<DATA>` diganti path catatan kerja. Mengubah perilaku = memberi tahu Bot lewat chat ([bots](https://docs.x.ai/grok-bot/bots.md)).
- Tidak ada impor instruksi dari file dan batas panjang instruksi tidak disebut di docs. Jika blok terlalu panjang untuk satu pesan, agent setup mengirim bertahap. Belum terverifikasi.
- Semua Bot berbagi satu cloud computer, file, sesi browser, dan kredensial CLI. Ini bukan batas keamanan antar agent.
- Catatan kerja di `/workspace`. Apakah Bot bisa membaca repo crew dari `/workspace` sebagai instruksi tetap, dan cara mengunggah repo: belum terverifikasi.
- Git, `curl`, `jq`, `base64` di cloud computer: belum terverifikasi (docs hanya menyebut "command line"). Agent setup mengecek di `SETUP.md` langkah 0.
- Folder `node_modules` dan venv tidak disimpan setelah reset komputer.

## Jadwal

Routine = workflow yang dikirim ke satu Bot + kapan jalan. Dibuat lewat chat, mis. "Every Monday at 14:00, run WF2 ..." dengan pesan workflow dari `workflows/*.md`. Buat satu routine per workflow (WF1, WF2, WF3).

- Jadwal berupa bahasa natural. Sintaks cron tidak ada di docs; jangan tulis cron. Zona waktu: Settings → Bot → Timezone, atur ke zona owner.
- Tombol Test menjalankan routine sekarang; pakai untuk verifikasi.
- Batas docs: 50 routine per Bot, jarak jadwal minimal 5 menit, 300 run per jam total, 20 run terakhir disimpan.
- Routine jalan di cloud: menutup laptop tidak menghentikannya. Bagian "Selalu nyala atau lokal" di `HOSTS.md` tidak berlaku.
- Trigger lain yang ada: email ke alamat Bot, webhook POST dengan `Authorization: Bearer <key>`, event GitHub dan lainnya. Tidak dipakai crew.

**Manual (cadangan, atau jika paket tidak memenuhi syarat):** owner membuka chat Bot yang berperan sebagai pemicu dan mengirim pesan workflow dari `workflows/*.md` ("jalankan WF1") pada jadwal yang diinginkan. Satu pesan per workflow. Hasil muncul di chat Bot.

## Gate

- Grok Bot punya kartu approval di chat: Allow once, Always allow, Deny. Aturan "Ask first" selalu berhenti menunggu ([approvals-security-and-privacy](https://docs.x.ai/grok-bot/approvals-security-and-privacy.md)).
- Kartu approval itu untuk aksi Bot (mis. perintah atau tool), bukan node gate crew. Docs tidak menyebut kartu dengan `<id>` konten. Pemakaian kartu sebagai G1, GS, G1.5, G2 belum terverifikasi.
- Karena itu pakai **gate lewat chat** (`HOSTS.md` "Gate lewat chat"; aturan di `crew/CREW.md` "Gate"): agent mengirim kartu gate sebagai pesan di chat Bot, owner membalas `setuju <id>` atau `tolak <id>: alasan`. Balasan teks sebagai approval tidak didokumentasikan sebagai fitur Grok Bot, jadi ini aturan crew di atas chat biasa. Perlu verifikasi lewat uji.
- Kartu approval dari routine atau background kedaluwarsa sekitar 30 menit dan aksinya tidak jalan. Kartu dari chat tidak kedaluwarsa. Pesan baru menutup kartu yang masih terbuka.
- Email dari routine menunggu sebagai draft sampai owner menekan Send.

## Secret

- Docs menyebut Vault dan Secure Form untuk sign-in, dan kartu secret ber-mask untuk API key. Env var dari file tidak didokumentasikan.
- Pemakaian: berikan `POSTING_API_KEY` dan `VOICE_API_KEY` ke Bot lewat kartu secret ber-mask, bukan di teks chat biasa. Cara agent membacanya sebagai variabel saat perintah `curl` jalan: belum terverifikasi; agent setup memverifikasi dan mencatatnya di `SETUP-CHECKLIST.md`.
- Kredensial CLI dibagi semua Bot di komputer yang sama.
- Kunci tidak dicetak dan tidak masuk git ([secret di `HOSTS.md`](../HOSTS.md)).

## Skill

- Docs tidak menyebut impor `SKILL.md` atau unggah file skill. Skill dibuat lewat chat: "Save the process we just used as a skill called ...", atau minta Bot membuatnya dari instruksi tertulis. Skill paket lewat Connect apps.
- Cara pakai: tempel isi `SKILL.md` marketingskills ke instruksi Bot yang bersangkutan (cadangan di `HOSTS.md`), atau minta Bot menyimpannya sebagai skill. Mana yang lebih baik belum terbukti.
- Konektor: Google Drive dan Google Sheets tersedia di Marketplace atau Connect apps (media dan analitik). Server MCP bisa ditambah lewat URL atau perintah di komputer Bot.
- Browser tersedia di cloud computer. Sesi login (mis. Pinterest) tersimpan di sesi browser bersama; belum terverifikasi untuk referensi Video Director.

## Status

status: belum diuji

Semua isi di atas berasal dari docs; owner belum menjalankan routine atau gate di GrokBot.

## Batasan diketahui

- Paket berlangganan: Grok Bot termasuk di Premium, Super, Ultra (The X Subscription) dan Cursor Pro, Pro+, Ultra, Teams lama. Plus dan Free tidak. SuperGrok, SuperGrok Plus, Heavy, dan X Premium+ lama bisa ditautkan; SuperGrok Lite dan Grok Enterprise tidak. Pemakaian dari pool mingguan; ada trial 7 hari ([faq](https://docs.x.ai/grok-bot/faq.md)). Pool mingguan bisa habis oleh 3 workflow terjadwal.
- Model tidak bisa dipilih.
- Tiap Bot hanya satu tugas computer-use pada satu waktu.
- Jadwal hanya bahasa natural; tanpa cron.
- Kanal: app desktop, app iOS dan Android, X Chat (tag bot), Slack (Bot tim). Telegram dan WhatsApp tidak disebut; notifikasi dan kirim video final ke owner lewat chat Bot. Pengiriman file video ke owner: belum terverifikasi.
- Posting otomatis lewat `curl` bisa terhenti oleh kartu approval. Belum terverifikasi.
- Halaman docs yang belum dibaca: how-grok-bot-works, troubleshooting, chat-and-collaboration.
