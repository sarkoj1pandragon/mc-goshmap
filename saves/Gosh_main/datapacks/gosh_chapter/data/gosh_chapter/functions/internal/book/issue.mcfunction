# 开章、重载和重生时核对手册。只向空位发放，不改写任何装备栏。
scoreboard players enable @s gosh_restart
scoreboard players enable @s gosh_kills
scoreboard players enable @s gosh_stats
scoreboard players add @s gosh.ch.death 0
scoreboard players operation #book_death gosh.ch.tmp = @s gosh.ch.death
data modify storage gosh_chapter:runtime book_checked set value 1b
execute if data entity @s Inventory[{id:"minecraft:written_book",tag:{goshRestart:1b}}] run return 0
execute store result score #used gosh.ch.tmp run data get entity @s Inventory
execute if data entity @s Inventory[{Slot:100b}] run scoreboard players remove #used gosh.ch.tmp 1
execute if data entity @s Inventory[{Slot:101b}] run scoreboard players remove #used gosh.ch.tmp 1
execute if data entity @s Inventory[{Slot:102b}] run scoreboard players remove #used gosh.ch.tmp 1
execute if data entity @s Inventory[{Slot:103b}] run scoreboard players remove #used gosh.ch.tmp 1
execute if data entity @s Inventory[{Slot:-106b}] run scoreboard players remove #used gosh.ch.tmp 1
execute if score #used gosh.ch.tmp matches 36.. run tellraw @s [{"text":"背包已满。腾出一格后点击 ","color":"yellow"},{"text":"[领取行动手册]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger gosh_restart set 3"}},{"text":" 或 ","color":"gray"},{"text":"[重新开始]","color":"gold","clickEvent":{"action":"run_command","value":"/trigger gosh_restart set 1"}}]
execute if score #used gosh.ch.tmp matches 36.. run return 0
give @s minecraft:written_book{goshRestart:1b,title:"第一章 · 行动手册",author:"GOSH",resolved:1b,pages:['[{"text":"第一章 · 红沙账本\\n","bold":true,"color":"dark_red"},{"text":"行动手册\\n\\n","color":"dark_gray"},{"text":"【查看本局统计】","color":"dark_green","bold":true,"underlined":true,"clickEvent":{"action":"run_command","value":"/trigger gosh_stats"}},{"text":"\\n\\n重开返回起始小屋。\\n收回任务道具、彩蛋枪和金弹药盒。\\n保留普通装备、弹药和难度。\\n\\n","color":"black"},{"text":"【重新开始】","color":"dark_blue","bold":true,"underlined":true,"clickEvent":{"action":"run_command","value":"/trigger gosh_restart set 1"}},{"text":"\\n在聊天栏确认后生效。","color":"dark_gray"}]']} 1
tellraw @s {"text":"已收到《第一章 · 行动手册》。右键打开可查看本局统计，或选择重新开始。","color":"aqua"}
