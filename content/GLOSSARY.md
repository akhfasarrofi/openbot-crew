# Content Crew

Template tim agent yang memproduksi dan menerbitkan konten sosial media untuk satu owner, dan bisa dijalankan di host agent mana pun.

## Language

**Owner**:
Manusia pemilik akun dan keputusan akhir. Satu-satunya yang menyetujui gate.
_Avoid_: Creator, kreator, pengguna, klien, user

**Crew**:
Kumpulan agent dan workflow di folder ini yang bekerja untuk satu owner.
_Avoid_: Tim bot, squad

**Agent**:
Satu peran dengan instruksi sendiri (Planner, Writer, Video Director, Publisher, Analyst).
_Avoid_: Bot, worker

**Mode**:
Kemampuan khusus di dalam satu agent, bukan agent terpisah. Contoh: storyboard (Video Director), video scripter (Writer), laporan dan engagement (Analyst).
_Avoid_: Sub-agent, agent tambahan

**Host**:
Aplikasi yang menjalankan agent crew (OpenBot, Hermes, OpenClaw, Muse, GrokBot, atau lain).
_Avoid_: Platform agent, runtime

**Adapter host**:
Satu file di `hosts/` yang memetakan kemampuan crew ke fitur satu host tertentu.
_Avoid_: Plugin, konfigurasi host

**Platform**:
Jaringan sosial tempat konten tayang (TikTok, Instagram, LinkedIn, X, YouTube).
_Avoid_: Channel, kanal sosial

**Gate**:
Titik di workflow tempat alur berhenti sampai owner menyetujui atau menolak (G1, GS, G1.5, G2).
_Avoid_: Checkpoint, review

**Workflow**:
Urutan langkah agent dan gate yang berjalan menurut jadwal atau dipicu manual (WF1, WF2, WF3), tidak terikat host. Fitur host bernama serupa selalu ditulis lengkap, mis. "OpenBot Workflows".
_Avoid_: Pipeline, otomasi, "workflows" untuk fitur host

**STATUS**:
Tahap satu konten di alur produksi, dicatat per `<id>` dan menentukan agent mana yang bekerja berikutnya.
_Avoid_: State, fase

**Profil niche**:
Dokumen tentang topik, suara, dan gaya konten owner. Disimpan di `crew/NICHE.md`, menggantikan nama lama `CREATOR.md`.
_Avoid_: Creator profile, persona

**Modul opsional**:
Bagian pipeline video yang boleh dimatikan owner lewat saklar `modul_*` di `crew/NICHE.md` (suara, maskot, referensi visual).
_Avoid_: Plugin, fitur tambahan
