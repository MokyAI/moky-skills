# moky-{{VERB}}-{{KEYWORDS}} · {{中文名}}

[English](README.en.md) | **中文**

{{一句话：这个技能帮用户做成什么、最后拿到什么。}}

> **给 AI 编程助手：** {{什么时候用这个技能、什么时候改用别的技能}}。完整步骤见 [`SKILL.md`](SKILL.md)，出错对照见 [`references/errors.md`](references/errors.md)。

## 安装

```bash
git clone https://github.com/MokyAI/moky-{{VERB}}-{{KEYWORDS}}.git ~/.claude/skills/moky-{{VERB}}
```

或者一次装好全部 Moky 技能：[moky-skills](https://github.com/MokyAI/moky-skills)。

## 先登录（所有 Moky 技能都要）

1. 在 https://moky.com.cn 右上角用手机号注册并设置密码。
2. 自己运行下面这条命令换令牌（7 天有效），只把令牌交给 AI 助手，不要把密码告诉它：

```bash
export MOKY_TOKEN="$(python3 scripts/moky.py token)"
```

## 怎么用

对 AI 助手说：

- 「{{示例指令 1}}」
- 「{{示例指令 2}}」

也可以自己运行命令：

```bash
python3 scripts/moky.py {{COMMAND}}
```

## 规则

- {{这个技能相关的平台规则，例如：私有 → 满 20 位玩家 → 审核 → 公开}}

## Moky 技能家族（开发 → 检查 → 发布 → 运营）

| 仓库 | 做什么 |
|---|---|
| [moky-build-ai-games](https://github.com/MokyAI/moky-build-ai-games) | 开发：规范、起步模板、发布前自检 |
| [moky-deploy-ai-games-free](https://github.com/MokyAI/moky-deploy-ai-games-free) | 发布：免费云部署 |
| [moky-release-ai-games-free](https://github.com/MokyAI/moky-release-ai-games-free) | 发布：免费链接你网站上的游戏 |
| [moky-manage-my-games](https://github.com/MokyAI/moky-manage-my-games) | 运营：状态、审核、运营报告、更新、下架 |
| [moky-find-ai-games](https://github.com/MokyAI/moky-find-ai-games) | 查找 AI 游戏 |
| [moky-skills](https://github.com/MokyAI/moky-skills) | 全部技能合集 |

## 规则和条款

使用即表示同意 [用户协议](legal/terms.md) 和 [隐私政策](legal/privacy.md)。

## 联系我们

hi@moky.ai
