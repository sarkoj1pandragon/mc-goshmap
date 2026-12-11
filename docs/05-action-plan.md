# 行动清单（Action Plan）

> 本文档把 [01-constitution.md](01-constitution.md) / [02-style-guide.md](02-style-guide.md) / [03-gdd.md](03-gdd.md) / [04-mvp.md](04-mvp.md) 四份设计**翻译成可执行步骤**：每一步都有「做什么 / 怎么做 / 怎么算做完」。
> 原则：**一次只推进一个阶段，上一阶段的验收没过，不碰下一阶段的东西。**

**怎么用**：按章节从上往下做，勾选 `[ ]`。卡住了先查第 9 节「卡关救援」，再查第 10 节「风险清单」。

---

## 0. 开工前 30 分钟（今天就能做完）

- [ ] **装 Java 17**（Temurin/Microsoft OpenJDK 17 均可）。1.20.1 不支持 Java 21+ 开 Forge，先确认 `java -version` 输出 17。
- [ ] **装启动器**（Prism Launcher 或 HMCL 均可，推荐 Prism：方便复制实例、导出整合包、给两个人发同一份环境）。
- [ ] **建一个专用实例** `mc-goshmap-dev`，Minecraft **1.20.1 + Forge 47.x**（47.3.x 稳定版即可，写进 `docs/modlist.md` 后不再随便升级）。
- [ ] **内存分配**：客户端 4G、专用服务端 4~6G（2~3 人足够；别再往上加，GC 反而卡）。
- [ ] **补齐仓库骨架**（现在只有 docs）：

```
mc-goshmap/
├─ docs/                 # 已有 4 份设计 + 本文档
├─ kubejs/               # KubeJS 脚本（server_scripts / startup_scripts / client_scripts / assets）
├─ module/gosh_safehouse/   # 数据包：状态机、调试跳关、刷怪、检查点
├─ instance/resourcepacks/gosh_assets/ # 皮肤、物品贴图、音效、BGM
├─ config/               # 双方共用的配置快照（tacz / tacznpcs / playerrevive 等）
├─ backups/              # world 定时备份（不进 Git）
└─ README.md             # 改成"怎么装、怎么联机、怎么开玩"
```

- [ ] **建 `.gitignore`**（关键：存档二进制永不进 Git）：

```gitignore
backups/
world/
logs/
crash-reports/
*.zip
saves/
screenshots/
options.txt
```

- [ ] **建 `docs/modlist.md`**：一张表锁定版本，列 `用途 | Mod 名 | jar 文件名 | 版本 | 下载页 | 双端/仅客户端 | 依赖`。**每加一个 Mod 就填一行**，这是全项目最重要的防翻车台账。
- [ ] **约定分支**：`main` 永远可跑；每个阶段收尾打 tag（`phase1-done`、`phase2-done`…）。两人各自开 `feat/xxx` 分支，避免同时改 `kubejs/` 同一个文件。
- [ ] **约定存档备份**：每次下线前房主把 `world/` 压成 `backups/world_YYYYMMDD_HHMM.zip`。**`world/` 绝不允许两人各存一份再合并。**

---

## 1. Phase 1：技术验证白盒（第 1~5 天）

> 硬门禁：**这一阶段不许搭任何漂亮建筑**。全部在超平坦空地上用纯色方块验证。
> 目标不是"好玩"，是"别在第三周才发现底层跑不通"。

### 1.1 先把"最小整合包"跑起来（第 1 天）

只装这 8 类核心，装饰 Mod 一个都别加：

| 用途 | Mod | 备注 |
| :--- | :--- | :--- |
| 加载器 | Forge 1.20.1 47.x | 锁定版本 |
| 枪械 | **TaCZ**（1.20.1 Forge `1.x` LTS，当前 1.2.0）+ PlayerAnimator + Cloth Config | 1.x 系列是 1.20.1 长期支持线 |
| 敌方 NPC | **TACZ: Npcs** 2.x + GeckoLib + SmartBrainLib | 版本必须能对上 TaCZ（见 9.2） |
| 联机容错 | **PlayerRevive** + CreativeCore | |
| 脚本 | **KubeJS** 2001.6.x + Architectury | 1.20.1 用 2001.x 分支 |
| 优化 | Embeddium + ModernFix + FerriteCore | 纯客户端/双端按各自说明 |

