# gosh_spawn · 0.1 关卡刷新

**未检验**。Minecraft Java 1.20.1、Forge 47.4.29、数据包格式 15。自动启用，必需 [Core](../gosh_core/) 和 [Enemy 1.3](../gosh_enemy/README.md)。[Chapter 0.3](../gosh_chapter/README.md) 是可选依赖，正式出兵需要它同步授权。缺少章节包时只能查配置和预检。

## 安装与预检

只在独立副本安装。沿用原有大厅、安全屋和整备包，替换旧 Enemy，加入 Spawn 和章节草稿。先按敌人包说明确认实例已装齐正式模板并重启，再执行 `/function gosh_enemy:api/test/register_actors`。模板未登记会返回 `missing_template`，不会自动替换成白盒兵。

```mcfunction
/data modify storage gosh_protocol:call packet set value {scene:"s1"}
/function gosh_spawn:api/prepare_scene
/data get storage gosh_protocol:call result
```

将场景换成 `s2` 可独立检查货仓。出车后查看进度用 `api/query`，参数同上。结果含工作片区、轮次、暂停状态和最近一轮扫描的生成数、剩余数、失败明细。预检成功只表示数据包检查通过，NPC 模板最终由模组在生成时验证。

## 用行动手册重新开始

正式进入 204 室时，本局玩家会收到《第一章 · 行动手册》。手持手册右键打开，点击「重新开始」，再点聊天栏里的「确认重开」。忽略提示即可取消。确认在 600 个游戏刻内有效，约 30 秒。两步都可由普通玩家点击完成。背包满时，聊天栏会提供「领取行动手册」和「重新开始」两个按钮。

