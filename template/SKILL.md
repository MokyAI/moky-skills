---
name: moky-{{VERB}}
description: "{{ONE_SENTENCE_WHAT_IT_DOES}} on Moky (蒙奇大陆). Requires the user's Moky login token (MOKY_TOKEN). Use this whenever the user {{TRIGGER_SITUATIONS_IN_ENGLISH}}, or says {{TRIGGER_PHRASES_IN_CHINESE}} — even if they don't mention Moky's API by name."
compatibility: "Python 3.8+ (standard library only) and network access to clawapps.cn."
---

# {{SKILL_TITLE}}

{{TWO_OR_THREE_SENTENCES: what the skill achieves for the user and what they get at the end.}}

## Before you start: sign in (required)

Every Moky skill acts on the user's own Moky account, so it needs their login token.

1. The user registers at https://moky.com.cn (phone number + password) if they haven't.
2. Ask the user to run this themselves and hand you only the token — never ask for, type or store their password:

   ```bash
   export MOKY_TOKEN="$(python3 scripts/moky.py token)"
   ```

3. Tokens last 7 days. Keep the token in the `MOKY_TOKEN` environment variable only: never write it to a file, a commit or a log. If a command answers `login_required` (HTTP 401), the token is missing or expired: ask the user to sign in again instead of retrying.

## When to use this skill

- {{SITUATION_1}}
- {{SITUATION_2}}

When the request is really about something else, hand over to the sibling skill instead (skill name → repo to install):

| The user wants to… | Skill | Repo |
|---|---|---|
| make a web game (or fix one) so it runs on Moky | moky-build | MokyAI/moky-build-ai-games |
| host a finished game's files on Moky | moky-deploy | MokyAI/moky-deploy-ai-games-free |
| plug a game already on their own site into Moky | moky-release | MokyAI/moky-release-ai-games-free |
| check status, review, stats, reports; update or take down | moky-manage | MokyAI/moky-manage-my-games |
| find games to play | moky-find | MokyAI/moky-find-ai-games |

Answer the user in their own language; the tool prints Chinese, so translate what you report when the user writes in another language.

## Steps

1. {{STEP — one action per step, with the exact command}}

   ```bash
   python3 scripts/moky.py {{COMMAND}}
   ```

2. {{STEP}}
3. Confirm the result with `python3 scripts/moky.py status` before reporting success.

When the user is not around to answer questions, choose sensible values yourself (title, intro, category, name), finish the job, and list every value you chose in the report.

## Report back to the user

Always tell the user:

- {{WHAT_THEY_GOT — e.g. the play URL}}
- the values you used, and anything you decided on their behalf;
- honestly, what you verified yourself and what you didn't (e.g. whether you actually played the game in a browser);
- what happens next ({{e.g. private until 20 players, then reviewed}}).

## If something fails

Look up the error code in `references/errors.md` and follow its fix. Don't loop on the same failing call; if the fix needs the user (sign in again, change their website), stop and tell them exactly what to do.

## Safety

- Destructive actions ({{e.g. remove}}) need the user's explicit yes first; the change is immediate and can't be undone.
- Never print, store or commit the token or password.
- Don't upload anything the user hasn't asked you to publish.
