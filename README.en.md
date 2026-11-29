# moky-skills · all Moky agent skills

**English** | [中文](README.md)

Moky skills for AI agents (Claude Code, Codex, Cursor and more): free deploy, free link, manage and find AI games — plus image / novel / video to game, coming soon. Every skill uses the standard Agent Skills format (`SKILL.md`) and **requires signing in with a Moky account**: the user runs `python3 moky.py token` and gives only the token to the agent.

## Install everything

```bash
curl -fsSL https://raw.githubusercontent.com/MokyAI/moky-skills/main/install.sh | sh                 # Claude Code: ~/.claude/skills
curl -fsSL https://raw.githubusercontent.com/MokyAI/moky-skills/main/install.sh | sh -s -- ./skills  # other agents: any skills directory
```

## The Moky skill family

| Repo | What it does | Sign-in |
|---|---|---|
| [moky-deploy-ai-games-free](https://github.com/MokyAI/moky-deploy-ai-games-free) | Free cloud deploy — hand your game files to Moky | Yes |
| [moky-link-ai-games-free](https://github.com/MokyAI/moky-link-ai-games-free) | Free link — keep the game on your own site, plug it into Moky | Yes |
| [moky-manage-my-games](https://github.com/MokyAI/moky-manage-my-games) | Manage your games — status, stats, updates, take-down, API | Yes |
| [moky-find-ai-games](https://github.com/MokyAI/moky-find-ai-games) | Find AI games to play | Yes |
| [moky-create-ai-games](https://github.com/MokyAI/moky-create-ai-games) | Image / novel / video → game (coming soon) | Yes |
| [moky-cli](https://github.com/MokyAI/moky-cli) | The command-line tool every skill uses | — |
| [moky-skills](https://github.com/MokyAI/moky-skills) | All skills in one install | — |

## What to tell your agent

- "Deploy this game to Moky for free" → moky-deploy
- "Link the game on my site to Moky" → moky-link
- "How is my game's review going? Pull this week's stats" → moky-manage
- "Recommend a few good puzzle games" → moky-find

## Contact

Partnerships, complaints, account issues: hi@moky.ai
