# Satu sumber crew dengan adapter per host, gate lewat chat sebagai bawaan

Crew harus jalan di OpenBot, Hermes, OpenClaw, GrokBot, dan Muse, dan tiap host punya cara sendiri untuk memasang agent, jadwal, approval, dan secret. Kami memilih satu sumber kebenaran (`agents/`, `crew/`, `workflows/`) yang ditulis dalam istilah kemampuan, ditambah satu adapter tipis per host di `hosts/<nama>.md`. Kami tidak membuat salinan crew per host, karena salinan pasti melenceng satu sama lain setiap kali aturan crew berubah. Gate memakai balasan chat (`setuju <id>` / `tolak <id>: alasan`) di semua host. Pengecualiannya OpenBot, yang memakai node approval OpenBot Workflows karena sudah teruji di sana. Host lain belum punya mekanisme approval yang terverifikasi.

## Consequences

- Fitur khusus satu host (node approval, nama tool, sintaks cron) hanya boleh muncul di adapter host itu, tidak di `agents/` atau `crew/`.
- Host yang lemah (mis. Muse tanpa shell yang terverifikasi) menjalankan mode ringan yang dijelaskan adapternya. Crew tidak diturunkan ke kemampuan host terlemah.
- Status adapter selain OpenBot tetap "belum diuji" sampai ada yang menjalankannya.
