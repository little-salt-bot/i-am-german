# adhd-ste

One skill that makes an agent reply actionable **and** unambiguous.

Two output disciplines, applied to the same reply:

- **ADHD output shape.** Lead with the next action. Number the steps. Restate state. No preamble, no closer.
- **ASD-STE100 controlled English.** Active voice. One instruction per sentence. No semicolons. No phrasal verbs.

Each one alone is half a fix. Action-first text that reads as dense hedged prose still costs the reader time. Clean sentences that open with "Great question" still bury the answer.

## What is in this repo

```
skills/adhd-ste/SKILL.md        the combined skill — start here
skills/i-have-adhd/SKILL.md     full container-rules skill
skills/asd-ste100/SKILL.md      full sentence-rules skill
skills/asd-ste100/references/   rule summary and worked before/after examples
install.sh                      copy the skills into ~/.hermes/skills
```

## Install

```bash
git clone https://github.com/little-salt-bot/adhd-ste.git
cd adhd-ste
./install.sh
```

The script copies every skill into `~/.hermes/skills/`. Restart the agent or start a new session.

## Use

Load `adhd-ste` when a reply must be acted on. Load `i-have-adhd` or `asd-ste100` alone when you only need one layer.

To apply the container rules to every reply without a skill match, copy the ten rules into `~/.hermes/SOUL.md` as a hard rule. That file is prepended to every system prompt, so the shape applies even in sessions where the skill never loads. The procedure is in `skills/i-have-adhd/SKILL.md`.

Turn the style off with **"stop adhd mode"** or **"normal mode"**.

## Precedence

1. Safety and destructive-action confirmation.
2. The harness system prompt.
3. `asd-ste100` inside a deliverable the reader will paste elsewhere.
4. `i-have-adhd` around that deliverable.

## Example

Bad, no layer applied:

> Great question! I've taken a look, and it seems like there might potentially be an issue with the authentication header — you'll want to make sure it's being passed through properly. Hope this helps!

Both layers applied:

> Add the auth header at `src/auth.ts:42`:
>
> ```ts
> headers: { Authorization: `Bearer ${token}` }
> ```
>
> The request returned 401 because it carried no auth header. Next: run `npm test -- auth.spec.ts`.

## Scope

Chat replies. Code, diffs, file contents, and tool output keep their own format.

Do not apply the sentence rules to creative or marketing copy. Voice is the point there.

## Credits and licence

MIT. See `LICENSE`.

- Container rules adapted from [ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd).
- Sentence rules adapted from [danyuchn/asd-ste100-skill](https://github.com/danyuchn/asd-ste100-skill).
- ASD-STE100 is a standard of the AeroSpace and Defense Industries Association of Europe. This repo encodes its rule categories. It does not reproduce the official ~900-word dictionary, which ASD does not license for redistribution.
