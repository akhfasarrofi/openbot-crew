# openbot-crew

Template crew agent untuk host agent seperti [OpenBot](https://openbot.run), Hermes, atau OpenClaw (kemampuan yang dibutuhkan: `content/HOSTS.md`). Satu folder per domain; saat ini: `content/` (content creator: ide → naskah → voice-over → posting → analitik).

**Cara pakai:** berikan repo ini ke AI agent-mu dan katakan "siapkan content crew untukku". Agent akan bertanya dulu (platform, posting tool, voice, niche, content bank), menunjukkan rencana, lalu menyiapkan semuanya setelah kamu setuju.

Untuk AI agent: menyiapkan crew ini untuk seseorang → ikuti `content/SETUP.md` langkah demi langkah.

## Peta peran

Peran dari awesome-openclaw-agents dipetakan ke agent dan mode crew ini. Sumber platform menjadi aturan format per platform di `content/crew/CREW.md`.

| sumber | agent / mode |
|---|---|
| storyboard writer | Video Director (mode storyboard, gate GS) |
| video scripter | Writer (naskah, gate G1) |
| report generator | Analyst (mode PIPELINE) |
| multimedia-content-pipeline | alur WF1: Planner → Writer → Video Director → Publisher |
| social-media | Publisher (WF2) |
| echo | Planner (ide dan content bank) |
| TikTok | Writer dan Video Director: format video vertikal |
| Instagram | Writer dan Video Director: format Reels |
| YouTube | Writer dan Video Director: format Shorts |
| LinkedIn | Video Director: slideshow (carousel dokumen) |
| X | Writer: teks pendek |
