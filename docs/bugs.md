# Bug / 问题记录

> 规则：**发现就记，修完标 ✅**。每周五过一遍未关闭项。
> 格式：`日期 | 现象 | 复现步骤 | 影响 | 状态`

| 日期 | 现象 | 复现步骤 | 影响 | 状态 |
| :--- | :--- | :--- | :--- | :--- |
| 2026-12-11 | 数据包 `goto_20`/`goto_50` 的 `give gosh:keycard_*` 在物品注册前报错 | 执行 `/function gosh:debug/goto_20` | 仅控制台报错，不影响流程 | ⏳ 待 Phase 3 注册物品后启用 |
| 2026-12-11 | PCL 用 **Java 21 (Microsoft)** 启动 1.20.1 Forge 实例（Forge 官方推荐 17） | 查看 `logs/latest.log` 第 2 行 | 目前正常启动（31 秒进主菜单），但个别 Mod 可能在 21 上出问题 | 👀 观察；若出现 Mixin/ClassVersion 报错，在 PCL 版本设置里把 Java 固定到 17 |

## 已踩过的坑（含事故记录）

- **2026-12-11 批量替换把 6 个 `goto_*.mcfunction` 清空**：PowerShell 的 `-replace` 参数写错导致变量为 `$null`，`WriteAllText` 直接写了空文件。教训：**批量改文件前先 git commit**（已补：仓库每次改动都先提交），并且改完立刻 `Get-Content` 复查。
- **2026-12-11 弹药 id 写错导致整个函数加载失败**：TaCZ 的弹药**不是独立物品**，统一是 `tacz:ammo` + NBT `{AmmoId:"<口径>"}`（口径见枪包 `data/tacz/index/ammo/*.json`，如 `762x39`/`9mm`/`308`）。写 `tacz:762x39` 会报 `Unknown item`，整个 mcfunction 解析失败（`/function` 静默不执行，只改名字传送）。教训：**新函数先 `/reload` 看日志有没有 `Failed to load function`**。
- **PowerShell 脚本必须是纯 ASCII**：本机 `powershell.exe` 是 5.1，BOM-less UTF-8 的中文会被按 ANSI 解析导致语法错误。中文放到 `.md` 模板里，脚本只做拼接。
- **PCL 版本隔离**：实例的 `mods/` 不在 `.minecraft/mods`，在 `versions\<版本名>\mods`。装错地方表现为「Mod 没生效」。
- **`%APPDATA%\.minecraft` 是空壳**：不要往那里装东西。

## B-004 安全区清理把子弹也删了（2026-12-11）

- 现象：安全屋内开枪打方块/靶子没有命中粒子，靶场变成摆设；屋外正常。
- 根因：	ick.mcfunction 里用 unless entity @s[type=...] 白名单清理安全区，TaCZ 的子弹是自定义实体（无 Health、非 player/item），不在白名单 → **子弹一出生就被 kill**，永远到不了墙面。
- 修复：改成只清「有生命值的实体」：execute as @e[...] if data entity @s Health unless entity @s[type=minecraft:player] unless entity @s[type=minecraft:armor_stand] run kill @s。子弹/箭/掉落物/展示框/盔甲架都不带 Health，自动放行。
- 教训：数据包的"实体清理"永远不要用类型白名单穷举——第三方 Mod 的实体类型是黑盒。用「有没有 Health」「有没有 xxx 标签」这类**性质判断**更稳。
## B-005 NPC 名字乱码 + 配置硬链接断开（2026-12-11）

- 现象：生成的 NPC 头顶名字是乱码。
- 根因：instance/config/tacznpc_loadouts.json 最初进了带中文 `names` 的草案；之后仓库侧被改成无 names 版本，但实例侧**硬链接已断**（Copy-Item 覆盖会掐断硬链接），游戏一直读的是旧的那份，且 `names` 的中文字节在被写回时编码不一致。
- 修复：
  1. 彻底删掉 `names` 字段，改用**原版 CustomName**：summon 时写 `CustomName:'{"text":"放哨兵","color":"yellow"}'` + `CustomNameVisible:1b`，名字由数据包控制，不再依赖 Mod 的字段语义。
  2. 重新建立硬链接，并用 `fsutil hardlink list` 复核 links=2。
