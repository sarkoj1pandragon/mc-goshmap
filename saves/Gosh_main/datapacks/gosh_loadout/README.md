# gosh_loadout · 204 室整备（v1.2）

适用于 Minecraft Java 1.20.1 单人地图，数据包格式 `pack_format: 15`，启用模式 `mode: "auto"`。运行环境为 Forge 47.4.29、TaCZ 1.2.0-hotfix2 和默认内容包 `tacz_default_gun`。必选依赖为 [gosh_core](../gosh_core/)（`required: ["gosh_core"]`），可选依赖为 `["gosh_chapter", "gosh_safehouse"]`；将总管与本包复制到世界的 `datapacks/`，安装 [gosh_safehouse](../gosh_safehouse/README.md) 可使用 204 室的实际交互点。进入世界后执行 `/reload`。

## 玩家流程

1. 补给难度由起始小屋的难度控制功能通过 `gosh_loadout:api/set_difficulty` 接口统一调整（普通为默认值），安全屋不再单独改档。档位只影响之后的备弹结算。
2. 右键东墙任一展示位，在聊天面板点选槽 1 和槽 2。两个槽位可自由组合，不能重复。选择另一个槽位已有的型号时，两槽和各自的配件一起交换。
3. 可选潜行暗杀、室内清房、全能突击三个预设。面板只展示对应物品支持的选项。换配件保留原物品的弹量、模式与额外标签，不补备弹。目标物品丢失时按新发处理。
4. 面板的补给按钮与东南角补给桌都只补差额。补给桌还会单独请求医疗功能。2 个战地急救包由后续的检查点包发放。

冒险模式的聊天按钮通过 `/trigger gosh_lo` 执行，无需 OP。会话绑定打开时的交互体。非创造模式要求同维度且距离不超过 8 格。章节包激活时还要得到阶段 0 的肯定答复。离屋或会话失效后，回到东墙重新打开。

## 游戏内备弹额度（默认表，支持在线调试）

| 展示位 | 游戏物品 | 简单 · 充裕 (`t1`) | 普通 · 标准 (`t2`) | 困难 · 紧凑 (`t3`) |
|---|---|---:|---:|---:|
| 1 | M700 | 72 | 36 | 20 |
| 2 | M9A4 | 120 | 60 | 36 |
| 3 | MP5A5 | 180 | 120 | 60 |
| 4 | M870 | 72 | 36 | 20 |
| 5 | AK47 | 180 | 120 | 60 |

额度保存在持久化存储 `gosh_loadout:state quotas.{t1,t2,t3}.{m700,m9a4,mp5a5,m870,ak47}` 中，重载与重登保留。测试时可用 `/function gosh_loadout:api/debug_ammo` 打开调试面板按档位微调并立即重算背包备弹。

第 2、3 个展示位的物品共用同一类备弹，两者一起选时按两行相加。普通档合计 180。换枪、选预设和检查点恢复会将四类备弹调整到目标值，包含清除废弃口径和扣减超额部分。**这四类弹药均按物品类型和 AmmoId 统计，不区分来源**，便于与关卡掉落堆叠。只补给时保留已超额的部分。

## 管理员与跨包接口

以下名称均以 `/function gosh_loadout:api/` 为前缀。涉及背包的调用必须以目标玩家为执行者。单人进度由全世界共享一份。