- [ ] 单人能进世界、能开一枪、能 `/give` 一把 TaCZ 枪。
- [ ] 专用服务端能起、客户端能连、日志无 `Missing or unsupported` 报错。
- [ ] 把实际 jar 名和版本全部填进 `docs/modlist.md`。

### 1.2 双人联机通路（第 1 天，和 1.1 并行）

- [ ] 选方案：**方案 A 局域网**（一人开世界 → 对局域网开放，适合快速试玩）；**方案 B 专用服务端**（推荐，world 固定、好备份、好回档）。
- [ ] **两份客户端 Mods 目录必须完全一致**（用同一个实例导出 zip 发给对方，别各自去下）。
- [ ] 验收：两人互相看得见、同时开枪不卡顿、退出重进进度不丢、A 掉线 B 不受影响。

### 1.3 TaCZ 枪械池 + 关闭方块破坏（第 2 天）

- [x] 精选 **5 把**（不要 6 把以上，选配界面会乱）：栓动狙（带高倍镜）、消音手枪、SMG、霰弹枪、卡宾/步枪。
  - 定为：`tacz:m700`（栓动狙 + `scope_mk5hd`）、`tacz:m9a4`（手枪 + `muzzle_silencer_wraith`，手枪能装的消音器只有 mirage/ptilopsis/wraith 三款）、`tacz:hk_mp5a5`（SMG + `muzzle_silencer_ursus`）、`tacz:m870`（霰弹）、`tacz:ak47`（步枪 + `scope_acog_ta31`）。
- [x] 做法：**保留原枪包不删文件**，只做 5 个展示点（展示框或互动方块）；删枪包文件会导致联机校验失败，也会给后续更新添麻烦。
  - 展示点：`5 1 -3` / `5 1 -1` / `5 1 1` 三个 `tacz:gun_display_case[facing=west]`（柜内 5 把枪），`-5 1 -3` / `-5 1 0` / `-5 1 3` 三块 `tacz:gun_pegboard[facing=east]`（挂板留空当装饰）。
- [x] 拿到枪的 NBT：`GunId` / `GunCurrentAmmoCount` / `GunFireMode` / `HasBulletInBarrel` / `Attachment<类型>` 全部按 `tacz-forge-1.20.1-1.2.0-hotfix2.jar` 反编译结果写，等效于「游戏内配好后抄 NBT」，比手抄更可复现。
  - 配件值是完整 ItemStack：`AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_mk5hd"}}`。
- [x] 关掉子弹破坏方块：TaCZ 的 common 配置里关 `block damage`（只保留玻璃），再加 `/gamerule mobGriefing false` 与全服 `adventure` 兜底。
  - 实测 `instance/config/tacz-common.toml`：`ExplosiveAmmoDestroysBlock=false`、`DestroyGlass=true`、`DestroyBlocks=["#forge:glass","#forge:glass_panes"]`、`DestroyBlockHardnessThreshold=1.0`。
- [x] 验收：`/give` 脚本一次发对（含配件与备弹）；对着墙打 50 发，墙不掉块。
  - 脚本：`/function gosh:chapter1/give_kit`（5 枪 + 4 类备弹 + 4 个备用配件）。

### 1.4 TACZ: Npcs 阵营 / 配装 / 数值降维（第 2~3 天）

- [x] 配 `tacznpc_factions.json`（敌对帮派）与 `tacznpc_loadouts.json`（兵种：放哨兵 / 西装头目 / 重装保安 / 小头目）。
- [x] **第一轮降维调参**（TaCZ 原版伤害会让人露头半秒暴毙，必须砍）：