- 教训：硬链接不是"永远同步"——任何"删除后重建""另存为""Copy-Item 覆盖"都可能把它掐断；改配置后用 `fsutil hardlink list` 或哈希核对一遍。
## B-006 子弹掉落物/物品是紫黑方块（2026-12-11）

- 现象：打死兵种掉落的子弹在地上是**紫黑缺失贴图方块**，拿在手里图标也不对。
- 根因：TaCZ 的 AmmoId 是 **ResourceLocation**，必须带命名空间。我们写成 AmmoId:"762x39"，客户端按 minecraft:762x39 去查 → 查不到 → 渲染兜底成缺失贴图。
- 证据：jar 内官方掉落注入示例写的是 "tag": "{AmmoId:\"tacz:22wmr\"}"（	acz_loot_injectors/spawn_bonus_chest_taurus943.json），以及弹药工作台示例 "AmmoId": "tacz:762x39"。
- 修复：全部改为 	acz: 前缀（掉落表 4 处、安全屋弹药库 3 处）。
- 教训：TaCZ 里凡是指向"枪/弹药/配件"的字符串 ID，一律写全命名空间。
## B-007 敌人武器/装备 100% 掉落（2026-12-11）

- 现象：打死兵种几乎必掉枪/甲，`equipment.dropChances` 调了没用。
- 根因（反编译 `TemplateDataManager`）：`dropChances` **只对 `equipment.table` 抽出来的物品生效**；模板里的 `primary` / `helmet` / `chestplate` 走 `randomEquip()`→`Mob.equipItemIfPossible`，掉率固定 2.0f（>1 = 必掉）。
- 修复：把枪和甲写进战利品表（`data/gosh/loot_tables/loadout/*.json`），模板只写 `equipment.table` 指向该表，`dropChances` 设 mainhand 0.008、四件甲 0.002（<1%）。
- 教训：TACZ:Npcs 想控制掉率，装备必须"从 loot table 来"，不能从模板的快捷字段来。

## B-008 枪械工作台无法使用（2026-12-11）

- 现象：安全屋里的 tacz 枪械工作台打不开/没反应。
- 根因（反编译 `GunSmithTableBlockB`）：`tacz:gun_smith_table` 是**床式双块**（`part=foot/head` + `facing`）。用单条 `/setblock` 只生成 foot，缺 head 时 `updateShape` 会把 foot 判为孤立方块而掉落/异常。
- 修复：`safehouse_kit.mcfunction` 改两条 setblock：`part=foot,facing=north` 在 (-3,1,3)，`part=head,facing=north` 在 (-3,1,2)。
- 教训：TaCZ 的工作台是多方块结构，数据包摆放必须一次把 foot+head 都放全。

## B-009 敌人不攻击（2026-12-11）

- 现象：兵种会靠近但不开火。
- 根因（反编译 `AutoGunOperator` / `LivingEntityShoot`）：NPC 的 `needCheckAmmo()` 为 true、`consumesAmmoOrNot()` 对非玩家为 true → NPC 被当成"需要弹药的玩家"，武器弹匣为空又无弹药物品时 `canReload=false`，`reload()` 直接放弃目标，永远打不出第一发。
- 临时修复：兵种战利品表里的枪写 `GunCurrentAmmoCount:9999`，保证有子弹可打；后续可换成"给 NPC 弹药储备"的正规方案。
- 教训：给 TACZ:Npcs 的 NPC 配枪，枪 NBT 里必须自带满弹，否则 AI 会卡在 reload。

## B-010 安全屋整段函数加载失败（2026-12-11）
- 现象：安全屋里"枪械制作台无法使用"，而屋外自己放的同一个工作台正常。
- 根因链：safehouse_kit.mcfunction 被 PowerShell Set-Content 写成了 **带 UTF-8 BOM**；去 BOM 时又用 ReadAllText（会自动吞掉 BOM）再 Substring(1)，把首行的 `#` 也删了 → 首行变成非法命令 → 整个函数 `Failed to load function gosh:chapter1/safehouse_kit` → 安全屋内部家具根本没生成。
- 修复：确保首行是 `# ====` 注释、文件无 BOM（用 [System.IO.File]::WriteAllLines + UTF8Encoding($false)）。
- 教训：mcfunction 必须「无 BOM、注释以 # 开头」；改完用 `git diff` 看首字节，别用 Set-Content -Encoding UTF8（PS5.1 会加 BOM）。

