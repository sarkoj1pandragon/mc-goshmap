tellraw @s [{"text":"▍GOSH  ","color":"aqua","bold":true},{"text":"第一章 · 红沙账本","color":"white"}]
function gosh_hub:internal/lobby/background
execute if score #gosh gosh.cfg.diff matches 1 run tellraw @s [{"text":"当前难度  ","color":"gray"},{"text":"简单 · 充裕备弹","color":"green"}]
execute if score #gosh gosh.cfg.diff matches 2 run tellraw @s [{"text":"当前难度  ","color":"gray"},{"text":"普通 · 标准备弹","color":"green"}]
execute if score #gosh gosh.cfg.diff matches 3 run tellraw @s [{"text":"当前难度  ","color":"gray"},{"text":"困难 · 紧凑备弹","color":"green"}]
execute unless score #gosh gosh.cfg.diff matches 1..3 run tellraw @s [{"text":"当前难度  ","color":"gray"},{"text":"将按 简单 · 充裕备弹 开局","color":"yellow"}]
tellraw @s [{"text":"准备  ","color":"gray"},{"text":"[ 确认进入 204 室 ] ","color":"aqua","bold":true,"clickEvent":{"action":"run_command","value":"/trigger gosh_hub set 30"},"hoverEvent":{"action":"show_text","contents":"应用环境规则并进入 204 室开场"}},{"text":"[ 调整难度 ] ","color":"gold","clickEvent":{"action":"run_command","value":"/trigger gosh_hub set 10"}},{"text":"[ 简要说明 ]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger gosh_hub set 20"}}]
scoreboard players set @s gosh_hub 0
scoreboard players enable @s gosh_hub
