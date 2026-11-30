# Moky Skills · 让 AI 助手帮你发布和管理 AI 游戏

[English](README.en.md) | **中文**

Moky（蒙奇大陆）是一个免费的 AI 游戏平台：用 AI 做出来的网页游戏可以免费上架，被更多玩家看到。这里是 Moky 的全部 **AI 助手技能**：装好以后，对 Claude Code、Codex、Cursor 等 AI 助手说一句「把这个游戏免费发布到蒙奇大陆」，它就会一步步帮你做完。

## 技能

| 仓库 | 技能名 | 做什么 | 状态 |
|---|---|---|---|
| [moky-build-ai-games](https://github.com/MokyAI/moky-build-ai-games) | `moky-build` | 开发：规范、起步模板、发布前自检 | 可用 |
| [moky-deploy-ai-games-free](https://github.com/MokyAI/moky-deploy-ai-games-free) | `moky-deploy` | 免费云部署：把游戏文件交给平台托管，拿到可分享的游戏地址 | 可用 |
| [moky-release-ai-games-free](https://github.com/MokyAI/moky-release-ai-games-free) | `moky-release` | 免费链接：游戏留在你自己的网站上，不改代码接入平台 | 可用 |
| [moky-manage-my-games](https://github.com/MokyAI/moky-manage-my-games) | `moky-manage` | 管理我的游戏：状态、审核进度、每日数据、更新、下架 | 可用 |
| [moky-find-ai-games](https://github.com/MokyAI/moky-find-ai-games) | `moky-find` | 查找平台上的 AI 游戏：按类型、关键词、热度 | 可用 |
| [moky-image-to-game](https://github.com/MokyAI/moky-image-to-game) | `moky-image` | Image to AI game：图片生成可玩的 AI 游戏（精简版 / 普通版 / 3A） | 即将推出 |
| [moky-video-to-game](https://github.com/MokyAI/moky-video-to-game) | `moky-video` | Video to AI game：视频生成可玩的 AI 游戏（精简版 / 普通版 / 3A） | 即将推出 |
| [moky-novel-to-game](https://github.com/MokyAI/moky-novel-to-game) | `moky-novel` | Novel to AI game：小说生成可玩的 AI 游戏（精简版 / 普通版 / 3A） | 即将推出 |

命令行工具：[moky-cli](https://github.com/MokyAI/moky-cli)

## 从开发到运营，一条龙

1. **开发**（moky-build）：照规范做，或者从起步模板开始；`preflight` 本地自检。
2. **发布**（moky-deploy ／ moky-release）：免费云部署，或者链接你网站上的游戏。
3. **运营**（moky-manage）：`report` 看本周 vs 上周、审核进度和下一步建议；改好再发一版，下周再看报告。

## 一次装好

```bash
curl -fsSL https://raw.githubusercontent.com/MokyAI/moky-skills/main/install.sh | sh                  # Claude Code：装到 ~/.claude/skills
curl -fsSL https://raw.githubusercontent.com/MokyAI/moky-skills/main/install.sh | sh -s -- ./skills   # 其他 AI 助手：装到它的技能目录
```

## 先登录

所有技能都要先登录蒙奇大陆账号：在 https://moky.com.cn 用手机号注册，然后**自己**运行 `python3 moky.py token` 换一个令牌（7 天有效），只把令牌交给 AI 助手，不要把密码告诉它。

## 对 AI 助手说什么

- 「把这个游戏以云部署的方式免费发布到蒙奇大陆」
- 「把我网站上的游戏以链接游戏的方式发布到蒙奇大陆」
- 「看看我的游戏审核到哪了，拉一下这周的数据」
- 「推荐几款好玩的解谜游戏」

## 想做一个新技能？

看 [CONTRIBUTING.md](CONTRIBUTING.md)（英文）：统一的框架在 [`template/`](template/)，`./new-skill.sh <动作> <关键词>` 一条命令生成。

## 联系我们

合作、投诉、账号问题：hi@moky.ai · 官网 https://moky.com.cn · 海外 https://moky.ai
