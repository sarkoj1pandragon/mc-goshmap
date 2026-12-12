# 阶段一验收清单（三轮查）

> 目的：用三轮、每轮 10 分钟，把「阶段一完整可交付」核实清楚。
> 任何一轮不过，先记到 §4 失败处理表，再提交问题。
>
> 环境准备见 [08-交接清单 §2](08-交接清单.md)。每轮开始前固定做：
> `/reload` → `/datapack list`（`gosh_safehouse` 与 5 个敌人包都 enabled）→ 干净世界（新世界，或先 `/function gosh:system/reset_checkpoint`）。

## 记录表

| 轮次 | 日期 | 结果 | 备注 |
|---|---|---|---|
| 第 1 轮 环境 / 枪械 / 打墙 |  |  |  |
| 第 2 轮 潜行 / 警报 / 增援 |  |  |  |
| 第 3 轮 阵亡回档 / 场景复原 |  |  |  |

---

## 第 1 轮：环境 + 枪械 + 打墙（约 10 分钟）

1. 进世界，`/function gosh:module/install` → 安全屋出现在脚下；东墙 3 个展示柜能看到 5 把枪，西墙 3 块挂板。
2. 潜行 + 空手点展示柜 → 柜子解锁；空手点枪可以取出、放回。
3. `/function gosh:chapter1/give_kit` → 手上 5 把枪（M700+倍镜 / M9A4+消音 / MP5+消音 / M870 / AK47+ACOG）。
4. 打空一个弹匣换弹 → 备弹按枪型扣减（30-06 用 `tacz:30_06`，不是 `.308`）。
5. 对墙连打 50 发 → **墙不掉块**；对玻璃打 → 玻璃碎。
6. 对 TaCZ 工作台点右键 → 能打开、能修理枪（`chapter1/repair_workbenches` 已修 6 张工作台，含安全屋外那批）。
7. 检查：箱子 `.30_06×30`、`9mm×64+56`、`12g×40`、`762x39×64+56`（单格不超上限）。
8. `/function gosh:module/status` → 显示锚点与状态。

**通过标准**：第 1~8 步全部符合；控制台无 `Failed to load function` 红字。

---

## 第 2 轮：潜行 + 警报 + 增援（约 10 分钟）

1. 白天站玩家进环：把玩家 `gosh.enemy_center` 设在 48 格内 → 约每 5 秒按玩家所在圈刷兵（34/36/38/42）。
2. `/function gosh_enemy_core:debug/here_sentry` → 10 格内立刻朝玩家开枪，不再只追着砍。
3. 手枪兵打玩家伤害约 **2~4**（0.4 倍率）；一梭子打不死满血玩家。
4. **潜行**：0~20 格有兵时正常刷；生成环只按距离判定，蹲下没有额外加成（不要期待「蹲着就不刷」）。
5. **消音开枪**：MP5/M9A4 带消音器开枪 → 警报**不响**（`gosh.ammo` 变化但检测忽略）。
6. 卸掉消音/用 AK47 开枪 → 约 1 秒内警报响：喇叭 + 3 灯变红 + 北门外刷 **3 名重装增援（只刷一次）**。
7. 枪声后 20 秒，警报自动复位（灯灰）。
8. 手动：`/function gosh:chapter1/alarm_on` → 同 6；`/function gosh:system/reset_checkpoint` 复位。

**通过标准**：第 1~8 步全部符合；警报只触发一次增援，不会连刷。

---

## 第 3 轮：进门清场 + 交接（约 10 分钟）

1. 先在外面刷几个敌人：`/function gosh_enemy_core:debug/here_sentry`，把它们引到安全屋门外。
2. 走进安全屋 → 提示「安全屋已接管：场景里残留的敌人已清空」，门外敌人全部消失。
3. 屋内检查：掉在地上的物品、展示柜里的 5 把枪、`module/garrison` 的守军都还在（只清怪物）。
4. 在屋里站着不动 10 秒 → 提示只出现一次，不会每 tick 重复清。
5. `/function gosh:handoff/next` → 有敌人时被拒绝（提示「还有敌人」）；清场后再调 → `stage+1`，有 `gosh.next` 标记就传送。
6. `/function gosh:module/status` → 状态正常；`/function gosh:chapter1/alarm_reset` 可手动复位。

**通过标准**：第 1~6 步全部符合；清场只触发一次、只清怪物；没有函数报错。

---

## 4. 失败处理

| 现象 | 先查 |
|---|---|
| `未知函数` | `/datapack list` 里对应包是否 enabled；`/reload` |
| 安全屋不出来 | 脚下是否卡在方块里；`/function gosh:debug/build_safehouse` 再试 |
| 敌人空手/不开枪 | 出世界重进（模板与组队缓存只在加载时读）；确认 `serverconfig/tacz-server.toml` 的 `ServerShootNetworkCheck = false` |
| 警报不响 | 枪是否带消音；`gosh.ammo` 差分是否在动；`alarm_reset` 后重试 |
| 进门没清场 | 看控制台 `gosh:system/clear_scene` 是否报错；玩家是否在 x -6..6 / z -6..6 内 |

## 5. 一键命令

```text
/function gosh:module/install
/function gosh:chapter1/give_kit
/function gosh:chapter1/alarm_on
/function gosh:system/clear_scene
/function gosh:handoff/next
/function gosh_enemy_core:debug/here_sentry
```
