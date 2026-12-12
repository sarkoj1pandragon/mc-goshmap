summon minecraft:marker ~ ~ ~ {Tags:["gosh.safehouse.diff_session"]}
scoreboard players set @s gosh.sh.diff 1
scoreboard players set @s gosh_sh 0
scoreboard players enable @s gosh_sh
execute if data storage gosh_safehouse:work tier{tier:1} run tellraw @s [{"text":"补给难度  ","color":"gold"},{"text":"简单 · 充裕备弹","color":"green"},{"text":"  ·  仅影响备弹，选好后到东墙整备","color":"gray"}]
execute if data storage gosh_safehouse:work tier{tier:2} run tellraw @s [{"text":"补给难度  ","color":"gold"},{"text":"普通 · 标准备弹","color":"yellow"},{"text":"  ·  仅影响备弹，选好后到东墙整备","color":"gray"}]
execute if data storage gosh_safehouse:work tier{tier:3} run tellraw @s [{"text":"补给难度  ","color":"gold"},{"text":"困难 · 紧凑备弹","color":"red"},{"text":"  ·  仅影响备弹，选好后到东墙整备","color":"gray"}]
tellraw @s [{"text":"[ 简单 · 充裕备弹 ] ","color":"green","clickEvent":{"action":"run_command","value":"/trigger gosh_sh set 1"}},{"text":"[ 普通 · 标准备弹 ] ","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger gosh_sh set 2"}},{"text":"[ 困难 · 紧凑备弹 ] ","color":"red","clickEvent":{"action":"run_command","value":"/trigger gosh_sh set 3"}}]