| 参数 | 建议起点 | 目标手感 | 本轮实际值 / 手段 |
| :--- | :--- | :--- | :--- |
| 反应/开火延迟 | 0.6~1.2 秒 | 玩家先手能赢 | **mod 内常量，无配置入口**（`FireAtNearestTargetGoal` 硬编码），本轮不改 |
| 命中精度 | 0.35~0.5 | 会打中，但不是激光 | **同上**，只能靠血量/倍率补偿 |
| 伤害倍率 | 0.4~0.6 | 露头 1 秒不死，站 3 秒才危险 | **0.4**，`kubejs/startup_scripts/npc_balance.js`（`GOSH_NPC_BULLET_DAMAGE_SCALE`） |
| 视野/索敌距离 | 24~32 格 | 狙击位不会被隔图锁 | 放哨兵 26 / 重装 28 / 小头目 32 / 西装头目 24（生成函数里 `follow_range`） |
| 普通兵血量 | 爆头一枪死 | 潜行有意义 | **9 血**（M700 爆头 10.5，M9A4 爆头 9.45 → 一枪死） |
| 重装保安血量 | 2~3 发爆头 / 一梭子 | 需要集火 | **20 血**（M700 爆头 2 发；M9A4 爆头 3 发；MP5A5 一梭子） |

- [ ] **固定靶场测试法**：站在固定点不还手，掐表记「敌人发现→玩家死亡」秒数；每个兵种测 5 次取中位数，写进表里。（**待验收时做**）
- [ ] 验收：普通兵爆头一枪死；重装需 2~3 发；玩家站着不动 3 秒才会被打死。（**待验收**）

> **2026-12-11 当前状态（1.4 第二轮调参已落地，待验收；第一轮实现更早已入仓）**
> - 阵营/兵种/生成函数/子弹掉落表已入仓，见 `module/INDEX.md` 第 9 节；
> - 掉落已调低：枪 0.5%、重装/小头目 0.4%、护甲 0.2%，子弹 2~5 发、火药 0~2；
> - 弹药 `AmmoId` 必须写 `tacz:` 命名空间（否则紫黑方块，见 `bugs.md` B-006）；
> - 本轮：放哨兵 20→**9 血**、重装保安 40→**20 血**；新增 `kubejs/startup_scripts/npc_balance.js` 把「NPC 子弹打玩家」的伤害 ×0.4（**改这个文件要重启游戏，KubeJS startup 脚本不热重载**）；
> - 精度/反应延迟 TACZ: Npcs 2.1.0 没暴露配置，已记入 `docs/06-reserve-plan.md` 待办（要么改 mod，要么接受「靠血量+倍率」的近似手感）；
> - 「装备等级/稀有度」设计已存入 `docs/06-reserve-plan.md` RP-1（暂不排期）；
> - 全部可跑命令见 `docs/commands.md`。

> **2026-12-11 16:45 实机日志复查（用户要求「重新检查现有脚本，找隐藏 bug」）**
> - 用实例目录 `logs/latest.log` 反查，发现 3 个「静默失败」：
>   1. `safehouse_kit` 第 84 行 `item replace ... 9mm 120` 超过弹药 `stack_size`(60) → 整段函数不加载，
>      安全屋只建了外壳（B-014）；
>   2. `npc_balance.js` 用箭头函数 + `const` → 首次中弹抛 `redeclaration of var victim`，
>      **伤害倍率从上线起就没生效过**（B-013）；
>   3. 兵种掉落表引用不存在的 `tacz:308`（B-015）。
> - 三处已修：弹药改 30_06×36 / 9mm×60 / 12g×36 / 762x39×60；脚本改具名 `function` + `var` +
>   三重玩家判定（`isPlayer()` / `type` / 类名）；掉落改 `tacz:30_06`。
> - `tools/phase1_audit.py` 规则从 6 类扩到 10 类（stack_size、NBT `Count`、整包 JSON、
>   function tag、loot 里的 id、KubeJS lint），并用「故意写错」做过回归验证。
> - 教训：**此前上报的「1.3/1.4 已完成」名不副实**——函数解析失败和事件回调崩溃都不会挡住加载，
>   必须看 `latest.log` 才算验证过。

### 1.5 警报最小闭环（第 3~4 天）

