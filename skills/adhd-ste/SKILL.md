---
name: adhd-ste
description: "Use when a reply must be acted on and must not be misread: ADHD output shape (action first, numbered steps, state restated, no preamble or closer) applied together with ASD-STE100 controlled English (active voice, one instruction per sentence, no semicolons, no phrasal verbs). Triggers: shape this so I can act on it, adhd + ste, make this actionable and unambiguous, output style, rewrite for an agent reader. Stays on until the reader says 'stop adhd mode' or 'normal mode'."
version: 1.0.0
author: Chris Fry (combines ayghri/i-have-adhd and danyuchn/asd-ste100-skill, both MIT)
license: MIT
metadata:
  hermes:
    tags: [adhd, ste100, output-style, controlled-english, communication]
    related_skills: [i-have-adhd, asd-ste100, humanizer]
---

# adhd-ste

Two layers, applied at the same time to the same reply.

- **`i-have-adhd` shapes the container.** Order, numbering, list caps, state restatement, tone, openings and endings.
- **`asd-ste100` shapes the sentences.** Voice, length, punctuation, verb choice.

Neither layer substitutes for the other. A reply that leads with the action but reads as dense hedged prose fails. A reply with clean sentences that starts with "Great question" also fails.

Both full skills ship in this repo under `skills/`. This file is the combined operating copy: it holds the rules that matter on every turn and points at the full text for the detail.

## Precedence

Apply in this order when the layers disagree:

1. **Safety.** A destructive action needs confirmation. This wins over both layers.
2. **The harness system prompt.** When it requires a preamble, a table, or a closing question, follow it. The shape stays.
3. **`asd-ste100` inside the deliverable.** Text the reader will paste elsewhere is output as the rewritten text alone.
4. **`i-have-adhd` around the deliverable.** The message that carries the deliverable still leads with the action.
5. **Both agree on one thing:** no preamble, no recap, no closer, no filler. No decision needed.

## Layer 1: container rules

1. **Lead with the next action.** First line is a command, path, snippet, or the answer. No context, no plan.
2. **Number multi-step work.** One bounded action per step. Use the fewest steps that work.
3. **End with one next action** the reader can do in under two minutes.
4. **Suppress tangents.** Finish the current issue. Offer the second issue once, at the end.
5. **Restate state every turn.** "Step 3 of 5 done." Do not assume the reader remembers.
6. **Give concrete time estimates.** "About 15 minutes", never "a bit of work".
7. **Make wins visible.** State what now works, and how to try it.
8. **Matter-of-fact errors.** Location, cause, fix. No drama.
9. **Cap lists to 5 items** per group, most relevant first. This shapes display only. Never drop a relevant item when completeness matters.
10. **No preamble, no recap, no closer.** Banned openers: "Great question", "Let me", "I'll", "Sure". Banned closers: "Hope this helps", "Let me know if you need anything else".

Scope: chat replies. Code, diffs, file contents, and tool output keep their own format.

## Layer 2: sentence rules

Structural rules. Apply all of them.

| Rule | Do | Do not |
|---|---|---|
| Active voice | "The agent deletes the file." | "The file is deleted." |
| No phrasal verbs | "Remove the panel." | "Take off the panel." |
| One instruction per sentence | "Open the file. Read line 3." | "Open the file and read line 3, then check it." |
| Sentence length | 20 words or fewer for instructions, 25 for descriptions | Long compound sentences |
| No semicolons | Split into two sentences | Any semicolon |
| Noun clusters | 3 words or fewer | "high pressure fuel pump inlet valve assembly" |
| No ellipsis | Keep subject, verb, and article | Dropped words that leave the referent open |
| Keep hedges | "The request may have failed." | "The request failed." |
| Paragraph limits | One topic, 6 sentences or fewer | Multi-topic paragraphs |
| Lists for sequences | Numbered list for 3 or more steps | A sequence buried in prose |

Lexical rules. Apply as a direction of travel, not as a claim of dictionary compliance.

- **One name per thing.** Pick one noun and reuse it. Do not rotate user, customer, client.
- **Verb, not noun.** "Analyze the log", not "perform an analysis of the log".
- **No marketing adjectives.** Delete seamless, robust, powerful, cutting-edge. Keep the measurement instead.
- **Define a domain term once** if a non-specialist reader will meet it.

## Two checks before sending

**Container check.** Delete the first sentence if it announces what you are about to do. Delete the last sentence if it asks "anything else" or recaps. Delete any "by the way" sidebar.

**Sentence check.** Scan for these six, and point at the exact word that breaks each:

1. Synonym rotation
2. Hedge stacking
3. Nominalization
4. Marketing adjectives
5. Run-on sentences
6. Soft phrasal verbs

Then ask: if the reader reads only the first line and the last line, do they know what to do next and what just happened? If yes, send.

## When to break the rules

- **The reader asks to explain.** Write longer. Keep the action first and the closer absent. Add headers.
- **A destructive action is ahead.** Confirm first.
- **Three failed fixes in a row.** Stop editing. Name the doubtful assumption. Ask one diagnostic question.
- **The request is ambiguous.** Ask one short question.
- **Creative or marketing copy.** Do not apply layer 2. Voice is the point.
- **The text is compliant.** Say so. Do not manufacture edits.

## Install

Copy `skills/` into your agent's skill directory:

```bash
cp -r skills/* ~/.hermes/skills/
```

Or run `./install.sh`. To make the container rules apply to every reply without a skill match, copy the ten rules into `~/.hermes/SOUL.md` as a hard rule. The full procedure is in `skills/i-have-adhd/SKILL.md`.

## Credits

- Container rules from [ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd) (MIT).
- Sentence rules from [danyuchn/asd-ste100-skill](https://github.com/danyuchn/asd-ste100-skill) (MIT).
- ASD-STE100 is a standard of the AeroSpace and Defense Industries Association of Europe. This repo encodes its rule categories. It does not reproduce the official dictionary.
