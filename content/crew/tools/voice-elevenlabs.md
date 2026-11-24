# Voice adapter: ElevenLabs

- Docs: https://elevenlabs.io/docs/api-reference/text-to-speech/convert-with-timestamps
- Auth: header `xi-api-key: $VOICE_API_KEY`.
- Settings from `PROFILE.md` `voice:`: `voice_id`, `model_id` (e.g. `eleven_multilingual_v2`), `monthly_char_budget`. Billing is per character of text.
- Tools on the VPS: `curl`, `jq`, `base64`.

## synthesize
```bash
T=$(mktemp -d)
curl -sS -X POST "https://api.elevenlabs.io/v1/text-to-speech/<voice_id>/with-timestamps" \
  -H "xi-api-key: $VOICE_API_KEY" -H "Content-Type: application/json" \
  -d "$(jq -n --arg t "$VO" --arg m "<model_id>" '{text:$t, model_id:$m}')" > "$T/resp.json"
jq -r .audio_base64 "$T/resp.json" | base64 -d > "$T/vo.mp3"
jq .alignment "$T/resp.json" > produksi/<id>/timestamps.json
```
Output: `$T/vo.mp3` and `timestamps.json` already in the contract shape (`alignment` = characters of the original text; `normalized_alignment` is not used). A non-200 response returns JSON with the error message.
