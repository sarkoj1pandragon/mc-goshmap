# 模块清单（使用清单）

`module\` 是本项目**唯一**的可导入内容目录。每个子文件夹 = 一个独立数据包 = 一个模块，可以单独丢进任意世界的 `datapacks\`。

## 现有模块

| 模块 | 文件位置 | 内容 | 入口命令 | 依赖 |
|---|---|---|---|---|
| **gosh_safehouse** | `module\gosh_safehouse` | 安全屋（关卡交接点）+ 5 把枪的枪柜 + 补给箱 + 警报 + 检查点重置 + 交接命令 | `/function gosh:module/install` | TaCZ / TACZ: Npcs + `instance\config\tacznpc_loadouts.json` + `kubejs\startup_scripts\npc_balance.js` |
| **gosh_safehouse_2** | `module\gosh_safehouse_2` | 荒漠汽车旅馆（宽 15、深 13、室内净高 6），含北侧雨棚、高窗、东墙三个枪柜及客房家具 | `/function gosh_safehouse_2:install` | TaCZ |
| **gosh_enemy_core** | `module\gosh_enemy_core` | 敌人小队引擎：生成点扫描、潜行外 10 格刷怪、4 人小队、清场/状态 | `/function gosh_enemy_core:install` | 4 个敌兵模块 + TACZ: Npcs |
| **gosh_enemy_sentry** | `module\gosh_enemy_sentry` | 放哨兵（手枪，26 格索敌，9 血） | `/function gosh_enemy_sentry:spawn` | TACZ: Npcs + 模板 `gosh_raider_sentry` |
| **gosh_enemy_heavy** | `module\gosh_enemy_heavy` | 重装保安（霰弹 + 铁甲，28 格，20 血） | `/function gosh_enemy_heavy:spawn` | TACZ: Npcs + 模板 `gosh_raider_heavy` |
| **gosh_enemy_lt** | `module\gosh_enemy_lt` | 货仓小头目（AK + 铁盔，32 格，30 血） | `/function gosh_enemy_lt:spawn` | TACZ: Npcs + 模板 `gosh_raider_lt` |
| **gosh_enemy_boss** | `module\gosh_enemy_boss` | 西装接头人（左轮，24 格，30 血） | `/function gosh_enemy_boss:spawn` | TACZ: Npcs + 模板 `gosh_raider_suit_boss` |
| _template | `module\_template` | 新模块骨架（复制它开始写下一个功能） | `/function gosh_template:install` | 无 |

模块自带说明：每个模块文件夹里的 `README.md`（怎么装、怎么用）和 `module.json`（机器可读：id / 版本 / 命令 / 依赖 / 锚点约定）。

## 怎么装（所有模块通用）

```powershell
# 复制进某个世界（世界名或绝对路径都行）
.\tools\install_module.ps1 -World "新的世界" -Module gosh_safehouse

# 开发用 junction：改仓库即时生效
.\tools\install_module.ps1 -World "新的世界" -Module gosh_safehouse -Link
```

进游戏：`/reload` → `/datapack enable "file/<模块目录名>"`（已启用可跳过）→ 跑模块的入口命令。

也可以纯手动：把 `module\<模块>` 整个文件夹复制到 `<世界>\datapacks\`。

## 模块之间的约定

1. **锚点**：凡是要「拼进场景」的模块，放置时召唤 `minecraft:marker`（`Tags:["gosh.anchor"]`）当原点，后续坐标全用 `~` 相对它算；重复放置先清旧锚点。
2. **命名空间**：世界逻辑用 `gosh:`；可复用骨架用 `gosh_template:`；一个模块一种前缀，避免函数路径撞车。
3. **函数命名**：对外暴露的入口统一放 `functions/module/<动词>.mcfunction`（install / place / garrison / status / remove / tick …）。
4. **坐标不写死**：模块函数里不允许出现绝对坐标（`setblock 12 3 -4` 之类），`tools\phase1_audit.py` 会拦。
5. **版本三处同步**：`pack.mcmeta` 的 `pack_format`、`module.json` 的 `version`、`gosh\init.mcfunction` 里的 storage `version`。
6. **结构改动走快照**：房屋/家具这类大量方块，用 `tools\snapshot_safehouse.py` 从存档扫描生成，别手写。

## 新增一个模块

```powershell
Copy-Item module\_template module\gosh_<新功能> -Recurse
```

然后改三处：`pack.mcmeta` 的 description、`module.json` 的 id/name/version/commands、`data\gosh_template\` 里的命名空间目录名与函数内容；写完在 `tools\phase1_audit.py` 里加一条 ID 白名单（新用到的物品/方块），跑通审计，再把本表格加一行。

## 实例级资源（不属于模块，但要一起拷）

| 路径 | 作用 |
|---|---|
| `instance\config\` | TaCZ 子弹破坏规则、TACZ: Npcs 模板/势力/结构、ModernFix 等配置 |
| `instance\kubejs\` | 服务端/启动脚本（`npc_balance.js` = NPC 打玩家伤害 ×0.4） |
| `instance\resourcepacks\gosh_assets` | 自定义音效（枪声/警报） |
| `mods.json` | 默认与可选 Mod 清单（Modrinth slug，`tools\fetch-mods.ps1` 可复现） |

> 客户端实例里的 `kubejs` 目录当前是 junction 指向仓库根目录的 `kubejs\`（游戏运行时被占用，挪不动）。其余实例级资源已归到 `instance\`。
