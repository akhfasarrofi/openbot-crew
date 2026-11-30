# NICHE.md: siapa pemilik konten ini

Isi setiap `<...>`. Planner, Writer, dan Publisher membaca file ini sebelum setiap run.

## Positioning
- Niche: <satu baris, mis. "tools AI untuk UMKM Indonesia">
- Janji ke audiens: <apa yang mereka dapat dengan mengikuti akunmu>
- Dikenal karena: <sudut pandang atau pengalaman unik>

## Audiens
- Siapa: <peran, level, negara>
- 3 masalah utama mereka: <...>
- Kata-kata yang mereka pakai untuk masalah itu: <frasa persis dari komentar atau pencarian>

## Gaya bicara
- Nada: <mis. santai, langsung, sedikit lucu>
- Sapaan: <aku/kamu | saya/Anda | I/you>
- Contoh kalimat dengan gayamu sendiri (3–5, disalin dari postingan aslimu):
  1. <...>
  2. <...>
  3. <...>
- Kata dan frasa yang tidak pernah kamu pakai: <...>
- Pelafalan untuk VO (kata → cara dibaca): <mis. "SaaS → sas">

## Seri
| seri | format | contoh judul | porsi output |
|---|---|---|---|
| <nama> | <tutorial / mitos vs fakta / cerita / berita> | <...> | <40%> |

## Modul opsional
Saklar `aktif` atau `nonaktif`. Modul nonaktif dilewati crew: tidak ada langkah, secret, atau file terkait, dan STATUS tidak menunggunya.
- modul_suara: aktif   # nonaktif: tanpa ElevenLabs, tanpa `VOICE_API_KEY`, video tanpa VO
- modul_maskot: aktif   # nonaktif: tanpa maskot di layar; nama akun tetap tampil
- modul_referensi: aktif   # nonaktif: tanpa referensi Pinterest; storyboard langsung dari Shot list

## Maskot dan nama akun
- Maskot (hanya jika `modul_maskot: aktif`): <nama maskot>; aset di `branding/` (lihat `branding/README.md`).
- Nama akun per platform: <lihat `PROFILE.md` → `account_names`>. Nama tidak dibacakan di VO dan tidak ada CTA.

## Kebijakan klaim
- Setiap fakta, angka, atau kutipan butuh URL sumber primer di `script.md`.
- Klaim pengalaman pribadi ("aku sudah coba X") hanya untuk yang tercantum di sini: <daftar hal yang benar-benar pernah kamu lakukan>.
- Topik terlarang: <...>
