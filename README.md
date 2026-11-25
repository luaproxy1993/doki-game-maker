# Doki Game Maker

当前版本：**2.5.0**（`VERSION`）。

本仓库是整条 Doki 战役管线的入口技能。克隆这一份，就能离线走完下面的顺序。卡带封装仍由 doki-game-maker 做。

## 管线顺序

1. [world-bible](https://github.com/luaproxy1993/world-bible)：锁定世界 / 核心规则书。斜杠 `/world-bible`，同 `/core-rule-book`。
2. [world-bible-pack](https://github.com/luaproxy1993/world-bible-pack)：立绘、地图、地点板、道具。
3. [rpg-campaign-maker](https://github.com/luaproxy1993/rpg-campaign-maker)：切出可玩的一局。
4. [mesh-rpg-craft](https://github.com/luaproxy1993/mesh-rpg-craft)：网状 RPG 的锁序、NPC 拍门控、导演规则。作者明确不做网状时跳过。
5. doki-game-maker：卡带 / Game-as-Card（D0–D6）。
6. [world-ship-qa](https://github.com/luaproxy1993/world-ship-qa)：出包前质检。`export-static` 只导出静态树。

上面五个兄弟仓库仍各自发布。同一份内容也收在本仓库 `skills/<name>/`。来源提交见 `skills/SOURCES.md`。

发现页永远是角色卡。点击后进入独立封装的 `doki.pack`。包内可以很乱（日程、小机制、静态页、AR / 实时 demo、PixVerse R1 数字人、同页嵌入完整 game）。宿主只提供薄插座。

规范做在边界，不规范做在单元内部。密钥与订棚归宿主，不进前端包。

```text
/doki-game-maker
/doki-game-maker new my-slug dating-calendar
/doki-game-maker new my-slug stream-r1
/doki-game-maker r2-prompt
/doki-game-maker seed
/doki-game-maker frontend | export-static | handoff
```

## 安装

```bash
npx skills add luaproxy1993/doki-game-maker -y
# or
./install.sh                  # ~/.grok/skills/doki-game-maker + bundled children
./install.sh --force
./install.sh --all-agents     # also Claude / Cursor / Codex / .agents
./install.sh --dir ~/.cursor/skills/doki-game-maker
```

`npx skills add` 装的是本仓库这一棵。子技能在仓库里的 `skills/`，可以按路径阅读。

`./install.sh` 把本技能装到目标目录（含 `skills/`），并把五个子技能装到同一个 skills 根下，例如 `~/.grok/skills/world-bible`。`--dir ~/.cursor/skills/doki-game-maker` 时，子技能落到 `~/.cursor/skills/<name>`。已存在的目标默认跳过。`--force` 才覆盖。`--all-agents` 会把伞技能和子技能再装到 `~/.claude/skills`、`~/.cursor/skills`、`~/.codex/skills`、`~/.agents/skills`。

装好后，这些斜杠都能用：`/world-bible`、`/world-bible-pack`、`/rpg-campaign-maker`、`/mesh-rpg-craft`、`/world-ship-qa`、`/doki-game-maker`。

依赖工作区优先看环境变量 `DOKI_WORKSPACE`。

## 它做什么

管线按作者门推进，每步 STOP 再 `accept`：立项 → 角色卡 → 机制与数据 → 前端壳 → 资产 → 导出与分发 → 合入主仓。支持 `stream-client` / PixVerse R1、R2 `realtime_dialogue` 后台提示词、locked-portrait seed，以及数字人与完整 Dokiworld game 同页嵌入。

导出静态树时剔除 `server/`、`.env`、session json 和 token 文件。对外发布前跑 `/world-ship-qa`。

## 相关仓库与技能

| 需求 | 去哪 |
|------|------|
| 世界书 / 核心规则书 | [world-bible](https://github.com/luaproxy1993/world-bible)，本仓库 `skills/world-bible/` |
| 角色、地图、地点美术包 | [world-bible-pack](https://github.com/luaproxy1993/world-bible-pack)，本仓库 `skills/world-bible-pack/` |
| 切口树与可玩 sitting | [rpg-campaign-maker](https://github.com/luaproxy1993/rpg-campaign-maker)，本仓库 `skills/rpg-campaign-maker/` |
| 网状战役锁序与踩坑 | [mesh-rpg-craft](https://github.com/luaproxy1993/mesh-rpg-craft)，本仓库 `skills/mesh-rpg-craft/` |
| 出包质检 | [world-ship-qa](https://github.com/luaproxy1993/world-ship-qa)，本仓库 `skills/world-ship-qa/` |
| 外部 App SDK / manifest.json | `dokiimport` |
| PixVerse R1 API / Agora / seed | `pixverse-r1` |

## License

Skill text and scripts: use and modify. Do not ship API keys, Agora long-lived tokens, `.env`, official-book extracts, or other people's campaign books in packs or static handoff zips.
