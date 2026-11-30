# Moky Skills · let your AI agent publish and manage AI games

**English** | [中文](README.md)

Moky is a free platform for AI-made games: put the web game you built with AI on Moky for free and get it in front of players. These are Moky's **agent skills**. Install them, tell Claude Code, Codex, Cursor or any other agent "publish this game to Moky for free", and it does the rest step by step.

## Skills

| Repo | Skill | What it does | Status |
|---|---|---|---|
| [moky-build-ai-games](https://github.com/MokyAI/moky-build-ai-games) | `moky-build` | Build — requirements, starter template, pre-flight check | Live |
| [moky-deploy-ai-games-free](https://github.com/MokyAI/moky-deploy-ai-games-free) | `moky-deploy` | Free cloud deploy — host your game's files on Moky and get a shareable link | Live |
| [moky-release-ai-games-free](https://github.com/MokyAI/moky-release-ai-games-free) | `moky-release` | Free link — keep the game on your own site, plug it into Moky without code changes | Live |
| [moky-manage-my-games](https://github.com/MokyAI/moky-manage-my-games) | `moky-manage` | Manage your games — status, review, daily stats, updates, take-down | Live |
| [moky-find-ai-games](https://github.com/MokyAI/moky-find-ai-games) | `moky-find` | Find AI games by genre, keyword or popularity | Live |
| [moky-image-to-game](https://github.com/MokyAI/moky-image-to-game) | `moky-image` | Image to AI game: turn images into a playable AI game (lite / standard / 3A) | Coming soon |
| [moky-video-to-game](https://github.com/MokyAI/moky-video-to-game) | `moky-video` | Video to AI game: turn a video into a playable AI game (lite / standard / 3A) | Coming soon |
| [moky-novel-to-game](https://github.com/MokyAI/moky-novel-to-game) | `moky-novel` | Novel to AI game: turn a novel into a playable AI game (lite / standard / 3A) | Coming soon |

CLI: [moky-cli](https://github.com/MokyAI/moky-cli)

## From idea to players, end to end

1. **Build** (moky-build): follow the rules or start from the template; run `preflight` locally.
2. **Publish** (moky-deploy / moky-release): free cloud deploy, or link the game on your own site.
3. **Grow** (moky-manage): `report` shows this week vs last, review state and next steps; ship an update, read next week's report.

## Install everything

```bash
curl -fsSL https://raw.githubusercontent.com/MokyAI/moky-skills/main/install.sh | sh                  # Claude Code: ~/.claude/skills
curl -fsSL https://raw.githubusercontent.com/MokyAI/moky-skills/main/install.sh | sh -s -- ./skills   # other agents: their skills directory
```

## Sign in first

Every skill needs a Moky account: register at https://moky.com.cn with a phone number, then run `python3 moky.py token` **yourself** to get a token (valid 7 days). Give only the token to your agent — never your password.

## What to tell your agent

- "Deploy this game to Moky for free"
- "Link the game on my website to Moky"
- "How is my game's review going? Pull this week's stats"
- "Recommend a few good puzzle games"

## Build a new skill

See [CONTRIBUTING.md](CONTRIBUTING.md): the shared framework lives in [`template/`](template/), and `./new-skill.sh <verb> <keywords>` scaffolds a new repo.

## Contact

hi@moky.ai · https://moky.ai · https://moky.com.cn
