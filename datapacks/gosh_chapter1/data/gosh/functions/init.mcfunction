# gosh:init — 只在首次加载时运行
# 需要强制重建计分板时：/function gosh:init
scoreboard objectives add gosh.stage dummy "章节进度"
scoreboard objectives add gosh.alarm dummy "警报等级"
scoreboard objectives add gosh.hurt_tick dummy "最后受伤tick"
scoreboard objectives add gosh.gear dummy "已领装备"
scoreboard objectives setdisplay sidebar gosh.stage
# 1.3 关闭方块破坏兜底：怪物不拆方块、火不蔓延（子弹只破玻璃，见 config/tacz-common.toml）
gamerule mobGriefing false
gamerule doFireTick false
data merge storage gosh:meta {init:1b,version:1}
tellraw @a {"text":"[gosh] 第一章数据包已加载","color":"aqua"}