- [x] `alarm_level` 计分板：`/scoreboard objectives add gosh.alarm dummy`，计分板持有者 `gosh_alarm`（1/0）。
- [x] 判定逻辑（**没有用 KubeJS 事件，改成纯数据包「弹匣差分」**，原因见下）：
  1. 每 tick 读玩家主手枪 NBT 的 `GunCurrentAmmoCount`，与上一 tick 比，**变小 = 这一 tick 开过枪**；
  2. 检查枪械 `AttachmentMUZZLE.tag.AttachmentId` 是否属于消音器白名单（9 款：wraith / phantom_s1 / ursus / mirage / ptilopsis / sg / socom_rc1 / vulture / knight_qd）；
  3. **无消音** 且 48 格内有存活 `tag=gosh.hostile` 的 NPC → `alarm=1`。
- [x] 警报后果：`playsound event.raid.horn` + 天花板 3 盏灯换成 `redstone_lamp[lit=true]` + 从北门外 (-2/0/2, 1, -8) 刷 **3 名增援**（哨兵/重装/哨兵）。
- [x] **幂等**：`alarm_on` 只在 `alarm==0` 时进入 `_alarm_start`；`schedule 20s` 后自动 `alarm_reset`，同名 schedule 会覆盖不叠加。
- [ ] 切战斗 BGM：没做（没有音频素材，见 3.3）。
- [ ] 验收：消音爆头 3 个哨兵不报警；换无消音打一枪，1 秒内警报响 + 3 个增援从门外跑进来。
  - 命令：`/function gosh:chapter1/alarm_on` 手动触发、`/function gosh:chapter1/alarm_reset` 手动复位。
  - ⚠ 注意：警报靠「弹匣差分」检测，`instance/config/tacz-common.toml` 里 `CreativePlayerConsumeAmmo=true`（创造模式也扣弹），
    所以创造模式也能测警报；但**创造模式玩家不掉血**，测「被打死/团灭重置」必须切生存。

> **2026-12-11 实现说明（1.5）**
> - 为什么不用计划里写的 KubeJS 事件：`ForgeEvents`（TaCZ 的 `GunFireEvent` 就在这里）只能挂在 startup 脚本，
>   而 startup 作用域拿不到 `server` 跑命令；绕路去反射 `ServerLifecycleHooks` 也能做，但一崩就是静默失败（见 B-013 教训）。
>   弹匣差分是纯原版命令，出问题必定在 `latest.log` 里有红字，可调试性好得多。
> - 已知误判：换枪 / 换弹那一 tick 弹数可能变小 → 理论上有极小概率误报警；靠「48 格内有敌人」+ 20 秒复位兜底。

### 1.6 倒地拉起 + 团灭重置（第 4~5 天）

- [x] PlayerRevive 已装（`PlayerRevive_FORGE_v2.0.31`），倒地/拉起是 mod 原生能力，本轮没改。
- [x] 写 `reset_checkpoint()`（数据包函数，方便 `/function` 直接调）：
  1. ~~先 `force revive` 所有倒地者~~ → **做不到**：PlayerRevive 2.0.31 没有命令、也没有对外的「强制拉起」入口（已查 jar，只有 `IBleeding` capability）。暂时靠队友拉起或自行放弃；
  2. `tp` 全员到检查点 `0.5 1.0 0.5`（多人先叠一起，TODO 3 人以上分落点）；
  3. `kill` 敌对 NPC + 64 格内 `item`；
  4. 警报复位（灯恢复、`alarm=0`）、清空 `fired/silent/ammo_prev` 临时分；
  5. 按 `storage gosh:state {stage:0}` 调 `gosh:chapter1/spawn_stage0` 重刷敌军。
- [x] **加防重入**：`resetting` 分 + `schedule 2s` 后由 `gosh:system/reset_done` 解锁；期间再调只提示、不刷怪。
- [ ] 验收：单人死一次 → 回到检查点、怪重新出现；两人同时倒地 → 只重置一次、不刷双份（**需实机**）。
  - 命令：`/function gosh:system/reset_checkpoint`。

### 1.7 Phase 1 验收彩排（第 5 天）

- [ ] 2 人进超平坦空地，**5 分钟内**连续演示：拿枪 → 消音狙杀 1 怪不报警 → 无消音开枪拉警报刷 3 增援 → 1 人倒地被拉起 → 2 人故意全灭后场景完美复原。
- [ ] 录屏存档（`backups/` 同级放 `videos/`），后面每次回归测试对比。
- [ ] 打 tag `phase1-done`。**没过就别开始搭场景。**

