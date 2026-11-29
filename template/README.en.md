# moky-{{VERB}}-{{KEYWORDS}} · {{ENGLISH NAME}}

**English** | [中文](README.md)

{{One sentence: what this skill gets done for the user and what they end up with.}}

> **For AI coding agents:** {{when to use this skill and when to use a sibling instead}}. Full steps in [`SKILL.md`](SKILL.md); error codes in [`references/errors.md`](references/errors.md).

## Install

```bash
git clone https://github.com/MokyAI/moky-{{VERB}}-{{KEYWORDS}}.git ~/.claude/skills/moky-{{VERB}}
```

Or install every Moky skill at once: [moky-skills](https://github.com/MokyAI/moky-skills).

## Sign in first (every Moky skill requires it)

1. Register at https://moky.com.cn with a phone number and set a password.
2. Run this yourself to get a token (valid 7 days) and give only the token to your agent — never the password:

```bash
export MOKY_TOKEN="$(python3 scripts/moky.py token)"
```

## Usage

Tell your agent:

- "{{example request 1}}"
- "{{example request 2}}"

Or run it yourself:

```bash
python3 scripts/moky.py {{COMMAND}}
```

## Rules

- {{Platform rules that matter for this skill}}

## The Moky skill family (build → check → publish → grow)

| Repo | What it does |
|---|---|
| [moky-build-ai-games](https://github.com/MokyAI/moky-build-ai-games) | Build: requirements, starter template, pre-flight check |
| [moky-deploy-ai-games-free](https://github.com/MokyAI/moky-deploy-ai-games-free) | Publish: free cloud deploy |
| [moky-release-ai-games-free](https://github.com/MokyAI/moky-release-ai-games-free) | Publish: link a game on your own site, free |
| [moky-manage-my-games](https://github.com/MokyAI/moky-manage-my-games) | Grow: status, review, reports, updates, take-down |
| [moky-find-ai-games](https://github.com/MokyAI/moky-find-ai-games) | Find AI games |
| [moky-skills](https://github.com/MokyAI/moky-skills) | Every skill in one place |

## Terms

By using this you agree to the [Terms](legal/terms.md) and [Privacy Policy](legal/privacy.md) (Chinese).

## Contact

hi@moky.ai