确认后，当前片区停止刷新，旧局敌人按原有规则清退。玩家回到起始小屋南门外，面朝大门。个人重生点随之更新。重开成功时，章节包收回行动手册和[彩蛋装备](../gosh_chapter/README.md#彩蛋装备)，[机关包收回旧局任务物品](../gosh_interact/README.md#手册重开时收回任务物品)。普通装备、剩余散装弹药和所选难度保留。章节包还会尝试恢复玻璃并清理已加载的地面掉落物。难度恢复可调整状态，不自动补给。要再玩一局，请进入小屋，在终端开始第一章，回 204 室整备后再出车。刷新距离、暂停设置和白盒场景保持原样。

管理员仍可执行 `/function gosh_spawn:api/restart` 发起同一流程。若提示 `busy`，请等转场结束或退出调试模式。若提示 `hub_unavailable`，请检查小屋标记、门前木板和上方两格净空。中途失败可在恢复服务后重新用手册确认，详见 [章节重开流程](../gosh_chapter/README.md#重开与个人重生点)。

## 配置点位

[主仓 47 号巡线工](../../docs/第一章/scene2-points.md)从箱顶朝西南俯看入口。刷新时设置站位和初始朝向，转头、接敌和[高点视距](../gosh_enemy/README.md#哨兵视野)由敌人包和巡逻脚本处理。

场景二的[清洁工](../gosh_enemy/README.md#清洁工伏击)由 Chapter 和 Enemy 单独管理。清退 2A 时保留他，两个片区的普通点数和增援编组均不变。不要把装卸口 #20 再加到 `points` 或 `wave`。

[配置目录](data/gosh_spawn/functions/internal/config/)按片区分组。每区的 `load.mcfunction` 写入边界、触发方式、活动范围、增援入口与编组，并逐个加载普通点。坐标以[加油站](../../docs/第一章/scene1-points.md)与[货仓](../../docs/第一章/scene2-points.md)为准。

- 每个普通点一个文件。1A 停用旧天线点，改用 [Static 西](data/gosh_spawn/functions/internal/config/1a/s1a_static_w.mcfunction)、[Static 东](data/gosh_spawn/functions/internal/config/1a/s1a_static_e.mcfunction) 和 [Spider 广告牌](data/gosh_spawn/functions/internal/config/1a/s1a_spider.mcfunction)，各一人。保留稳定 `id`，按需改 `actor_id`、`count`、`pos`、`rot`、`post`、`required`。文件调整后执行 `/reload`。任务必需身份由对应区的 `required.mcfunction` 校验。
- `patrol` 填唯一的 `gosh.path.<点位 id>` 标签。场景一编辑器新增的地上、地下点和货仓点由 [Enemy 路线调度](../gosh_enemy/data/gosh_enemy/functions/internal/route/)驱动。已有场景一巡逻仍用 [KubeJS](../../kubejs/README.md#新增巡逻路线)。广告牌哨兵用 `watch_z` 指定触发完整视野的 Z 坐标。
- 启用 1A 时向 Enemy 传入 `must:0`，地上成员在进入 1B 前清退。1B 为 White 和 Cuff 保留两个必需名额。
- 当前 1A、1B、2A、2B 分别为 24、7、7、12 个常驻点。新增点见[加油站](../../docs/第一章/scene1-points.md)和[货仓](../../docs/第一章/scene2-points.md)的红羊毛标牌表。离开 CP-30 整备区启动外围，实际刷卡穿门后才启动主仓。屠夫随主仓一起生成，炸门时不会再刷一个。
- 防爆闸室暗哨 [`s2b_vestibule`](data/gosh_spawn/functions/internal/config/2b/s2b_vestibule.mcfunction) 使用 `hold`，在红标所在格内靠近北侧开口，透过窄缝看向 C4。导入编辑器路线时保留[暗哨在掩体内的偏移和朝向](../../docs/第一章/scene2-points.md)，不要自动吸附到方块中心。
- `count` 为 1～32。第一人按配置落位，其他成员尝试中心或相邻的安全空位。人数超过可用位置时分批重试。每个成员按点号和序号独立确认，已消耗的序号本轮不再生成。
- 四个片区都用 `enter`。玩家进入已授权区域后，一次扫描会尝试该区所有未消耗成员，1B 还需先通过楼梯底。区块未加载、站位受阻或名额不足时只重试失败的成员。折返、重登和重载不会复活本轮已击杀的敌人。增援单独等待[警报](../gosh_alarm/README.md)。

## 游戏内调节

每次先写 `packet`，再调用 `api/tune` 并查看 `result`。查询、修改和复位都不需要重载。下一次检测生效，重登保留。

```mcfunction
/data modify storage gosh_protocol:call packet set value {zone:"1b"}
/function gosh_spawn:api/tune
/data get storage gosh_protocol:call result
```

| packet 示例 | 作用 |
|---|---|
| `{zone:"1b"}` | 查看地下片区当前边界。四区都用 `enter`，没有单点生成距离 |
| `{zone:"1b",reset:1b}` | 清除该区覆盖。只传 `{reset:1b}` 时恢复全局默认 |
| `{}` 或 `{distance:18}` | 查询或设置备用的全局距离，仅供 `distance` 模式使用，对现有四区无效 |
| 现有片区携带 `distance` 或 `point_id` | 返回 `invalid_settings`。要调整进区范围请使用 `bounds` |
| `{zone:"1b",bounds:[{min:[-46,-15,-514],max:[20,-4,-417]}]}` | 替换目标区全部检测盒。下界包含、上界排除。多盒片区要一次给全，先查询原值 |

## 调度接口

所有调用经 `storage gosh_protocol:call` 的 `packet` 和 `result`。生命周期入口为 `api/enable`、`api/disable` 和 `api/status`。刷新进度保存在 `gosh_spawn:state`，其他包只走公开接口。

| 接口 | 用途 |
|---|---|
| `api/restart`、`api/restart_confirm` | 分别请求和确认重开。手册与聊天按钮通过触发器调用，Chapter 校验后执行 |
| `api/prepare_scene` | 给出 `scene`。预检两区、必需身份、模板和名额，返回轮次与清场代号 |
| `api/set_zone_state` | Chapter 传入 `run_id,scene,zone,round,clear_epoch,op`。新授权切换并立即扫描，同一指令只续扫，`off` 停刷。回执含新的 `context.zone_epoch` |
| `api/scan` | 仅接受 Chapter 当前有效指令，不切区 |
| `api/set_paused` | `{paused:1b}` 暂停生成，`{paused:0b}` 恢复。保留成员和消耗 |
| `api/query` | `{scene:"s1"}` 或 `{scene:"s2"}`。查询上下文与关卡记录 |
| `api/request_reinforce` | 回传当前完整 `context`，可加 `power_cut` 或 `alert_only`。按当前区编组调用 Enemy，同关同轮一波。[Alarm](../gosh_alarm/README.md) 已接入普通和强制警报 |
| `api/observe_zone` | 查询当前片区及玩家是否在界内，供 Alarm 核对 `context` 和 `inside` |
