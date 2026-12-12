# gosh:init — 只在首次加载 / 版本升级时运行（load.mcfunction 用 storage 版本号判断）
# 需要强制重建计分板时：/function gosh:init
scoreboard objectives add gosh.stage dummy "章节进度"
scoreboard objectives add gosh.alarm dummy "警报等级"
scoreboard objectives add gosh.hurt_tick dummy "最后受伤tick"
scoreboard objectives add gosh.gear dummy "已领装备"
# 1.5 警报用（每 tick 的弹数差分）
scoreboard objectives add gosh.ammo dummy "本tick弹数"
scoreboard objectives add gosh.ammo_prev dummy "上tick弹数"
scoreboard objectives add gosh.diff dummy "弹数差"
scoreboard objectives add gosh.had dummy "手持枪"
scoreboard objectives add gosh.hadprev dummy "上tick手持枪"
scoreboard objectives add gosh.slot dummy "手持槽"
scoreboard objectives add gosh.slot_prev dummy "上tick手持槽"
scoreboard objectives add gosh.switch dummy "本tick换过枪"
scoreboard objectives add gosh.fired dummy "本tick开过枪"
scoreboard objectives add gosh.silent dummy "装了消音器"
# 1.6 安全屋接管（进门清怪）
scoreboard objectives add gosh.in_safe dummy "在安全屋内"
scoreboard objectives add gosh.was_safe dummy "上tick在安全屋内"
# 敌人引擎全局上限
scoreboard objectives add gosh.count dummy "敌对NPC数量"
# 回档（预备功能，暂不启用）
scoreboard objectives add resetting dummy "重置中"
# 关卡交接用
scoreboard objectives add gosh.handoff dummy "关卡交接"

scoreboard players set gosh_alarm gosh.alarm 0
scoreboard players set gosh_state resetting 0
scoreboard players set gosh_count gosh.count 0
scoreboard objectives setdisplay sidebar gosh.stage

# 1.3 关闭方块破坏兜底：怪物不拆方块、火不蔓延（子弹只破玻璃，见 config/tacz-common.toml）
gamerule mobGriefing false
gamerule doFireTick false

# 章节状态：stage 0 = 安全屋检查点
data merge storage gosh:state {stage:0}
data merge storage gosh:meta {init:1b,version:6,obj_enemy:1b}
tellraw @a {"text":"[gosh] 第一章数据包已加载","color":"aqua"}
