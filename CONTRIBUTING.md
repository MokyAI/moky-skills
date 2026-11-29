# Building a Moky skill

Every repo in [MokyAI](https://github.com/MokyAI) that ships a skill follows the same framework, so users and agents always know where to look. The framework follows the Agent Skills format used by Claude Code, Codex, Cursor and others, laid out the way Anthropic's skill-creator recommends.

## Start a new skill

```bash
git clone https://github.com/MokyAI/moky-skills.git && cd moky-skills
./new-skill.sh <verb> <repo-keywords>        # e.g. ./new-skill.sh deploy ai-games-free
```

## Layout

```
moky-<verb>-<keywords>/
├── SKILL.md              # for agents: frontmatter (name, description) + instructions. English.
├── README.md             # for people: Chinese (default)
├── README.en.md          # for people: English
├── scripts/moky.py       # synced from moky-cli — never edit here
├── references/           # loaded on demand: errors.md, full API walk-throughs. English.
├── evals/                # test cases in the `claude plugin eval` layout. English.
│   ├── refuses-without-sign-in/
│   └── happy-path/
└── legal/                # terms.md, privacy.md
```

## Rules

1. **Naming.**
   - The repo is `moky-<verb>-<keywords>`: keywords that people search for, plus `-free` while the feature is free.
   - The skill `name` is the short `moky-<verb>`.
   - GitHub topics carry the extra search terms. Always add `ai-games`, `agent-skills`, `claude-code` and `moky`.
2. **Every skill requires the user's login token** (`MOKY_TOKEN`), including read-only ones.
   - The user runs `moky.py token` themselves.
   - The agent never asks for, types or stores the password.
3. **The description is the trigger.** Wrap it in double quotes in the frontmatter, because a `: ` inside an unquoted value breaks YAML.
   - Say what the skill does and when to use it, including the Chinese phrases users actually type.
   - Make it a little pushy ("Use this whenever…").
   - Max 1024 characters, and **no `<` or `>`**, which some agents reject.
4. **Keep SKILL.md short.**
   - Under 500 lines. Explain *why*, not just MUSTs.
   - Move long tables and API walk-throughs to `references/` with a one-line pointer.
5. **Language.**
   - SKILL.md, references, evals, scripts and this guide are English.
   - User-facing READMEs are Chinese by default with an English twin.
6. **Sign-in test.** Every skill keeps the `refuses-without-sign-in` test case, plus at least one happy-path case.
7. **One source for the CLI.** Change `moky.py` only in [moky-cli](https://github.com/MokyAI/moky-cli), then copy it to every skill repo.
8. **No secrets, no internals.**
   - Before every push, scan for IPs, tokens, phone numbers and server paths.
   - Never include back-end code, server details or user data.

## Checks before you push

```bash
# 1. valid frontmatter (name kebab-case, description present and ≤ 1024 chars, no angle brackets)
python3 -c "import re,sys;t=open('SKILL.md').read();m=re.match(r'^---\n(.*?)\n---',t,re.S);fm=m.group(1);import json;n=re.search(r'^name: (.+)$',fm,re.M).group(1);d=re.search(r'^description: (.+)$',fm,re.M).group(1);assert re.fullmatch(r'[a-z0-9]+(-[a-z0-9]+)*',n),n;assert len(d)<=1024 and '<' not in d and '>' not in d;print('ok',n,len(d))"
# 2. no placeholders left
! grep -rn '{{' --include='*.md' --include='*.yaml' .
# 3. leak scan
! grep -rnE '([0-9]{1,3}\.){3}[0-9]{1,3}|clt_[A-Za-z0-9]{6,}|github_pat_|1[3-9][0-9]{9}|BEGIN (RSA|OPENSSH)' --exclude-dir=.git . | grep -v 127.0.0.1
```

To run the test cases (real, billed model runs; Claude Code 2.1.269+): `claude plugin eval . --allow-tools Write,Edit,Bash`.
