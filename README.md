# Doki Game Maker

Dokiworld Game-as-Card / 卡带创作管线。发现页永远是角色卡；点击后进入独立封装的 `doki.pack`。包内可以很乱（日程、小机制、静态页、AR / 实时 demo、PixVerse R1 数字人、同页嵌入完整 game），宿主只提供薄插座。

规范做在边界，不规范做在单元内部。密钥与订棚归宿主，不进前端包。

```text
/doki-game-maker
/doki-game-maker new my-slug dating-calendar
/doki-game-maker new my-slug stream-r1
/doki-game-maker r2-prompt
/doki-game-maker seed
/doki-game-maker frontend | export-static | handoff
```

当前：**2.4**（见 `INSTALL.md` / `SKILL.md`）。

## 安装

```bash
npx skills add luaproxy1993/doki-game-maker -y
```

装好后技能位于 `~/.grok/skills/doki-game-maker/SKILL.md`。调用与命令详见 `INSTALL.md`。

依赖工作区优先看环境变量 `DOKI_WORKSPACE`。

## 它做什么

管线按作者门推进，每步 STOP 再 `accept`：立项 → 角色卡 → 机制与数据 → 前端壳 → 资产 → 导出与分发 → 合入主仓。支持 `stream-client` / PixVerse R1、R2 `realtime_dialogue` 后台提示词、locked-portrait seed，以及数字人与完整 Dokiworld game 同页嵌入。

导出静态树时必须剔除 `server/`、`.env`、session json 和 token 文件。

## 相关仓库与技能

| 需求 | 去哪 |
|------|------|
| 世界书 / 核心规则书 | [world-bible](https://github.com/luaproxy1993/world-bible) |
| 角色、地图、地点美术包 | [world-bible-pack](https://github.com/luaproxy1993/world-bible-pack) |
| 一切口树与可玩 sitting | [rpg-campaign-maker](https://github.com/luaproxy1993/rpg-campaign-maker) |
| 网状战役锁序与踩坑 | [mesh-rpg-craft](https://github.com/luaproxy1993/mesh-rpg-craft) |
| 出包质检 | [world-ship-qa](https://github.com/luaproxy1993/world-ship-qa) |
| 外部 App SDK / manifest.json | `dokiimport` |
| PixVerse R1 API / Agora / seed | `pixverse-r1` |

## License

Skill text and scripts: use and modify. Do not ship API keys, Agora long-lived tokens, `.env`, or other people's copyrighted campaign books in packs or static handoff zips.