## B-011 TaCZ 枪包 index/*.json 带 `//` 注释，严格 JSON 解析会失败（2026-12-11）
- 现象：写了个数据包校验脚本去读 `tacz_default_gun/data/tacz/index/guns/*.json`，结果全读不到，误报"AmmoId 不存在 / GunId 不在枪包 index 里"。
- 根因：TaCZ 枪包 JSON 是 Gson lenient 风格，文件里有 `// 中文注释`；Python `json.loads` 直接抛 `Expecting property name enclosed in double quotes`。
- 两个坑叠在一起：① 严格 JSON 解析器读不了枪包原文件；② index 里的 `id` 字段经常省略，文件名才是真 id（`ak47.json` → `tacz:ak47`）。
- 修复：`tools/phase1_audit.py` 改成"用文件名当 id，不解析 index JSON"。
- 教训：枪包文件是"游戏能读、严格 JSON 读不了"的方言；不要用 VSCode 的 JSON 校验去"修"它，也不要让脚本依赖 index 里的字段。

## B-012 TACZ: Npcs 的 1.4 数值降维没有配置入口（2026-12-11）
- 现象：想按 §1.4 的表格调"反应延迟 / 命中精度 / 伤害倍率 / 视野距离"，在 `tacznpc_loadouts.json` 里找不到任何字段。
- 根因（反编译 `tacznpcs-2.1.0`）：
  - `NPCTemplate` 是 record，只有 `aligned/opposed/names/equipment/helmet/chestplate/leggings/boots/primary/secondary/texture`，**没有血量/精度/延迟字段**；
  - `AutoGunOperator.createAttributes()` 里 `follow_range=48`、`movement=0.3`、`attack_damage=1.0` 是硬编码，要靠 summon 后的 `/attribute` 覆盖；
  - `FireAtNearestTargetGoal` 的 `attackDelay/attackBurst/seeTime` 也是内部常量，无配置；
  - 命中精度由枪数据本身决定，不能按 NPC 调。
- 本轮手段：
  1. 血量：生成函数里 `attribute max_health base set` + `data merge {Health:...}`（9 / 20 血）；
  2. 伤害：`kubejs/startup_scripts/npc_balance.js` 监听 `LivingHurtEvent`，玩家被 `bullet` 打时 `setAmount(amount*0.4)`；
  3. 视野：生成函数里 `follow_range` 分别 24~32 格。
- 额外坑：KubeJS 的 `ForgeEvents` **只在 startup 作用域绑定**（反编译 `BuiltinKubeJSForgePlugin` 里 `if (event.getType().isStartup())`），写在 `server_scripts` 里是 undefined；且 startup 脚本改了必须重启游戏，`/reload` 不生效。
- 教训：这三个指标（延迟/精度/伤害倍率）在 TACZ: Npcs 2.1.0 只有"血量 + 事件倍率 + 索敌距离"能调；真要调精度/延迟只能改 mod 或换方案，别在 JSON 里白找。

## B-013 KubeJS 箭头函数里写 `const` 会运行时抛 `redeclaration of var`（2026-12-11）
- 现象：`/reload` 后日志显示 `npc_balance.js loaded`，但玩家第一次中弹就报
  `TypeError: redeclaration of var victim: at line number 22`，伤害倍率完全没生效。
- 根因：本版 Rhino（KubeJS 2001.6.5-build.26 自带）把箭头函数体内的局部声明塞进了外层作用域；
  `event => { const victim = ... }` 每次事件都重新声明一次 `const victim`，直接抛错。
- 修复：改成传统 `function goshOnLivingHurt(event) {...}` 具名函数 + 函数体内只用 `var`；
  注册写成 `ForgeEvents.onEvent('...', goshOnLivingHurt)`。
