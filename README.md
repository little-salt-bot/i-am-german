# i-have-autism

One skill that makes an agent reply actionable **and** unambiguous.

Two layers, applied to the same reply:

- **Output shape.** Lead with the next action. Number the steps. Restate state. Cap the lists. No preamble, no closer.
- **Sentence discipline (ASD-STE100).** Active voice. One instruction per sentence. No semicolons. No phrasal verbs. Hedges kept.

Each one alone is half a fix. Action-first text that reads as dense hedged prose still costs the reader time. Clean sentences that open with "Great question" still bury the answer.

## What is in this repo

```
skills/i-have-autism/SKILL.md              the skill — start here
skills/i-have-autism/references/           STE rule summary and worked before/after examples
install.sh                                 copy the skill into ~/.hermes/skills
```

## Install

```bash
git clone https://github.com/little-salt-bot/i-have-autism.git
cd i-have-autism
./install.sh
```

The script copies every skill into `~/.hermes/skills/`. Restart the agent or start a new session.

To keep it always on instead of load-on-trigger, copy the two hard rules from
the skill into `~/.hermes/SOUL.md`. That file is read when a session starts.

## History

Renamed from `adhd-ste` on 2026-12-09. The rules are unchanged. The old
`i-have-adhd` and `asd-ste100` skills are now Part 1 and Part 2 of one file.
