# Template workflow buatan sendiri

Salin file ini ke `workflows/<nama>.md` dan isi tabelnya.

# WF-<nama> (<ritme>)

<Satu kalimat: apa yang dihasilkan workflow ini.>

| # | node | konfigurasi |
|---|---|---|
| 1 | Trigger: jadwal | `PROFILE.md` → `schedules.<kunci>` |
| 2 | Agent: <agent> | pesan: `<perintah dengan mode yang ada>` |

Aturan jadwal: <batasan waktu, mis. harus sebelum/sesudah workflow lain>.

## Aturan

- **Jadwal** selalu di `PROFILE.md` → `schedules`, dengan kunci baru dan komentar jam dalam bahasa biasa.
- **Pesan ke agent** hanya memakai mode yang sudah ada:
  - Planner: langkahnya (boleh dibatasi, mis. hanya baris `news`).
  - Writer: langkahnya untuk STATUS `briefed`.
  - Voice: langkahnya untuk STATUS `approved`.
  - Publisher: INTAKE, FIND, SCHEDULE, CONFIRM.
  - Analyst: langkahnya, PIPELINE, STUCK, SNAPSHOT.
  Butuh perilaku baru → ubah dulu instruksi agentnya di `agents/`, baru buat workflow.
- **Gate:** workflow yang menghasilkan naskah wajib lewat G1; workflow yang membuat posting wajib lewat G2 (guardrail di `crew/CREW.md`).
- **Tidak dobel:** jangan menjadwalkan mode yang sama di dua workflow pada jam yang bertumpuk, karena dua run bisa memproses `<id>` yang sama.