- 校验：`tools/phase1_audit.py` 新增 lint——箭头函数体内出现 `const`/`let` 直接报错。
- 教训：KubeJS 脚本"加载成功"不等于"能跑"；凡是用事件回调，必须实机触发一次看日志。
  另外 `ForgeEvents` 的入参可能是裸 Java 对象，也可能是 KubeJS 包装对象，
  判断"是不是玩家"要三重兜底：`isPlayer()` / `type === 'minecraft:player'` / 类名 `ServerPlayer`。

## B-014 `item replace ... <count>` 超过物品 stack_size 会让整个函数加载失败（2026-12-11）
- 现象：`build_safehouse` 只执行了 3 条命令就停住，安全屋家具一件没生成；`/reload` 日志：
  `Whilst parsing command on line 84: 物品数量不能超过64，实际为120 at position 71: ...tacz:ammo{AmmoId:"tacz:9mm"} <--`
- 根因：`item replace` 的 count 是**单格数量**，不能超过该物品的 `stack_size`；
  弹药上限不是 64——30_06=36、9mm=60、12g=36、762x39=60。第 84 行 9mm 写了 120，
  解析阶段就失败 → `Failed to load function gosh:chapter1/safehouse_kit` → 后面所有 setblock 都没跑。
- 修复：供给箱改为 30_06×36 / 9mm×60 / 12g×36 / 762x39×60；`give` 不受此限（会自动拆栈）。
- 校验：`tools/phase1_audit.py` 新增规则——按弹药 index 的 `stack_size` 校验 container 数量，
  同时校验 NBT 里 `Count:` ≤ 64。已用"故意写 120"回归验证，能准确报出 `container.6`。
- 教训：mcfunction 是"整文件解析"，一行写错整段都不执行；容器发弹要按 stack_size 分格，
  不能按"想要多少发"直接写。

## B-015 兵种掉落表引用不存在的弹药 id（2026-12-11）
- 现象：`data/tacznpcs/loot_tables/entities/npc.json` 第三档掉 `AmmoId:"tacz:308"`，本图没有 .308 枪。
- 根因：早期照抄其他整合包的兵种掉落表，未按本图 5 把枪的弹药（30_06 / 9mm / 12g / 762x39）核对。
- 修复：改成 `tacz:30_06`。
- 校验：`tools/phase1_audit.py` 新增——扫描数据包内所有 JSON 里的 `AmmoId` / `AttachmentId`，
  必须存在于枪包 index。教训：任何跨文件引用的 id 都要有校验脚本兜着，靠肉眼一定会漏。
## B-016 手枪配件「装不上」但游戏不报错（2026-12-11）
- 现象：`give_kit` / 展示柜里的 M9A4 带了 `muzzle_silencer_phantom_s1`，进游戏打开改装台却看不到消音器，
  枪口也没有模型——没有任何报错，命令执行也成功。
- 根因：`allow_attachments` 里写的是 **tag 引用**（如 `#tacz:muzzle`、`#tacz:pistol_muzzle`），
  而 `tacz:muzzle_silencer_phantom_s1` 只在通用 `#tacz:muzzle` 里，不在 `#tacz:pistol_muzzle` 里；
  手枪能装的消音器只有 mirage / ptilopsis / wraith 三款。
  TaCZ 遇到不匹配的配件是**静默丢弃**（`GunItemDataAccessor` 只校验 id 存在，不校验 allow 列表）。
- 修复：M9A4 改用 `tacz:muzzle_silencer_wraith`（safehouse 展示柜 + 补给箱 container.1、give_kit 手枪行）；
  备用配件补 `tacz:muzzle_silencer_wraith`（give_kit 多发一个，safehouse 放 container.13）。
- 校验：`tools/phase1_audit.py` 新增「枪 → 配件合法性」检查——递归展开
  `tacz_tags/attachments/allow_attachments/<枪>.json` 里的 `#tacz:xxx` tag，再按一行内每个
  `GunId:"..."` 切段，逐把核对 `AttachmentXXX` 里的 `AttachmentId`。展示柜一行放两把枪时
  必须按 GunId 位置切段，否则会把第二把枪的配件误判给第一把（首版就误报过 m700）。
- 教训：NBT 里的 id 存在 ≠ 这件装备能装；凡「列表/tag 白名单」类校验，必须在脚本里主动模拟，
  游戏端不会帮你报错。