| 入口 | 行为 |
|---|---|
| `status`、`enable`、`disable` | 查询、启用、停用。启停通过 `#gosh_loadout:on_state_change` 通知安全屋刷新展示 |
| `open`、`close_session` | 在执行位置开面板或撤销整备会话 |
| `resupply` | 按现有选择只补差额。安全屋传入 `{from:"motel_204"}`，其他场景由调用方管理领取条件 |
| `restore_loadout` | 关闭会话，按保存的配装与难度重建实物和备弹，保留锁定状态。当前结算会清除玩家 8 格内带本包发行标记的掉落枪，不等同于保留掉落物的检查点回档 |
| `clear` | 清空正式配装、正式配发物品和四类备弹；难度由独立接口调整，不能将 `clear` 当成章节重置 |
| `give_kit` | 管理员调试套装，预留 15 格。包含五件未锁定的调试物品、四类标准备弹和四个备用配件。调试物品没有正式发放标记，不通过出车校验 |
| `set_difficulty`（兼 `set_ammo_tier`） | 补给难度控制接口（同时注册到 `#gosh_hub:loadout_set_difficulty` 供起始小屋解耦调用）。传入 `{query:1b}` 查询；或传 `{difficulty:"peaceful"\|"easy"\|"normal"\|"hard"}`、`{difficulty:0\|1\|2\|3}`、`{tier:1\|2\|3}`（`peaceful`/`0` 映射至 `1` 充裕），可选 `{force:1b}` 忽略锁定与阶段守卫。返回 `{ok,tier,difficulty,locked}`（失败附 `reason`）。另提供快捷命令 `set_difficulty/easy`、`normal`、`hard`、`query`（展示聊天提示后自动清理 `result`） |
| `debug_ammo` | 管理员各档备弹调试面板（可切换 `t1`/`t2`/`t3` 档位、增减或精确改值、强制切档测试及重置默认）。子命令：`debug_ammo/t1`、`t2`、`t3`、`apply`（需以玩家为执行者，不换枪，按新额度立即重算背包备弹）、`reset`（全部恢复默认） |
| `lock_difficulty`、`unlock_difficulty`、`reset_difficulty` | 分别锁档、解锁、重置为普通并解锁，均关闭会话；当前没有接入章节自动调用 |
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
- 可直接传入 `{from:"gosh_hub",difficulty:"easy"|"normal"|"hard"|"peaceful"}`，或直接把 `#gosh gosh.cfg.diff` 的数值 `0..3` 写入 `packet.difficulty`。未锁定且处于阶段 0 时立即生效，锁定后返回 `{ok:0b,reason:"locked",...}`。

### 章节与检查点约定

[章节真实跳关](../gosh_chapter/README.md#真实跳关与调试面板)进入货仓整备区时，只有阶段查询同时返回 `stage:30` 和 `can_equip:1b` 才放行打开面板和换装操作。每次点击重新检查权限。此时难度仍锁定，隐藏并拒绝手动补足备弹。换枪与预设沿用现有背包结算规则。

- 同步参数和结果使用 `gosh_protocol:call` 的 `packet` 与 `result`。调用前清旧结果，接收方复制参数后清槽，读取结果后由调用方清理两个字段。不要让倒计时占用通道。
- 本包在安全屋侧挂载了 5 条已生效函数标签：`#gosh_safehouse:loadout_open`（`api/open`）、`#gosh_safehouse:loadout_resupply`（`api/resupply`）、`#gosh_safehouse:loadout_check_ready`（`api/check_ready`）、`#gosh_safehouse:loadout_provide_rack`（`api/provide_rack`）与 `#gosh_safehouse:loadout_close_session`（`api/close_session`）；自身提供 `#gosh_loadout:on_state_change`（供安全屋刷新展示）。
- 章节包（仓库内未检验草稿）挂载 `#gosh_loadout:query_stage` 与 `#gosh_safehouse:chapter_query_stage`。返回 `{ok:0b,reason:"not_started"}` 时按阶段 0 放行，返回 `{ok:1b,stage:0}` 时也放行；章节激活但无有效阶段回执时禁止整备。
- 出车初检和倒计时结束时的复检使用相同规则。整备包缺失或停用时跳过。激活时只有 `{ok:1b,status:"active",ready:1b,reason:"ok"}` 表示通过。未选或实物缺失分别返回 `ready:0b` 和 `reason:"no_loadout"` 或 `"missing_in_inventory"`。无有效返回时取消出车。章节包成功切关后再锁档并调用 `gosh_safehouse:api/close_sessions`。
- 检查点医疗、限领和关内换装仍未接入。调用补给或恢复后应检查 `result.ok`。空间不足、物品仍在合成栏或光标、回写校验失败等情况返回 `ok:0b`，不应消耗领取机会。

### 背包结算

`internal/settle/run` 从玩家 Inventory 建立快照。主背包只统计 0 至 35 号格，副手物品计入总持有量。逐组计算可合并余量和能释放的完整格，先检查容量再写入。替换物品和有变化的备弹保留原始槽号、数量和标签，失败时按原槽恢复。验证通过才提交配装，并只清理玩家周围 8 格内带本包发放标记的枪械掉落物。

1.20.1 使用字面量分组和二进制拆数。战利品表用 `copy_nbt` 的 `target: "{}"` 匹配根标签，空字符串会生成没有节点的路径。数据包不使用函数宏。
