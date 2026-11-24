# SETUP.md: set up the content crew for a creator

You are an AI agent with shell and git access, setting up this crew for the person you are working with (the **owner**). Interview them first, show the setup plan, and build only after they approve it. Speak the owner's language.

Read first: `README.md` (architecture), `crew/CREW.md` (the contract), `crew/tools/README.md` (tool choices). The approval gate in step 2 is a hard guardrail: before it, create, install, or change nothing outside this conversation; after it, build exactly what was approved.

## Steps

### 1. Interview
Ask one topic at a time. Offer a recommended default with each question, and record every answer.
1. **Platforms:** which of TikTok, Instagram, LinkedIn, X, and the posting frequency and time for each.
2. **Posting tool:** Tebar, Postiz, or Buffer. Show the capability summary from `crew/tools/README.md` (metrics coverage, media handling, cost). Postiz self-hosted → also ask for its API base URL.
3. **Voice tool:** ElevenLabs (the only adapter so far); voice id, model, monthly character budget. Another TTS → it needs a new adapter (`crew/tools/README.md` "Adding an adapter"); offer to write it, and say that it needs character timings.
4. **Languages:** language of the content and of the notifications.
5. **Creator profile** (`crew/CREATOR.md`): niche, audience, voice, series, claims policy. Offer the `product-marketing` skill to draft it from their existing posts, scripts, or website. Ask for 3–5 real sentences in their own voice.
6. **Content bank seed:** import their existing idea list, generate ideas with the `content-strategy` and `marketing-ideas` skills, or start empty. Ready scripts they already have go to `scripts/`.
7. **Research sources:** primary sources for their niche (official blogs, changelogs, publications) for news slots and refills.
8. **Infrastructure:** where OpenBot runs, the data repo (new private repo or existing), the Google Drive folder for media, the Google Sheet for analytics, Telegram for approvals.

Done when every field in `crew/PROFILE.md` and `crew/CREATOR.md` has an answer or an explicit "later".

### 2. Setup plan (approval gate)
Show one summary:
- the chosen tools, with their monthly cost notes and metric coverage limits;
- the files you will create, and where;
- the first 10 content bank rows;
- the keys the owner must create (`POSTING_API_KEY`, `VOICE_API_KEY`) and where to put them (OpenBot key form only, never in chat or files);
- the manual steps you cannot do (see step 5).

Done when the owner explicitly approves. A requested change → return to that interview topic, then show the plan again.

### 3. Build the data repo
1. Create or clone the owner's private data repo.
2. Copy `crew/` with only the chosen adapters in `crew/tools/` (keep `crew/tools/README.md`), then `content-bank.md`.
3. Fill `crew/PROFILE.md` and `crew/CREATOR.md` from the interview. Seed `content-bank.md` (remove the placeholder rows). Put ready scripts in `scripts/`.
4. Create empty `published.md`, `insights.md`, `pipeline-report.md`, `analytics-ledger.md`, and `.gitignore` with `*.mp3`, `*.mp4`, `*.mov`, `*.wav`, `raw/`.
5. Commit and push.

Done when `grep -rn "<" crew content-bank.md` matches only fields the owner marked "later", and the commit is pushed.

### 4. Install skills
Skills per agent are listed in the header of each `agents/*.md`. Running on the OpenBot server → clone https://github.com/coreyhaines31/marketingskills and copy those skill folders into OpenBot's local skills folder. Elsewhere → put the exact commands in the checklist (step 5).

Done when every listed skill folder exists on the server, or its command is in the checklist.

### 5. Hand-over checklist
Write `SETUP-CHECKLIST.md` in the data repo with the steps only the owner can do, each with the exact value or block to paste:
1. Create 5 OpenBot agents from `agents/*.md`, using the "Paste into the agent's instructions" blocks with `<DATA>` replaced by the data repo path on the server. Attach the skills.
2. Add keys in OpenBot's key form: `POSTING_API_KEY` for Publisher (read-write) and Analyst (read-only when the tool offers it), `VOICE_API_KEY` for Voice.
3. Connect Google Drive and Google Sheets in Composio, then share the Drive folder and the Sheet with that account. The Sheet needs the `Snapshots` tab and header row from `crew/CREW.md`.
4. Connect Telegram to OpenBot.
5. Build the 4 workflows from `workflows/`, triggers off.
6. Run the posting tool's `accounts` operation (or read the ids in its dashboard), then fill `platforms.<p>.account_id`.

Done when every item names the exact value, block, or link.

### 6. Test run
Walk through `README.md` "Uji manual" with the owner, one test at a time, and record the result of each in `SETUP-CHECKLIST.md`. Turn on triggers only after the owner confirms.

Done when every test is marked passed, or failed with the reason and the next action.