## B-017 NPC 的枪带 9999 发，掉落后玩家捡到 = 无限子弹（2026-12-11，权衡未改）
- 现象：兵种掉落表为让 NPC 持续开火写了 `GunCurrentAmmoCount:9999`（B-009），
  但玩家 0.5% 捡起后这个 NBT 原样保留：HUD 显示 9999，可以连打不换弹。
- 根因：TaCZ Npcs 的 `consumesAmmoOrNot()` 对非玩家返回 true，NPC 没有弹药物品就只打一梭子，
  所以当初用 9999 绕过；而拾取逻辑不会清洗这个字段。
- 现状：**未改数值**（属玩法权衡），两个可选方案：
  ① 更干净：模板里主手 `dropChances.mainhand = 0`，只掉弹药不掉枪，彻底没有无限弹；
  ② 接受彩蛋：把掉落率从 5% 降到 0.5% 以下（现状已是 0.5%）。
- 教训：为"A 角色"写的 NBT 会在"B 角色"身上生效；跨角色复用的物品数据要想清楚落地后果。
## B-018 安全屋每 tick 清理把掉落物和制造成品一起清掉了（2026-12-11）
- 现象：站在安全屋里用枪械工作台，点「制造」没有任何反应（物品不出现、材料也不扣）；
  同一个工作台放到安全屋外就能正常造。用户一度以为「安全屋里的台子被放坏了」。
- 根因：`data/gosh/functions/tick.mcfunction` 的安全区清理是
  `execute as @e[...] if data entity @s Health unless entity @s[type=minecraft:player] unless entity @s[type=minecraft:armor_stand] run kill @s`，
  本意只清怪物。但原版 `ItemEntity` 的 NBT 里本来就有 `Health`（丢进岩浆烧毁用的字段），
  于是**掉在地上的物品也满足条件**，被每 tick 秒清。而 `GunSmithTableMenu.doCraft` 的成品是
  `new ItemEntity(...)` 直接掉在玩家脚下的 —— 生成当 tick 就被这条命令杀掉，表现为「点制造没反应」。
- 为什么屋外正常：屋外不在安全区，清理命令覆盖不到，成品能活下来。
- 修法：清理条件加 `unless data entity @s Item`（ItemEntity 与 ItemFrame 都带 `Item` 复合标签）。
  现在只清有 `Health` 且不带 `Item` 且不是玩家/盔甲架的实体。
- 校验：`tools/phase1_audit.py` 新增 `check_kill_filters`——任何 `kill @s` 若用了
  `if data entity @s Health` 却没排除 `Item`，直接报错。回归自测：旧行命中、新行不命中。
- 教训：`if data entity @s Health` 不能当「是不是活物」用；NBT 判据要对着实际存档数据验，
  而不是按直觉。这条 bug 同时解释了「安全屋里丢东西捡不回来」的症状。

## B-019 `default` NPC 模板里两个低级笔误（2026-12-11，交付审计发现，未改）
- `instance/config/tacznpc_loadouts.json` 的 `default` 模板：
  - `"primary": "%tacz:glock_17"` —— 多了一个 `%` 前缀，枪 id 应该是 `tacz:glock_17`；
  - `"opposed": ["monster"]` —— `monster` 不是 `tacznpc_factions.json` 里的势力（已修：新增 `monsters` 势力并改指它）。
- 影响面：我们所有生成函数都显式传 `template:`，`default` 只在裸 `summon tacznpcs:npc`（不写 template）时生效，
  阶段1不受影响；`primary` 的 `%` 语义（是不是"随机池"标记）没在反编译里坐实，先不动。
- 教训：配置文件里的 id 也要进自动化校验（`phase1_audit.py` 现在会查模板 → 战利品表、模板 → 势力）。

## B-020 安全屋生成函数整体加载失败：SNBT 里未加引号的 `ns:path`（2026-12-11，已修）
- 症状：`/function gosh:debug/build_safehouse` 只回 3 条命令、房子不出现；`/function gosh:chapter1/give_kit`
  也不生效。日志：`Failed to load function gosh:chapter1/safehouse_kit` →
  `Whilst parsing command on line 79: 缺少"}" at position 38: ...ockId:tacz`。
