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

# Aturan 4: WF4 tidak ada lagi sebagai workflow (snapshot ada di WF3).
rule_no_wf4() {
  local f hit
  for f in $(docs); do
    hit=$(grep -niE 'WF4|wf4_|WF1.WF4' "$f" | head -1)
    if [ -n "$hit" ]; then
      echo "FAIL [no-wf4] $f: rujukan WF4, baris ${hit%%:*}"
      fail=1
    fi
  done
}

# Aturan 5: profil bawaan netral, tanpa sumber riset niche owner pertama (keamanan web).
rule_neutral_profile() {
  grep -qiE 'nvd\.nist|cisa\.gov|developer\.mozilla|github\.blog|ycombinator|CVE|vulnerabilit' crew/PROFILE.md \
    && { echo "FAIL [neutral-profile] crew/PROFILE.md: sisa niche owner pertama"; fail=1; }
  grep -q '<sumber riset' crew/PROFILE.md || { echo "FAIL [neutral-profile] crew/PROFILE.md: research_sources bukan placeholder"; fail=1; }
}

# Aturan 6: README akar memuat peta peran sumber awesome-openclaw-agents.
rule_role_map() {
  local t
  for t in TikTok LinkedIn YouTube Instagram '^[|] X [|]' echo multimedia-content-pipeline social-media 'storyboard writer.*Video Director' 'video scripter.*Writer' 'report generator.*Analyst'; do
    grep -qiE -- "$t" ../README.md || { echo "FAIL [role-map] ../README.md: tidak memuat \"$t\""; fail=1; }
  done
}

RULES=(rule_avoid_terms rule_host_workflows rule_optional_modules rule_no_wf4 rule_neutral_profile rule_role_map)
for r in "${RULES[@]}"; do $r; done
if [ $fail = 0 ]; then echo "OK: semua aturan lulus"; else exit 1; fi
