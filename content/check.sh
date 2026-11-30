#!/usr/bin/env bash
# Cek konsistensi domain content. Jalankan: bash check.sh (dari content/ atau mana saja).
# Tiap aturan = satu fungsi; tambah aturan baru ke daftar RULES di bawah.
cd "$(dirname "$0")" || exit 1
fail=0
# Dokumen crew = semua .md kecuali glossary dan ADR.
docs() { find . -name '*.md' -not -name GLOSSARY.md -not -path './docs/adr/*' | sort; }
# Nama baku yang memuat istilah terlarang (bukan arti "owner").
ALLOW='Business atau Creator|Business or Creator|video-ad-creator'

# Aturan 1: istilah di baris _Avoid_ glossary tidak muncul di dokumen crew.
# Hanya entri di ENTRIES yang dicek; tiket berikutnya menambah entri.
ENTRIES=("Owner" "Profil niche")
rule_avoid_terms() {
  local entry terms term f hit
  for entry in "${ENTRIES[@]}"; do
    terms=$(awk -v e="**$entry**:" '$0==e{f=1;next} f&&/^_Avoid_:/{sub(/^_Avoid_: */,"");print;exit}' GLOSSARY.md | tr ',' '\n' | sed 's/^ *//;s/ *$//;s/"//g')
    while IFS= read -r term; do
      [ -z "$term" ] && continue
      for f in $(docs); do
        hit=$(sed -E "s/($ALLOW)//g" "$f" | grep -niwF -- "$term" | head -1)
        if [ -n "$hit" ]; then
          echo "FAIL [avoid-terms] $f: istilah \"$term\" (Avoid untuk $entry), baris ${hit%%:*}"
          fail=1
        fi
      done
    done <<< "$terms"
  done
}

# Aturan 2: fitur host "Workflows" selalu ditulis lengkap ("OpenBot Workflows").
rule_host_workflows() {
  local f hit
  for f in $(docs); do
    hit=$(grep -nw 'Workflows' "$f" | grep -v 'OpenBot Workflows' | head -1)
    if [ -n "$hit" ]; then
      echo "FAIL [host-workflows] $f: tulis \"OpenBot Workflows\", baris ${hit%%:*}"
      fail=1
    fi
  done
}

# Aturan 3: tiap saklar modul opsional ada di NICHE.md (aktif|nonaktif) dan dirujuk Video Director, WF1, dan SETUP.
rule_optional_modules() {
  local m f
  for m in modul_suara modul_maskot modul_referensi; do
    grep -Eq "^- $m: (aktif|nonaktif)( |$)" crew/NICHE.md || { echo "FAIL [optional-modules] crew/NICHE.md: saklar $m tidak ada"; fail=1; }
    for f in agents/3-video-director.md workflows/1-produce.md SETUP.md; do
      grep -q "$m" "$f" || { echo "FAIL [optional-modules] $f: tidak merujuk $m"; fail=1; }
    done
  done
}
# Aturan 4: nama fitur khusus host hanya di folder adapter (hosts/) dan kontrak (HOSTS.md).
HOST_TERMS='OpenBot|node approval|SOUL\.md'
rule_host_terms() {
  local f hit
  for f in $(docs | grep -v -e '^./hosts/' -e '^./HOSTS.md$'); do
    hit=$(grep -niE -- "$HOST_TERMS" "$f" | head -1)
    if [ -n "$hit" ]; then
      echo "FAIL [host-terms] $f: fitur khusus host di luar hosts/ dan HOSTS.md, baris ${hit%%:*}"
      fail=1
    fi
  done
}

# Aturan 5: setiap adapter memuat bagian wajib (HOSTS.md "Bagian wajib adapter") dan baris status.
SECTIONS=("Instruksi agent" "Jadwal" "Gate" "Secret" "Skill" "Status" "Batasan diketahui")
rule_adapter_sections() {
  local f s
  [ -f hosts/openbot.md ] || { echo "FAIL [adapter-sections] hosts/openbot.md tidak ada"; fail=1; }
  for f in hosts/*.md; do
    [ -f "$f" ] || continue
    for s in "${SECTIONS[@]}"; do
      grep -q "^## $s\$" "$f" || { echo "FAIL [adapter-sections] $f: bagian \"## $s\" tidak ada"; fail=1; }
    done
    grep -qE '^status: (teruji|belum diuji)$' "$f" || { echo "FAIL [adapter-sections] $f: baris \"status: teruji\" atau \"status: belum diuji\" tidak ada"; fail=1; }
  done
}

# Aturan 6: hanya OpenBot yang boleh berstatus "teruji".
rule_only_openbot_teruji() {
  local f
  for f in hosts/*.md; do
    [ -f "$f" ] || continue
    [ "$f" = hosts/openbot.md ] && continue
    if grep -qE '^status: teruji$' "$f"; then
      echo "FAIL [only-openbot-teruji] $f: hanya hosts/openbot.md boleh berstatus teruji"
      fail=1
    fi
  done
}

# Aturan 7: adapter Muse berjalan mode ringan (shell tidak terbukti) dan mencatat /loop kedaluwarsa 7 hari.
rule_muse_ringan() {
  local f=hosts/muse.md
  [ -f "$f" ] || { echo "FAIL [muse-ringan] $f tidak ada"; fail=1; return; }
  grep -qi 'mode ringan' "$f" || { echo "FAIL [muse-ringan] $f: tidak menyebut mode ringan"; fail=1; }
  grep -q '/loop' "$f" && grep -q '7 hari' "$f" || { echo "FAIL [muse-ringan] $f: batasan /loop 7 hari tidak ada"; fail=1; }
}

RULES=(rule_avoid_terms rule_host_workflows rule_optional_modules rule_host_terms rule_adapter_sections rule_only_openbot_teruji rule_muse_ringan)
for r in "${RULES[@]}"; do $r; done
if [ $fail = 0 ]; then echo "OK: semua aturan lulus"; else exit 1; fi