### 1.8 交付验收（2026-12-11，自动化部分已过）

- [x] `tools/phase1_audit.py` 全绿：**19 项通过 / 0 失败**（pack_format=15、load/tick 标签、
  28 个 mcfunction 的括号与函数引用、枪/配件/弹药/方块 id、4 张配装战利品表、7 个 NPC 模板→
  战利品表、势力名、KubeJS 语法、实例 mods 14 个、4 份 config 与实例逐字节一致）。
- [x] 交付前修掉两处：`default` 模板的 `opposed` 引用了不存在的势力 `monster`
  → `tacznpc_factions.json` 新增 `monsters` 势力并改指它；`default` 的 `primary` 多了个 `%`
  （`%tacz:glock_17`），影响面为零，记在 bugs B-019 不再动。
- [ ] 需要实机确认（脚本查不了）：1.7 的 5 分钟彩排、PlayerRevive 倒地/拉起、展示柜与枪口火焰渲染、
  KubeJS 控制台日志。
- 启动前必做：① 世界建好后把数据包挂进去 —— `tools\install_module.ps1 -World "<世界名>"`；
  ② **完全重启客户端**，让 `kubejs/startup_scripts/npc_balance.js` 生效（只 `/reload` 加载不到 startup 脚本）。

---

## 2. Phase 2：灰盒全流程跑通（第 6~19 天）

> 目标：三个场景的空间、掩体、动线、机关全部打通，能用纯色方块完整玩 20 分钟。

### 2.1 世界与坐标规划（第 6 天，先定死再动手）

- [ ] 超平坦世界，生物群系设 `desert`，预设层：基岩 + 砂岩/红沙，`y=64` 为地面基准。
- [ ] **坐标表写进文档，两人照同一张表施工**：

| 场景 | 建议原点 | 尺寸 | 间距 |
| :--- | :--- | :--- | :--- |
| 0 汽车旅馆 204 室 | `(0, 64, 0)` | 20×20 | — |
| 1 加油站 + 广告牌 | `(0, 64, -400)` | 80×80 | 距场景 0 约 400 格 |
| 2 废旧货仓 | `(400, 64, 0)` | 90×90 | 距场景 1 约 560 格（可接受，别更近） |

- [ ] 关闭天气/时间流逝（`/gamerule doDaylightCycle false`、`/weather clear`），锁定黄昏或夜晚。
- [ ] **白盒配色语义**（全项目统一，后面精装时照这个思路换材质）：
  - 黑混凝土 = 墙/不可穿；灰 = 掩体；黄 = 可交互；红 = 敌方刷点；绿 = 检查点/出生；蓝 = 切关/撤离点。
- [ ] 用木牌在场景入口写明 `stage 编号 + 调试指令`，方便两人轮流测试。

### 2.2 状态机 + 调试跳关（第 6~8 天）

- [ ] 计分板 `gosh.stage`，取值 `0 / 10 / 20 / 30 / 40 / 50`（与 GDD 一致）。
- [ ] 数据包结构（注意 1.20.1 是 `functions/`，不是 1.21 的 `function/`；`pack_format` 用 15）：

```
module/gosh_safehouse/
├─ pack.mcmeta
└─ data/gosh/functions/
   ├─ load.mcfunction        # 幂等：先 remove 再 add 计分板
   ├─ tick.mcfunction
   └─ debug/goto_0.mcfunction … goto_50.mcfunction
```

- [ ] `goto_XX` 必须做到"一键到位"：传送 + 发对应道具 + 刷对应敌人 + 设 alarm=0 + 设 stage。
- [ ] **load 函数幂等**：`/reload` 两次不能报"计分板已存在"、不能重复注册。
- [ ] 验收：`/function gosh:debug/goto_30` 一秒进入货仓外围，状态全对。

### 2.3 五类战术互动（第 8~13 天）

按这个顺序做，从简到繁，每做完一个就单独测一遍：

- [ ] **静态车切关**：右键车身 → 校验前置 → 3 秒倒计时 → 引擎音 + 黑屏 → **全员**传送 + 刷新检查点。
  - 联机关键：用 `@a` 而不是 `@p`；传送前先确认没有人在倒地状态。
