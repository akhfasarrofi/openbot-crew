# openbot-crew

Template crew agent untuk host agent seperti [OpenBot](https://openbot.run), Hermes, atau OpenClaw (kemampuan yang dibutuhkan: `content/HOSTS.md`). Satu folder per domain; saat ini: `content/` (content creator: ide → naskah → voice-over → posting → analitik).

**Cara pakai:** berikan repo ini ke AI agent-mu dan katakan "siapkan content crew untukku". Agent akan bertanya dulu (platform, posting tool, voice, niche, content bank), menunjukkan rencana, lalu menyiapkan semuanya setelah kamu setuju.

Untuk AI agent: menyiapkan crew ini untuk seseorang → ikuti `content/SETUP.md` langkah demi langkah.

## Peta peran

Peran dari awesome-openclaw-agents dipetakan ke agent dan mode crew ini. Sumber platform menjadi aturan format per platform di `content/crew/platforms/*.md`.

| sumber | agent / mode |
|---|---|
| storyboard writer | Video Director (mode storyboard, gate GS) |
| video scripter | Writer (naskah, gate G1) |
| report generator | Analyst (mode PIPELINE) |
| multimedia-content-pipeline | bukan agent; inspirasi alur WF1 (Planner → Writer → Video Director) dan `content/SETUP.md` + `content/crew/NICHE.md` (satu brief jadi banyak aset, tanya audiens dan nada dulu) |
| social-media | Planner (kalender), Writer (konten per platform dan gaya), Publisher (jadwal), Analyst (laporan performa; engagement: balas komentar dan mention = mode ENGAGEMENT) |
| echo | Writer (copywriter serba bisa) |
| TikTok | `content/crew/platforms/tiktok.md`: hook dan skrip Writer, caption dan hashtag Publisher, video vertikal Video Director |
| Instagram | `content/crew/platforms/instagram.md`: hook dan skrip Writer, caption dan hashtag Publisher, Reels Video Director |
| YouTube | `content/crew/platforms/youtube.md`: hook dan skrip Writer, judul dan hashtag Publisher, Shorts Video Director |
| LinkedIn | `content/crew/platforms/linkedin.md`: teks Writer, caption dan hashtag Publisher, slideshow (carousel dokumen) Video Director |
| X | `content/crew/platforms/x.md`: teks pendek Writer, caption dan hashtag Publisher |
