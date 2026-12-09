# i-am-german

**This skill is `asd-ste100` + `i-have-adhd`.** Part 1 is the output shape. Part 2 is the sentence discipline.

Install the skill, then write replies a reader can act on.

## What is inside

This repo holds one skill. The skill has three parts, in this order.

1. **Part 1: output shape.** Ten rules for the container. Lead with the next action. Number the steps. Restate state every turn. Cap lists at five items. No preamble. No closer.
2. **Part 2: sentence discipline (ASD-STE100).** Rules for the sentences. Use the active voice. Write one instruction per sentence. No semicolons. No phrasal verbs. Keep the hedges. Keep every fact.
3. **Part 3: precedence.** Apply, highest first: safety and destructive-action confirmation, the harness system prompt, Part 2 inside deliverable text, Part 1 around the message.

Part 1 alone gives action-first text that still reads dense. Part 2 alone gives clean sentences that still bury the answer. Each part covers one layer, so run both.

The folder `skills/i-am-german/references/` holds the STE rule summary and worked before-and-after examples.

This README follows the same rules. Short sentences. Active voice. No closer.

## Install

```bash
git clone https://github.com/little-salt-bot/i-am-german.git
cd i-am-german
./install.sh
```

The script copies the skill into `~/.hermes/skills/`. Start a new session after it runs.

### OpenCode

OpenCode loads the skill from the repo's HTTP catalog. Add the raw GitHub base URL to the `skills` array in `~/.config/opencode/opencode.jsonc`:

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "skills": [
    "https://raw.githubusercontent.com/little-salt-bot/i-am-german/main/skills/"
  ]
}
```

The catalog is `skills/index.json`. Do not edit it by hand. After you change the skill, run `node scripts/build-index.mjs` and commit the result. A GitHub Actions check fails when `index.json` is out of date. The `version` field is a content hash, so OpenCode refreshes its cache only when the skill changes.

To use a local checkout, run `./install.sh ~/.config/opencode/skills`.

## Keep it always on

A skill loads only when its description matches the request. To apply the rules to every reply, copy the two hard rules into `~/.hermes/SOUL.md`. The agent reads that file when a session starts. An edit reaches the runtime at the next session.

## Use it

Name the skill in the request: `i-am-german`, or "shape this output", or "STE100 rewrite".

Stop the style with "stop adhd mode" or "normal mode".