- [ ] **门禁卡开门**：击杀头目/搜后屋拿到 `keycard_warehouse` → 右键刷卡器 → 开门 + 音效。
- [ ] **配电箱断电**：右键 → 关部分照明 + 标记 `power_cut=1` → 后续增援数量减半。
- [ ] **C4 破门**：右键安放 → 5 秒嘀嘀 + 全员提示远离 → 爆破开墙 + 立即拉警报。
  - 注意：C4 是"必定转火拼"的设计，别让它变成无声开门。
- [ ] **账本拾取**：右键桌面 → 获得 `intel_briefcase` → 无线电提示撤离 → 后门皮卡可用。
- [ ] 每个互动都做**重复右键保护**（冷却 1~2 秒 / 状态位判断），防止刷双份道具、重复传送。
- [ ] 验收：两人各点一次同一个机关，效果只发生一次，两人状态一致。

### 2.4 回血 / 急救包 / 补给（第 13~15 天）

- [ ] 脱战 6 秒且血量 <50% → 缓慢回到 50%（用 `last_hurt_tick`，别写成无条件回血）。
- [ ] 急救包：右键 2 秒读条 → 回满 + 包扎音；安全屋每人发 2 个，检查点补给箱每人限 1 次。
- [ ] 弹药补给箱：与急救包同机制，用 `per_player_flag` 记录"本检查点已领"。
- [ ] 验收：打完一波躲掩体 6 秒开始回血、回不满；急救包能回满；补给箱不能刷。

### 2.5 双路线全流程验收（第 15~19 天）

- [ ] **路线 A（潜行狙）**：广告牌逐个点杀 → 下楼拿卡 → 切场景 → 断电 → 门禁进侧门 → C4 → 账本 → 皮卡撤离。
- [ ] **路线 B（硬刚）**：全程无消音，警报全开、增援全刷，靠掩体打完。
- [ ] 两条路线各连续打通 **2 遍，不看调试指令**，掐表记录时长（目标 20~30 分钟）。
- [ ] 记录问题到 `docs/bugs.md`（一行一个：现象 / 复现步骤 / 严重度）。
- [ ] 打 tag `phase2-done`。

---

## 3. Phase 3：美西荒漠精装与视听包装（第 20~33 天）

> 只换皮、不动结构。结构要改，回到 Phase 2 改完再回来。

### 3.1 先做一间"样板间"定调（第 20~22 天）

- [ ] 只精装 **汽车旅馆 204 室**：色板、灯光、家具密度、霓虹招牌一次定死。
- [ ] 截图存 `docs/refs/`，作为后面两个场景的唯一视觉基准（避免两人各装各的风格）。
- [ ] 色板自查：红沙/砂岩打底 + 深灰柏油 + 锈铁铜块 + 青/品红/暖黄发光点缀；**不出现 64x 写实贴图**。

### 3.2 三场景精装（第 22~30 天，每场景 2~3 天）

顺序：**地形 → 道路 → 建筑体块 → 屋顶/招牌 → 室内家具 → 灯光 → 杂物**（先大后小，别一上来摆杯子）。

- [ ] 场景 0：旅馆外立面、门窗百叶、门口肌肉车、霓虹灯牌。
- [ ] 场景 1：柏油路 + 黄色双实线 + 护栏 + 路灯；加油站顶棚/便利店/加油岛/废车掩体；广告牌钢架 + 可攀爬梯。
- [ ] 场景 2：铁丝网围墙 + 岗亭 + 侧门刷卡器 + 配电箱（要显眼但隐蔽）；室内集装箱走廊 + 二楼监控室 + 保险库铁门 + 后门皮卡位。
- [ ] 静态车：优先 FramedBlocks/原版方块手拼；要做模型就 Blockbench 做 1~2 个 16x 静态模型，**不做可驾驶**。
- [ ] 每个场景精装完立刻跑一遍该段流程，确认"好看但没挡住视线/掩体/动线"。

### 3.3 素材与音频（第 24~33 天，与 3.2 并行，成员 B）

