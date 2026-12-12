# mc-goshmap

基于 **Minecraft 1.20.1 Forge** 的单人轻度 Mod 线性剧情射击地图（*Sift Heads* 灵感，美西荒漠赏金猎人）。

内容以**模块**形式组织：每个可玩片段是一个独立数据包，能像拼图一样拼进任意世界。

## 目录结构

```
module\                  ← 唯一导入目录：一个子文件夹 = 一个模块
  INDEX.md               使用清单（模块表 / 安装方式 / 约定）
  gosh_safehouse\        模块：安全屋（关卡交接点）+ 警报 + 装备
  gosh_enemy_core\       模块：敌人小队引擎（生成点 / 潜行外10格 / 4人小队）
  gosh_enemy_sentry\     模块：放哨兵（手枪，9 血）
  gosh_enemy_heavy\      模块：重装保安（霰弹，20 血）
  gosh_enemy_lt\         模块：货仓小头目（AK，30 血）
  gosh_enemy_boss\       模块：西装接头人（左轮，30 血）
  _template\             新模块骨架（复制它开新功能）
instance\                ← 实例级资源（跟模块一起拷进客户端）
  config\                TaCZ / TACZ:Npcs / ModernFix
  instance\resourcepacks\gosh_assets   自定义音效
kubejs\                  KubeJS 脚本（实例用 junction 指向这里）
docs\                    设计文档、行动清单、坑（bugs.md）
tools\                   安装 / 审计 / 快照 / 取 mod 脚本
mods.json                默认与可选 Mod 清单（Modrinth slug）
```

## 快速开始

```powershell
# 把安全屋模块装进某个世界
.\tools\install_module.ps1 -World "新的世界"

# 进游戏
/reload
/function gosh:module/install
```

模块用法、命令表、验收步骤见 [module/INDEX.md](module/INDEX.md) 与 [module/gosh_safehouse/README.md](module/gosh_safehouse/README.md)。

## 模块化约定（新增功能必读）

1. 新功能 = `module\` 下一个新文件夹，复制 `_template` 起手，**不改老模块**。
2. 要「拼进场景」的模块用锚点（`marker tag=gosh.anchor`）定位，坐标全部 `~` 相对，禁止绝对坐标。
3. 对外入口函数统一 `functions/module/<动词>.mcfunction`。
4. 改完跑 `tools\audit.cmd`，必须 0 失败再提交。

## 全部文档

| 文档 | 内容 |
| :--- | :--- |
| [docs/01-constitution.md](docs/01-constitution.md) | 项目宪法、锁定决策、范围红线、协作铁律 |
| [docs/02-style-guide.md](docs/02-style-guide.md) | 视觉风格、方块调色板、素材清单 |
| [docs/03-gdd.md](docs/03-gdd.md) | 玩法循环、敌人与潜行、关卡蓝图、技术架构 |
| [docs/04-mvp.md](docs/04-mvp.md) | 4 阶段路线图与验收标准 |
| [docs/05-action-plan.md](docs/05-action-plan.md) | 可执行行动清单 |
| [docs/06-reserve-plan.md](docs/06-reserve-plan.md) | 预备功能、实施进度与原验收用例 |
| [docs/bugs.md](docs/bugs.md) | 踩坑与教训（B-001 ~ B-021） |
| [docs/08-交接清单.md](docs/08-交接清单.md) | **交接/自查总清单（环境→装包→验收→命令→限制）** |
| [docs/commands.md](docs/commands.md) | 命令速查 |
| [docs/collab.md](docs/collab.md) | 协作与交接 |
| [docs/acceptance/phase1-rehearsal.md](docs/acceptance/phase1-rehearsal.md) | 阶段 1 验收清单 |
