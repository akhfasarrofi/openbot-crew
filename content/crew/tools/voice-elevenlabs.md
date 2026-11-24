# Voice adapter: ElevenLabs

- Docs: https://elevenlabs.io/docs/api-reference/text-to-speech/convert-with-timestamps
- Auth: header `xi-api-key: $VOICE_API_KEY`.
- Pengaturan dari `PROFILE.md` `voice:`: `voice_id`, `model_id` (mis. `eleven_multilingual_v2`), `monthly_char_budget`. Tagihan dihitung per karakter teks.
- Tool di VPS: `curl`, `jq`, `base64`.

## synthesize
```bash
T=$(mktemp -d)
curl -sS -X POST "https://api.elevenlabs.io/v1/text-to-speech/<voice_id>/with-timestamps" \
  -H "xi-api-key: $VOICE_API_KEY" -H "Content-Type: application/json" \
  -d "$(jq -n --arg t "$VO" --arg m "<model_id>" '{text:$t, model_id:$m}')" > "$T/resp.json"
jq -r .audio_base64 "$T/resp.json" | base64 -d > "$T/vo.mp3"
jq .alignment "$T/resp.json" > produksi/<id>/timestamps.json
```
Output: `$T/vo.mp3` dan `timestamps.json` yang sudah sesuai bentuk kontrak (`alignment` = karakter dari teks asli; `normalized_alignment` tidak dipakai). Respons selain 200 mengembalikan JSON berisi pesan error.