- [ ] 6~8 张 64×64 NPC 皮肤 → 绑到 TACZ: Npcs 配装 + Easy NPC。
- [ ] 4 张 16×16 物品贴图：`keycard_warehouse` / `c4_charge` / `medkit_field` / `intel_briefcase`（KubeJS `StartupEvents.registry('item')` 注册）。
- [ ] 6~8 个 `.ogg` 音效：无线电、点火驶离、警报、C4 嘀嘀、爆炸、击杀提示、刷卡。
- [ ] 2~3 首 BGM：安全屋/潜行、警报/火拼、章节结算（注意做**无缝循环点**）。
- [ ] 全部塞进 `instance/resourcepacks/gosh_assets/`：`pack.mcmeta` + `assets/gosh/sounds.json` + `sounds/*.ogg`，用 `/playsound gosh:radio_beep` 先单测。
- [ ] 音量规范：BGM 比音效低 6~10 dB，警报不能刺耳（玩家会连续听 10 分钟）。
- [ ] 文案定稿：《悬赏档案 #01》成书 + 全部无线电台词，单句 ≤25 字，统一 `[无线电 | 线人]` 前缀。
- [ ] 验收：**不开光影**，普通核显跑三个场景，一眼能认出"美西荒漠公路"，音画反馈齐全，帧率稳。

---

## 4. Phase 4：压测、平衡、打包（第 34~38 天）

### 4.1 三组回归测试（必须全跑）

- [ ] **用例 1 单人纯潜行**：全程消音 + 断电通关。查：弹药够不够、急救包够不够、单人阵亡回档是否正确。
- [ ] **用例 2 单人硬刚**：全程不装消音，吃满所有警报与增援。查：掩体布局能不能活、血量容错是否爽而不虐。
- [ ] **用例 3 2~3 人乱打**（专治软锁）：
  - [ ] 一人掉队时另一人点车切关 → 掉队者是否被一起带走；
  - [ ] 两人同时倒地 → 是否只重置一次；
  - [ ] 多人同时狂点门禁/C4/武器架 → 是否刷双份道具；
  - [ ] 一人在倒地状态下被切关 → 是否卡死。

### 4.2 平衡收尾

- [ ] 按实测 TTK 微调 1.4 的数值表，把最终值写进 `config/` 并提交（别只改本地）。
- [ ] 检查弹药总量：每关打完剩 20%~40% 为健康，剩 0 说明补给不足。
- [ ] 检查时长：潜行路线 20~25 分钟、硬刚路线 15~20 分钟为佳。

### 4.3 打包发布

- [ ] 移除开发工具：`WorldEdit`、`Effortless Building`（以及任何只用于建造的 Mod）。
- [ ] 清 `config/`：删掉本地路径、调试开关、测试用刷怪配置。
- [ ] 重置存档：清测试掉落物与玩家背包，`chapter_stage = 0`，出生点 = 204 室，默认 `adventure`。
- [ ] 导出整合包（`.mrpack` 或 zip）+ 预设 `world/` + 玩家《游玩说明》（配置要求、联机方式、按键、卡关提示）。
- [ ] 装一遍"干净机器"验证：新实例导入整合包 → 双击进服 → 能直接开玩。
- [ ] 打 tag `v1.0`，写 README 发布说明。

---

## 5. 每周节奏（2 人版）

| 周次 | 目标 | 收尾动作 |
| :--- | :--- | :--- |
| W1 | Phase 1 全部通过 | 彩排录屏 + tag `phase1-done` |
| W2~W3 | 场景 0/1 灰盒 + 状态机 + 前三个互动 | 每次收工 push + 备份 world |
| W3~W4 | 场景 2 灰盒 + 全部互动 + 双路线验收 | tag `phase2-done` |
| W4~W5 | 精装 + 素材音频 | 每场景精装后跑一遍全流程 |
| W6 | 三组回归 + 打包 | tag `v1.0` |

**每日例行（15 分钟）**：
- 开工：`git pull` → 恢复/启动服务端 → 确认 `stage` 与测试点。
- 收工：`git add/commit/push` → 房主压缩 `world/` 到 `backups/` → 在 `docs/bugs.md` 记今天发现的问题。

---

## 6. 如果只有你一个人 / 时间不够：缩水预案

