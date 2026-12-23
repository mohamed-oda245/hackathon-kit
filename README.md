# Hack-Nation 8 kit

**What this repo is:** a starter kit for the Hack-Nation Global AI Hackathon 8 (27-28 February 2027), not a project and not a submission. It holds four things, and none of them is a claim about a built product:

- `README.md`: the project README template below, in the order a judge reads it.
- `PLAYBOOK.md`: the 24-hour runbook, with every gate on the clock in Cairo time.
- `make-video.sh` and `captions.example.json`: the 60-second video scaffold and its caption file.
- `api/env-check.js` and `index.html`: the environment check and a landing page that reads the template.

The `<placeholders>` are deliberate. They get filled at kickoff, once the challenge is revealed and there is something real to describe. Until then the page at https://mohamed-oda245.github.io/hackathon-kit/ shows the placeholders on purpose, and nothing on it should be read as a result.

The kit has no tests: it is documents, a caption scaffold and one environment check.

---

## The project README template

Copy everything below into the project repository at kickoff, replace every `<placeholder>`, and keep the section order.

**<One line: what it does, for whom, and the measurable claim. Example: "Triages a village clinic's patients over a free missed call, offline, in the patient's own language.">**

Built in 24 hours for **Hack-Nation Global AI Hackathon 8** (27–28 February 2027), **<challenge name>** challenge, set by **<partner>**.

> Starter template. Replace every `<placeholder>` at kickoff. Keep the section order: this is the order a judge reads in.

| | |
|---|---|
| **Live demo** | <https://...> — opens with no login, no install |
| **Demo video (60s)** | <link> |
| **Tech video (60s)** | <link> |
| **Team video (60s)** | <link> |
| **Team photo** | `./team.jpg` |

## The problem

<Two to four sentences. Who is hurt, how badly, and the number that proves it. Put the source inline: "(WHO, 2025)". No adjectives you cannot measure.>

## What it does

- **<Verb first.>** <One sentence.>
- **<Verb first.>** <One sentence.>
- **<Verb first.>** <One sentence.>

## The one hard thing

<The single technical idea that makes this more than a wrapper. Say what is hard about it, and what you did instead of the obvious thing. This paragraph carries "technical depth" on its own.>

## How it works

```mermaid
flowchart LR
    A[<input>] --> B[<your agent / model>]
    B --> C[<partner API>]
    B --> D[<output the user sees>]
```

| Stage | What happens | Where it lives |
|---|---|---|
| 1 | <...> | `<path/file>` |
| 2 | <...> | `<path/file>` |
| 3 | <...> | `<path/file>` |

## Built against the brief

<One row per line of the partner's challenge brief. This table is the fastest way for a judge to score you.>

| Requirement in the brief | Where it is | Status |
|---|---|---|
| <requirement> | `<path>` | done |
| <requirement> | `<path>` | done |
| <requirement> | — | not done, because <reason> |

## What is real, what is mocked

| Piece | State |
|---|---|
| <model / API call> | real, key in `.env` |
| <data> | <real snapshot from X / synthetic> |
| <integration> | mocked, because <reason> |

<Admitted mocks cost less than discovered ones. Never leave a mock unlabelled.>

## Run it locally

```bash
git clone <repo>
cd <repo>
cp .env.example .env      # add keys
<install command>
<run command>
```

## Team

| Who | Role | What they built |
|---|---|---|
| <name> | <role> | <area> |

## Licence

MIT — see `LICENSE`.
