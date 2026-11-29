# moky-skills · Moky 全部技能

[English](README.en.md) | **中文**

给 AI 助手（Claude Code、Codex、Cursor 等）用的 Moky 技能合集：免费部署、免费链接、管理、查找 AI 游戏，以及即将推出的图片 / 小说 / 视频生成游戏。每个技能都是标准的 Agent Skills 格式（`SKILL.md`），**全部要先登录蒙奇大陆账号**：用户自己运行 `python3 moky.py token` 换令牌，只把令牌交给 AI 助手。

## 一次装好

```bash
curl -fsSL https://raw.githubusercontent.com/MokyAI/moky-skills/main/install.sh | sh          # Claude Code：装到 ~/.claude/skills
curl -fsSL https://raw.githubusercontent.com/MokyAI/moky-skills/main/install.sh | sh -s -- ./skills   # 其他助手：装到指定目录
```

也可以只装一个：`git clone https://github.com/MokyAI/moky-deploy-ai-games-free.git ~/.claude/skills/moky-deploy`

## Moky 技能家族

| 仓库 | 做什么 | 要登录 |
|---|---|---|
| [moky-deploy-ai-games-free](https://github.com/MokyAI/moky-deploy-ai-games-free) | 免费云部署：把游戏文件交给平台托管 | 是 |
| [moky-link-ai-games-free](https://github.com/MokyAI/moky-link-ai-games-free) | 免费链接：游戏留在你自己的网站上，接入平台 | 是 |
| [moky-manage-my-games](https://github.com/MokyAI/moky-manage-my-games) | 管理我的游戏：状态、数据、更新、下架、官方接口 | 是 |
| [moky-find-ai-games](https://github.com/MokyAI/moky-find-ai-games) | 查找平台上的 AI 游戏 | 是 |
| [moky-create-ai-games](https://github.com/MokyAI/moky-create-ai-games) | 图片 / 小说 / 视频生成游戏（即将推出） | 是 |
| [moky-cli](https://github.com/MokyAI/moky-cli) | 所有技能共用的命令行工具 | — |
| [moky-skills](https://github.com/MokyAI/moky-skills) | 全部技能合集，一次安装 | — |

## 对 AI 助手说什么

- 「把这个游戏以云部署的方式免费发布到蒙奇大陆」→ moky-deploy
- 「把我网站上的游戏以链接游戏的方式发布到蒙奇大陆」→ moky-link
- 「看看我的游戏审核到哪了，拉一下这周的数据」→ moky-manage
- 「推荐几款好玩的解谜游戏」→ moky-find

## 联系我们

合作、投诉、账号问题：hi@moky.ai