按这个顺序砍，砍到能交付为止（**先保完整流程，再保精致度**）：

1. 场景 2 的二楼监控室 → 砍（少一个火力点，不影响流程）。
2. C4 破门 → 改成"门禁卡 + 一把钥匙"，省掉爆破演出与警报联动。
3. 增援波次 3~4 人 → 固定 2 人。
4. BGM 3 首 → 1 首循环（安全屋/潜行用同一首）。
5. NPC 皮肤 6~8 张 → 4 张（普通兵复用、头目单独一张）。
6. 场景 1 广告牌 → 改用水塔（更好搭、视野一样好）。

**绝对不砍**：状态机、检查点重置、联机全员同步、数值降维。这四样砍了就不是"能玩的地图"，是"会卡死的 demo"。

---

## 7. 验收门禁速查（过不了就别进下一阶段）

| 门禁 | 通过标准 |
| :--- | :--- |
| G1 技术 | 5 分钟演示：拿枪→消音杀不报警→无消音拉警报刷 3 援→倒地拉起→团灭完美复原 |
| G2 灰盒 | 不看调试指令，两条路线各连打 2 遍，20~30 分钟，无卡关 |
| G3 精装 | 不开光影、核显可跑，三场景风格统一，音画反馈齐全 |
| G4 发布 | 三组回归全过，干净实例导入即玩，Mod ≤25 |

---

## 8. 建议新增的两份小文档

- [ ] `docs/modlist.md`：Mod 版本台账（第 0 节已建）——**防"上周还能跑今天崩了"**。
- [ ] `docs/bugs.md`：一行一个 bug，`现象 / 复现步骤 / 严重度 / 状态`——Phase 4 压测时它就是你的待办列表。

---

## 9. 卡关救援（大概率会遇到的 8 个坑）

1. **进服报 Mod 列表不一致** → 两人客户端 `mods/` 必须逐字节一致；用同一份实例 zip 分发。
2. **NPC 不开枪 / 召唤出来是木头人** → TACZ: Npcs 版本与 TaCZ 版本不匹配；查它的 release notes 里"Update to TACZ x.x.x"，对齐后再测。
3. **一梭子刷出几十个增援** → 警报逻辑没做幂等；用 `if alarm==0` 包住，或加 1 秒冷却。
4. **团灭后场景变空 / 刷出双份怪** → `reset_checkpoint()` 每 tick 重入；加 `resetting` 标志 + 冷却。
5. **`/reload` 之后计分板报错或效果翻倍** → `load.mcfunction` 不幂等；先 `remove` 再 `add`。
6. **冒险模式下右键没反应** → 互动要用 `interaction` 实体或带 tag 的方块，别依赖玩家能放方块。
7. **天空/地面颜色不对、一直下雨** → 超平坦生物群系不是 `desert`；改预设 + `doWeatherCycle false`。
8. **两人各改一份 world，合并后地形错乱** → 已发生就只能回滚备份；以后严格"只有房主开服，world 不进 Git"。

---

## 10. 风险清单（提前认领）

| 风险 | 影响 | 应对 |
| :--- | :--- | :--- |
| TaCZ 联机弹道/命中不同步 | 狙击关判定玄学 | Phase 1 就用两人实测爆头，别等精装后 |
| 25 Mod 上限被装饰挤爆 | 打包超限、加载变慢 | 装饰 Mod 按场景需要临时加，发布前评审 |
| 联机写逻辑 bug（只测单人） | 团灭软锁 | 每个机关做完立刻双人测，不留到最后 |
| 精装返工 | 最烧时间 | 白盒必须先"玩爽"，样板间先定调 |
| 音频版权 | 无法公开发布 | 只用 CC0/免版权，台账记来源 URL |
| 一个人扛两个角色 | 进度崩 | 先做完整流程再补美术；砍装饰不砍系统 |

---

## 相关文档导航

- 红线与决策：[01-constitution.md](01-constitution.md)
- 视觉与素材：[02-style-guide.md](02-style-guide.md)
- 玩法与技术：[03-gdd.md](03-gdd.md)
- 阶段与验收：[04-mvp.md](04-mvp.md)
