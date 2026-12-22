# Hack-Nation 8 — 24-hour runbook

Event: **Sat 27 Feb 2027, 19:00 Cairo** (global kickoff livestream, 12:00 ET) to **Sun 28 Feb, 16:00 Cairo** (submission deadline, 09:00 ET). Finalist pitches and awards: **Sat 6 Mar, 19:00–20:00 Cairo**.

Times below are Cairo (EET, UTC+2). Every time is a gate: if a gate slips, cut scope, never the submission.

## The rules that shape the build

- One project, one **official challenge**, one builder. The challenge is revealed at kickoff; the one on your last submission before the deadline is the one that counts.
- Submission: **three videos of up to 60 s each** (Demo, Tech, Team; MP4 or MOV, H.264), a **live demo link judges can open**, a **public GitHub repo**, a **team photo**.
- Judged on creativity, technical depth and communication, from those four things.
- Save is not submit. The page must say "Your project is submitted".

## Before the event

| Date | Do |
|---|---|
| **10 Jan** | Partners and challenges announced. Read every challenge brief. Note each partner's API, free credits, and what "done" looks like in their words. |
| **10–31 Jan** | Claim every partner credit that is first-come (they run out). Test each API once with a real call, so kickoff is not your first request. |
| **1–24 Feb** | Rehearse the parts that do not depend on the challenge: repo from this template, Pages deploy, one video through `make-video.sh`, the demo-page skeleton. Nothing built for a challenge in advance. |
| **25–26 Feb** | Dry run: 30 minutes, timer on. Template → repo → live URL → one 60 s video. If any step takes more than 5 minutes, fix that step now. |
| **26 Feb, 22:00** | Sleep. The 24 hours start at 19:00 tomorrow and you will not get another chance to. |

## Kickoff: the first 60 minutes

| Clock | Action |
|---|---|
| T+0 (19:00) | Watch the livestream to the end. Write down every challenge, verbatim, and who set it. |
| T+0:10 | Score each challenge on three things: can I demo it in 30 seconds, do I have the data, is the partner's API generous. Pick the highest. Write the one-line claim before any code. |
| T+0:15 | New repo from this template. Push the empty skeleton. Enable Pages. **A live URL exists before the product does.** |
| T+0:20 | Claim the partner's credits and put the key in `.env` (never in the repo). One test call. |
| T+0:30 | Write the README's "Built against the brief" table from the partner's own words. This is your spec; it is also your judge's checklist. |
| T+0:45 | Start the smallest thing that shows the claim end to end. Ugly is fine. |

## The 21 hours

| Clock | Gate |
|---|---|
| 19:45–01:00 | Core loop works end to end, even if mocked. Commit every 30 min. |
| 01:00–01:30 | **Draft submission**: three rough 60 s videos from whatever exists. Now a submission exists. |
| 01:30–07:00 | Sleep 4–5 h. A 24-hour event is won in the last six hours, and they require a working brain. |
| 07:00–12:00 | Harden: real data instead of fixtures, the failure path, one measured number for the README. |
| 12:00 | **Feature freeze.** Nothing new after this. |
| 12:00–13:30 | Record the demo video on the live site, fresh run, real screenshots. |
| 13:30–14:30 | Tech video and Team video. |
| 14:30–15:15 | README final: brief table, real-vs-mocked table, numbers. Repo public, licence present, no keys. |
| 15:15–15:40 | Upload the three videos, paste the live link, **submit**, confirm the page says "Project submitted". |
| 15:40–16:00 | Buffer. Do not spend it adding a feature. |

## The three videos

60 seconds each, 1920×1080, H.264 MP4. Record the screen, then cut captions with `make-video.sh`. Speak if you can: a human voice beats captions for "communication". No music under a voice.

### Demo (60 s) — the product, on the live site

| Time | Shot | Line |
|---|---|---|
| 0–5 | The claim, as a title over the product | "<The claim, in one sentence.>" |
| 5–15 | The problem, over one real number | "<Who is hurt, by how much.>" |
| 15–45 | The core flow, one continuous take, real data, no cuts | "<Narrate what you are clicking and why.>" |
| 45–55 | The hard part, visible: the guardrail, the fallback, the offline path | "<The one thing that makes this not a wrapper.>" |
| 55–60 | Live URL on screen | "<Repo and URL, spoken once.>" |

### Tech (60 s) — the architecture and the decision

| Time | Shot | Line |
|---|---|---|
| 0–10 | Architecture diagram, one screen | "<Input to output in one sentence.>" |
| 10–30 | The hard part in code or in the diagram | "<What was hard, and what you did instead of the obvious thing.>" |
| 30–45 | The failure path | "<What happens when the model is wrong, slow or offline.>" |
| 45–60 | The measurement | "<The number you measured and how.>" |

### Team (60 s) — the people and why this problem

| Time | Shot | Line |
|---|---|---|
| 0–15 | You, on camera, name and role | "<Name. What you built.>" |
| 15–40 | Why this problem, one concrete story | "<The story that made you pick it.>" |
| 40–55 | What is real today and what is next | "<What works now; what you would build with a week.>" |
| 55–60 | Team photo | — |

Solo is allowed (about half of builders start alone) and the Team video is where a solo builder shows the person behind the build: face, voice, one honest line about what you did alone.

## Submission checklist

- [ ] Challenge selected on the project, and it is the one you built for
- [ ] Live demo link opens in a private window, with no login
- [ ] Public repo, README filled, licence present, no keys in history
- [ ] Three videos, each ≤60 s, H.264 MP4, ≤1 GB
- [ ] Team photo uploaded
- [ ] Page says "Project submitted"

## Deploy

Two paths, both proven on this repo:

1. **GitHub Pages** — Settings → Pages → Source: *Deploy from a branch*, `main` / root. `index.html` is live about a minute after the push. No workflow file, no extra account. Use it for anything that runs in the browser.
2. **Vercel** — import the repo, framework preset "Other", output directory `.`. Use it when the demo needs a server-side key. The key lives in Vercel's environment variables, never in the repo.

If the demo needs a key the browser must not see, the demo is on Vercel and the repo's README says so.

## When something breaks

| Symptom | Fix |
|---|---|
| Pages shows 404 | Settings → Pages → Source: Deploy from a branch, `main` / root. Wait 60 s. |
| Video rejected | Re-export H.264 MP4, 1920×1080, yuv420p (`make-video.sh` does this). |
| Live demo asks for a login | Put the demo in demo mode with seeded data. A judge will not sign up. |
| API credits gone | Fall back to the key you tested before the event; say so in the README. |
| Nothing works at 15:00 | Submit what runs. A working 60% beats an unsubmitted 100%. |