- 根因：1.20.1 的 SNBT **无引号字符串只允许 `[A-Za-z0-9_.+-]`，冒号不在其中**。快照工具把
  `BlockId:tacz:gun_smith_table`、`id:tacz:modern_kinetic_gun`、`GunId:tacz:m700` 写成了裸值，
  解析到 `tacz` 就断，整个函数（不是单条命令）加载失败。所以自 58e6dae 起安全屋从没生成成功过。
- 修法：`tools/snapshot_safehouse.py` 的 `_BARE` 正则去掉 `:`；已生成的 kit 用
  `tools/fix_snbt_quotes.py --fix` 批量加引号（本次 57 处）。
- 校验：`tools/phase1_audit.py` 新增规则——任何 `key:ns:path` 形式未加引号直接 FAIL。
- 教训：mcfunction 是「函数级原子加载」，一条语法错整份作废；改生成的函数必须**实机 `/reload` 看日志**，
  不能只看脚本 stdout 的"已写入"。

## B-021 `execute if score ... < @s ...` 在 1.20.1 不合法：警报永远不会响（2026-12-11，已修）
- 症状：`Failed to load function gosh:chapter1/alarm_tick` → `Whilst parsing command on line 17: 不正确的参数`；
  即使枪声触发，警报也永远不会进入激活态。
- 根因：1.20.1 的 `execute if score` 只接受比较符两侧都是字面量（`if score A obj matches 1..` 或
  `if score A obj = B obj`），`<`/`>` 是 1.20.2 才加的。
- 修法：改成差值法——先把 `gosh.ammo_prev` 抄进 `gosh.diff`，再从 diff 里减掉当前 `gosh.ammo`，
  用 `if score @s gosh.diff matches 1..` 判"这一 tick 少了一发以上"；`init.mcfunction` 新增 `gosh.diff` 计分项。
- 校验：`tools/phase1_audit.py` 新增规则——`if score ... <|> ...` 直接 FAIL。
- 教训：写命令前先在 1.20.1 命令树上确认语法版本；这类错误同样是函数级作废。

## B-022 守军被安全区每 tick 秒杀：`garrison` 刷了又没（2026-12-12，已修）
- 症状：`/function gosh:module/garrison` 提示刷了 4 人，屋里却一个都没有。
- 根因：`gosh:tick` 的安全区清理规则是「有 `Health` 且不是玩家/掉落物/盔甲架就 kill」，守军刷在 ±2 格正好在区内。
- 修法：清理规则加 `unless entity @s[tag=gosh.guard]`；`garrison` 刷完给守军打 `gosh.guard` 标签；`clear_scene` 也排除 `tag=gosh.guard`。

## B-023 文档写了「蹲下 15% 概率」「生成环上限 20」，代码里都没有（2026-12-12，已修）
- 症状：按彩排文档第 2 轮第 4 步蹲着走，敌人照样刷；8 个测试点全触发时一次能刷 32 人。
- 修法：① 删除 15% 说法（生成环只按距离判定，蹲下无加成）；② `engine.mcfunction` 顶部用 `gosh.count` 统计敌对 NPC，`≥17` 时这轮不再刷（每队 4 人 → 最多到 20）。

## B-024 换枪/换弹那一帧被当成「开了一枪」→ 误拉警报（2026-12-12，已修）
- 症状：带消音器换枪，48 格内有敌人时偶尔报警。
- 根因：`alarm_tick` 只比较 `ammo_prev - ammo`，换枪时弹数从 17 变 0 也算「少了一发」。
- 修法：新增 `gosh.slot`/`gosh.slot_prev`/`gosh.hadprev`/`gosh.switch`，只有「上 tick 也持枪 + 手持槽没换」才做差分；换槽当帧重新同步。

## B-025 `gosh.fresh` 标签残留可能把旧 NPC 误标成小队（2026-12-12，已修）
- 症状：`spawn_stage0` / `here_*` 刷的 NPC 永久带 `gosh.fresh`；之后 10 格内刷小队时会被 `spawn_ptN` 的 `distance=..10` 选中，误打 `gosh.squad_ptN`，导致该点永不刷新。
- 修法：`spawn_stage0`、`_alarm_start` 末尾统一 `tag @e[tag=gosh.fresh] remove gosh.fresh`；`here_*` 原本已有。
