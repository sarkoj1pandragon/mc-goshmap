# gosh_loadout · 204 室整备（v1.3）

**想快点出发？** 右键 204 室东墙上的任意一把枪，在聊天栏点一个预设，再去东南角的补给桌拿齐东西，就能去门口找黑车了。

## 玩家流程

1. **选难度。** 在起始小屋里选，默认是普通。难度会影响你能拿多少备弹和[急救包](../gosh_checkpoint/README.md#玩法)。204 室里不能改难度。
2. **选两把枪。** 可以直接点「潜行暗杀」「室内清房」或「全能突击」。想自己搭配，就在「槽 1」和「槽 2」各点一把。选了另一栏已有的枪，两把枪会连配件一起对调。
3. **换配件。** 面板上只会列出这把枪能装的配件。改配件会保留枪里的子弹、射击模式和其他标记，备弹也不变。如果原枪已经丢了，系统会重新发枪。
4. **拿补给。** 聊天面板里的补给按钮只补备弹。想连急救包一起拿，去右键东南角的补给桌。

按钮点了没反应，就走回东墙，靠近枪架再右键一次。普通玩家不用管理员权限。离开房间、离枪架超过 8 格或重载后，之前的按钮会失效。

出发前，背包里要有至少一把刚才选好的配发枪。只捡了地上的同款枪，车门检查可能过不了。到了货仓还能在车旁[换配装](../gosh_chapter/README.md#真实跳关与调试面板)，离车超过 8 格就不能再换了。

## 游戏内备弹额度（默认表，支持在线调试）

备弹就是背包里用来换弹的子弹，枪里装好的子弹另算。比如普通难度带 M9A4 和 MP5A5，两把枪用同一种子弹，一共能领 60 + 120 = **180 发**。身上还剩 50 发，就再补 130 发。

| 展示位 | 游戏物品 | 简单 · 充裕 (`t1`) | 普通 · 标准 (`t2`) | 困难 · 紧凑 (`t3`) |
|---|---|---:|---:|---:|
| 1 | M700 | 72 | 36 | 20 |
| 2 | M9A4 | 120 | 60 | 36 |
| 3 | MP5A5 | 180 | 120 | 60 |
| 4 | M870 | 72 | 36 | 20 |
| 5 | AK47 | 180 | 120 | 60 |

**补给和重试检查点都按弹种只补不足。** 两把枪共用一种弹药时，先合计额度，再和背包及副手里的散装备弹比较。低于额度就补到额度，等于或超过就原样保留。没装备对应枪械的子弹也保留。枪膛、弹匣和弹药盒里的子弹不计入散装备弹。

例如，按默认困难档带 AK-47 和 M870，身上有 103 发 7.62×39 和 4 发 12 号弹。重试后，7.62×39 仍有 103 发，12 号弹补 16 发到 20 发。再重试一次也不会多发。

换枪、选预设或从死亡菜单重新开始任务，仍会按当前配装重新结算这四种弹药，清掉用不上的口径并扣回超额部分。

## 管理员与跨包接口

只想在 204 室选枪，读到这里就够了。下面是单独装包和调数值时用的。

本包运行在 Minecraft Java 1.20.1、Forge 47.4.29、TaCZ 1.2.0-hotfix2 和默认枪包 `tacz_default_gun` 上，数据包格式 `pack_format: 15`。将 [gosh_core](../gosh_core/) 和本包放入测试世界的 `datapacks/`，执行 `/reload`。要用房间里的枪架和补给桌，还需安装[安全屋](../gosh_safehouse/README.md)。

本包自动启用（`mode: "auto"`）。必需依赖是 `required: ["gosh_core"]`，可选依赖是 `optional: ["gosh_chapter", "gosh_safehouse"]`。聊天按钮通过 `/trigger gosh_lo` 执行，绑定打开面板时的交互位置。非创造模式还要求玩家在同一维度，距离不超过 8 格。

额度保存在持久化存储 `gosh_loadout:state quotas.{t1,t2,t3}.{m700,m9a4,mp5a5,m870,ak47}` 中，重载与重登保留。测试时可用 `/function gosh_loadout:api/debug_ammo` 打开调试面板按档位微调并立即重算背包备弹。

以下名称均以 `/function gosh_loadout:api/` 为前缀。涉及背包的调用必须以目标玩家为执行者。单人进度由全世界共享一份。

| 入口 | 行为 |
|---|---|
| `status`、`enable`、`disable` | 查询、启用、停用。启停通过 `#gosh_loadout:on_state_change` 通知安全屋刷新展示 |
| `open`、`close_session` | 在执行位置开面板或撤销整备会话 |
| `resupply` | 按现有选择只补差额。安全屋传入 `{from:"motel_204"}`，其他场景由调用方管理领取条件 |
| `restore_loadout` | 关闭会话，按保存的配装与难度重建枪械、装满弹匣并保留锁定状态。默认将备弹重置到额度。传入 `keep_surplus:1b` 时只补缺少的备弹，可与 `reserve_slot:1b` 同用。当前结算会清除玩家 8 格内带本包发行标记的掉落枪，不等同于保留掉落物的检查点回档 |
| `clear` | 清空正式配装、正式配发物品和四类备弹；难度由独立接口调整，不能将 `clear` 当成章节重置 |
| `give_kit` | 管理员调试套装，预留 15 格。包含五件未锁定的调试物品、四类标准备弹和四个备用配件。调试物品没有正式发放标记，不通过出车校验 |
| `set_difficulty`（兼 `set_ammo_tier`） | 补给难度控制接口（同时注册到 `#gosh_hub:loadout_set_difficulty` 供起始小屋解耦调用）。传入 `{query:1b}` 查询；或传 `{difficulty:"peaceful"\|"easy"\|"normal"\|"hard"}`、`{difficulty:0\|1\|2\|3}`、`{tier:1\|2\|3}`（`peaceful`/`0` 映射至 `1` 充裕），可选 `{force:1b}` 忽略锁定与阶段守卫。返回 `{ok,tier,difficulty,locked}`（失败附 `reason`）。另提供快捷命令 `set_difficulty/easy`、`normal`、`hard`、`query`（展示聊天提示后自动清理 `result`） |
| `debug_ammo` | 管理员各档备弹调试面板（可切换 `t1`/`t2`/`t3` 档位、增减或精确改值、强制切档测试及重置默认）。子命令：`debug_ammo/t1`、`t2`、`t3`、`apply`（需以玩家为执行者，不换枪，按新额度立即重算背包备弹）、`reset`（全部恢复默认） |
| `lock_difficulty`、`unlock_difficulty`、`reset_difficulty` | 出车后 Chapter 锁定难度，返回 204 室或小屋时解锁。单独调用 `reset_difficulty` 可恢复普通并解锁。三者都会关闭整备面板 |
| `check_ready` | 查询实际背包。至少一件正式配发物品与已选型号匹配才返回 `ready:1b` |
| `provide_rack` | 返回 `{ok:1b,rack:{g1:…,g2:…,g3:…,g4:…,g5:…}}`，每项为展示用物品栈，实体由安全屋管理 |

正式配装、配件、补给档位、各档调试备弹表与锁定状态保存在 `gosh_loadout:state`。重载、重新进入世界、停用再启用会保留这些值并撤销旧会话。注册回调为 `register`、`resolve`、`publish`、`report`，由总管调度。

| 数据位置 / 标记 | 说明 |
|---|---|
| `gosh_loadout:runtime` | 运行状态、可选依赖缺失/未启用清单及聊天面板临时参数 |
| `gosh_loadout:state` | 启用偏好、已选双槽配装、配件、`quotas` 各档备弹表、难度档位与 `locked` 状态 |
| `gosh_loadout:work` | 背包快照、容量验算与跨包调用临时工作区 |
| `gosh.lo.tmp`、`gosh.lo.session`、`gosh_lo` | 临时计算、玩家会话编号与 `/trigger gosh_lo` 面板按钮触发器 |
| 正式枪械 NBT 标记 | `gosh_loadout_issued:1b`、`gosh_loadout_slot:1b\|2b`、`AttachmentLock:1b`（出车校验与清理掉落枪均识别此发行标记） |

### 起始小屋难度对接约定

- 起始小屋 `gosh_hub` 1.3 已声明空函数标签 `data/gosh_hub/tags/functions/loadout_set_difficulty.json`（`{"values":[]}`），并在确认 `gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}]` 后写入 `packet` 并调用 `#gosh_hub:loadout_set_difficulty`（本包已自动挂载 `gosh_loadout:api/set_difficulty`）。
- 可直接传入 `{from:"gosh_hub",difficulty:"easy"|"normal"|"hard"|"peaceful"}`，或直接把 `#gosh gosh.cfg.diff` 的数值 `0..3` 写入 `packet.difficulty`。未锁定且尚未开章或处于阶段 0 时可调整，锁定后返回 `{ok:0b,reason:"locked",...}`。

### 章节与检查点约定

[章节真实跳关](../gosh_chapter/README.md#真实跳关与调试面板)进入货仓整备区时，只有阶段查询同时返回 `stage:30` 和 `can_equip:1b` 才放行打开面板和换装操作。每次点击重新检查权限。此时难度仍锁定，隐藏并拒绝手动补足备弹。换枪与预设沿用现有背包结算规则。

- 同步参数和结果使用 `gosh_protocol:call` 的 `packet` 与 `result`。调用前清旧结果，接收方复制参数后清槽，读取结果后由调用方清理两个字段。不要让倒计时占用通道。
- 本包在安全屋侧挂载了 5 条已生效函数标签：`#gosh_safehouse:loadout_open`（`api/open`）、`#gosh_safehouse:loadout_resupply`（`api/resupply`）、`#gosh_safehouse:loadout_check_ready`（`api/check_ready`）、`#gosh_safehouse:loadout_provide_rack`（`api/provide_rack`）与 `#gosh_safehouse:loadout_close_session`（`api/close_session`）；自身提供 `#gosh_loadout:on_state_change`（供安全屋刷新展示）。
- 章节包（仓库内未检验草稿）挂载 `#gosh_loadout:query_stage` 与 `#gosh_safehouse:chapter_query_stage`。返回 `{ok:0b,reason:"not_started"}` 时按阶段 0 放行，返回 `{ok:1b,stage:0}` 时也放行；章节激活但无有效阶段回执时禁止整备。
- 出车初检和倒计时结束时的复检使用相同规则。整备包缺失或停用时跳过。激活时只有 `{ok:1b,status:"active",ready:1b,reason:"ok"}` 表示通过。未选或实物缺失分别返回 `ready:0b` 和 `reason:"no_loadout"` 或 `"missing_in_inventory"`。无有效返回时取消出车。章节包成功切关后再锁档并调用 `gosh_safehouse:api/close_sessions`。
- 本包登记 `reserve_slot:1b` 能力。调用 `resupply` 或 `restore_loadout` 时可传 `{reserve_slot:1b,silent:1b}`，在背包预检中为另一件物品留出一格，成功时交由调用方提示。两项参数均可省略。`resupply` 成功时额外返回 `added`，值为 `1b` 表示实际补了备弹。
- [检查点包](../gosh_checkpoint/README.md)通过公开接口查询难度、补差额或按当前配装恢复。空间不足、物品仍在合成栏或光标、回写校验失败时返回 `ok:0b`，调用方不应消耗领取机会。

### 背包结算

`internal/settle/run` 从玩家 Inventory 建立快照。主背包只统计 0 至 35 号格，副手物品计入总持有量。四类备弹按物品类型和 `AmmoId` 统计，不区分来源。逐组计算可合并余量和能释放的完整格，先检查容量再写入。替换物品和有变化的备弹保留原始槽号、数量和标签，失败时按原槽恢复。验证通过才提交配装，并只清理玩家周围 8 格内带本包发放标记的枪械掉落物。

1.20.1 使用字面量分组和二进制拆数。战利品表用 `copy_nbt` 的 `target: "{}"` 匹配根标签，空字符串会生成没有节点的路径。数据包不使用函数宏。
