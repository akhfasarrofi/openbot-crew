#!/usr/bin/env bash
# Cek konsistensi domain content. Jalankan: bash check.sh (dari content/ atau mana saja).
# Tiap aturan = satu fungsi; tambah aturan baru ke daftar RULES di bawah.
cd "$(dirname "$0")" || exit 1
fail=0
# Dokumen crew = semua .md kecuali glossary dan ADR.
docs() { find . -name '*.md' -not -name GLOSSARY.md -not -path './docs/adr/*' | sort; }
# Nama baku yang memuat istilah terlarang (bukan arti "owner").
ALLOW='Business atau Creator|Business or Creator|video-ad-creator|CREATOR\.md'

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

# Aturan 7: WF4 tidak ada lagi sebagai workflow (snapshot ada di WF3).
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

# Aturan 8: profil bawaan netral, tanpa sumber riset niche owner pertama (keamanan web).
rule_neutral_profile() {
  grep -qiE 'nvd\.nist|cisa\.gov|developer\.mozilla|github\.blog|ycombinator|CVE|vulnerabilit' crew/PROFILE.md \
    && { echo "FAIL [neutral-profile] crew/PROFILE.md: sisa niche owner pertama"; fail=1; }
  grep -q '<sumber riset' crew/PROFILE.md || { echo "FAIL [neutral-profile] crew/PROFILE.md: research_sources bukan placeholder"; fail=1; }
}

# Aturan 9: tabel "Peta peran" di README akar memuat tiap sumber awesome-openclaw-agents (sel pertama sama persis, huruf besar-kecil dihitung) dengan agent tujuannya.
rule_role_map() {
  local row src dst table
  table=$(awk '/^## Peta peran/{f=1;next} /^## /{f=0} f&&/^\|/' ../README.md)
  for row in 'TikTok|platforms/tiktok.md' 'LinkedIn|platforms/linkedin.md' 'LinkedIn|Video Director' 'YouTube|platforms/youtube.md' 'Instagram|platforms/instagram.md' 'X|platforms/x.md' 'echo|Writer' 'multimedia-content-pipeline|bukan agent' 'social-media|Planner' 'social-media|Writer' 'social-media|Publisher' 'social-media|Analyst' 'storyboard writer|Video Director' 'video scripter|Writer' 'report generator|Analyst'; do
    src=${row%%|*}; dst=${row#*|}
    echo "$table" | awk -F'|' -v s="$src" -v d="$dst" '{gsub(/^ +| +$/,"",$2)} $2==s && index($3,d){ok=1} END{exit !ok}' \
      || { echo "FAIL [role-map] ../README.md: tabel Peta peran tidak punya baris \"$src\" → $dst"; fail=1; }
  done
}

# Aturan 10: adapter Muse berjalan mode ringan (shell tidak terbukti) dan mencatat /loop kedaluwarsa 7 hari.
rule_muse_ringan() {
  local f=hosts/muse.md
  [ -f "$f" ] || { echo "FAIL [muse-ringan] $f tidak ada"; fail=1; return; }
  grep -qi 'mode ringan' "$f" || { echo "FAIL [muse-ringan] $f: tidak menyebut mode ringan"; fail=1; }
  grep -q '/loop' "$f" && grep -q '7 hari' "$f" || { echo "FAIL [muse-ringan] $f: batasan /loop 7 hari tidak ada"; fail=1; }
}

# Aturan 11: setiap platform di glossary punya file aturan crew/platforms/<nama>.md.
# Konvensi nama file: kata pertama nama platform, huruf kecil ("YouTube Shorts" → youtube.md).
rule_platform_files() {
  local p
  while IFS= read -r p; do
    [ -z "$p" ] && continue
    [ -f "crew/platforms/$p.md" ] || { echo "FAIL [platform-files] crew/platforms/$p.md tidak ada"; fail=1; }
  done < <(awk '/^\*\*Platform\*\*:/{f=1;next} f&&/\(/{sub(/^[^(]*\(/,"");sub(/\).*/,"");print;exit}' GLOSSARY.md | tr ',' '\n' | awk '{print tolower($1)}')
}

# Aturan 12: PROFILE.md tidak membawa nilai made_for_kids konkret (harus placeholder; owner yang menjawab).
rule_made_for_kids() {
  grep -qE 'made_for_kids: *(true|false|ya|tidak)' crew/PROFILE.md \
    && { echo "FAIL [made-for-kids] crew/PROFILE.md: made_for_kids berisi nilai konkret, harus placeholder"; fail=1; }
  return 0
}

# Aturan 13: adapter yang membuat jadwal lalu mematikannya (pause/disable) menyebut balapan dan menyuruh membuat di luar menit terjadwal.
rule_pause_race() {
  local f
  for f in hosts/*.md; do
    grep -qE 'cron pause|automations disable' "$f" || continue
    grep -q 'di luar menit terjadwal' "$f" || { echo "FAIL [pause-race] $f: create lalu pause tidak atomik, tidak ada peringatan \"di luar menit terjadwal\""; fail=1; }
  done
  return 0
}

# Aturan 14: CREW.md dan Video Director menyebut sumber timing saat modul_suara nonaktif (perkiraan detik per scene) dan membebaskan cek yang bergantung VO.
rule_voiceless_timing() {
  local f
  for f in crew/CREW.md agents/3-video-director.md; do
    grep -q 'perkiraan detik' "$f" && grep -q 'dibebaskan' "$f" || { echo "FAIL [voiceless-timing] $f: sumber timing tanpa suara atau pembebasan cek VO tidak ada"; fail=1; }
  done
  return 0
}

# Aturan 15: CTA dilarang di mana pun; CREW.md memuat aturannya dan setiap baris yang menyebut CTA menolaknya.
rule_no_cta() {
  local f hit
  grep -q 'CTA dilarang' crew/CREW.md || { echo "FAIL [no-cta] crew/CREW.md: aturan \"CTA dilarang\" tidak ada"; fail=1; }
  for f in $(docs); do
    hit=$(grep -nw 'CTA' "$f" | grep -viE 'tanpa|tidak|dilarang' | head -1)
    if [ -n "$hit" ]; then
      echo "FAIL [no-cta] $f: CTA dipakai, bukan dilarang, baris ${hit%%:*}"
      fail=1
    fi
  done
  return 0
}

# Aturan 16: Analyst punya mode ENGAGEMENT dan glossary menyebutnya sebagai mode.
rule_engagement_mode() {
  grep -q 'ENGAGEMENT' agents/5-analyst.md || { echo "FAIL [engagement-mode] agents/5-analyst.md: mode ENGAGEMENT tidak ada"; fail=1; }
  grep -qi 'engagement (Analyst)' GLOSSARY.md || { echo "FAIL [engagement-mode] GLOSSARY.md: Mode tidak menyebut engagement (Analyst)"; fail=1; }
}

RULES=(rule_avoid_terms rule_host_workflows rule_optional_modules rule_host_terms rule_adapter_sections rule_only_openbot_teruji rule_no_wf4 rule_neutral_profile rule_role_map rule_muse_ringan rule_platform_files rule_made_for_kids rule_pause_race rule_voiceless_timing rule_no_cta rule_engagement_mode)
for r in "${RULES[@]}"; do $r; done
if [ $fail = 0 ]; then echo "OK: semua aturan lulus"; else exit 1; fi
