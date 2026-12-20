# gosh_spawn · 0.1 关卡刷新

**未检验**。Minecraft Java 1.20.1、Forge 47.4.29、数据包格式 15。自动启用，必需 [Core](../gosh_core/) 和 [Enemy 1.2](../gosh_enemy/README.md)。[Chapter 0.2](../待检验gosh_chapter/README.md) 是可选依赖，正式出兵需要它同步授权。缺少章节包时只能查配置和预检。

## 安装与预检

只在独立副本安装。沿用原有大厅、安全屋和整备包，替换旧 Enemy，加入 Spawn 和章节草稿。先按敌人包说明确认实例已装齐正式模板并重启，再执行 `/function gosh_enemy:api/test/register_actors`。模板未登记会返回 `missing_template`，不会自动替换成白盒兵。

```mcfunction
/data modify storage gosh_protocol:call packet set value {scene:"s1"}
/function gosh_spawn:api/prepare_scene
/data get storage gosh_protocol:call result
```

将场景换成 `s2` 可独立检查货仓。出车后查看进度用 `api/query`，参数同上。结果含工作片区、轮次、暂停状态和最近一轮扫描的生成数、剩余数、失败明细。预检成功只表示数据包检查通过，NPC 模板最终由模组在生成时验证。

## 配置点位

[配置目录](data/gosh_spawn/functions/internal/config/)按片区分组。每区的 `load.mcfunction` 写入边界、触发方式、活动范围、增援入口与编组，并逐个加载普通点。坐标以[加油站](../../docs/scene1-points.md)与[货仓](../../docs/scene2-points.md)为准。

- 每个普通点一个文件，如 [Static](data/gosh_spawn/functions/internal/config/1a/s1a_static.mcfunction)。保留稳定 `id`，按需改 `actor_id`、`count`、`pos`、`rot`、`post`、`required`。室内可另配整数 `distance`。文件调整后执行 `/reload`。任务必需身份由对应区的 `required.mcfunction` 校验。
- `count` 为 1～32。第一人按配置落位，其他成员尝试中心或相邻的安全空位。人数超过可用位置时分批重试。每个成员按点号和序号独立确认，已消耗的序号本轮不再生成。
- 进场与警戒设计见 [GDD](../../docs/03-gdd.md#刷新与警戒)。外场不查距离，室内只查已授权片区。1B 首次经过楼梯底后才检查距离。重载保留通过记录，区块未就绪和容量不足均在后续有效扫描时重试。

## 游戏内调节

每次先写 `packet`，再调用 `api/tune` 并查看 `result`。查询、修改和复位都不需要重载。下一次检测生效，重登保留。

```mcfunction
/data modify storage gosh_protocol:call packet set value {zone:"1b",point_id:"s1b_cellar",distance:22}
/function gosh_spawn:api/tune
/data get storage gosh_protocol:call result
```

| packet 示例 | 作用 |
|---|---|
| `{}` 或 `{distance:18}` | 查询或修改全局室内距离。允许整数 1～512 格 |
| `{zone:"1b",distance:20}` | 调整室内片区 |
| `{zone:"1b",point_id:"s1b_cellar"}` | 查询单点有效距离与来源。优先级为游戏内单点、文件单点、片区、默认 |
| `{zone:"1b",point_id:"s1b_cellar",reset:1b}` | 清除单点覆盖。省略点号清除该区距离和边界覆盖，只有 `reset:1b` 时恢复全局默认 |
| `{zone:"1b",bounds:[{min:[-46,-15,-514],max:[20,-4,-417]}]}` | 替换目标区全部检测盒。下界包含、上界排除。多盒片区要一次给全，先查询原值 |

## 调度接口

所有调用经 `storage gosh_protocol:call` 的 `packet` 和 `result`。生命周期入口为 `api/enable`、`api/disable` 和 `api/status`。刷新进度保存在 `gosh_spawn:state`，其他包只走公开接口。

| 接口 | 用途 |
|---|---|
| `api/prepare_scene` | 给出 `scene`。预检两区、必需身份、模板和名额，返回轮次与清场代号 |
| `api/set_zone_state` | Chapter 传入 `run_id,scene,zone,round,clear_epoch,op`。新授权切换并立即扫描，同一指令只续扫，`off` 停刷。回执含新的 `context.zone_epoch` |
| `api/scan` | 仅接受 Chapter 当前有效指令，不切区 |
| `api/set_paused` | `{paused:1b}` 暂停生成，`{paused:0b}` 恢复。保留成员和消耗 |
| `api/query` | `{scene:"s1"}` 或 `{scene:"s2"}`。查询上下文与关卡记录 |
| `api/request_reinforce` | 回传当前完整 `context`，可加 `power_cut` 或 `alert_only`。按当前区编组调用 Enemy，同关同轮一波。枪声和警报来源仍待接入 |
