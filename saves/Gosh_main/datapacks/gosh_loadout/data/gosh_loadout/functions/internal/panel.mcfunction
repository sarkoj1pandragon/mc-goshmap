tellraw @s [{"text":"▍204  ","color":"gold"},{"text":"武器整备   ","color":"white"},{"text":"任选两把 · 重选另一槽会互换","color":"gray"}]
tellraw @s [{"text":"预设   ","color":"gray"},{"text":"[ 潜行暗杀 ] ","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 31"}},{"text":"[ 室内清房 ] ","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 32"}},{"text":"[ 全能突击 ] ","color":"green","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 33"}}]
tellraw @s [{"text":"槽 1  ","color":"gold"},{"text":"[M700] ","color":"white","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 11"},"hoverEvent":{"action":"show_text","contents":"选入槽 1"}},{"text":"[M9A4] ","color":"white","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 12"},"hoverEvent":{"action":"show_text","contents":"选入槽 1"}},{"text":"[MP5A5] ","color":"white","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 13"},"hoverEvent":{"action":"show_text","contents":"选入槽 1"}},{"text":"[M870] ","color":"white","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 14"},"hoverEvent":{"action":"show_text","contents":"选入槽 1"}},{"text":"[AK47] ","color":"white","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 15"},"hoverEvent":{"action":"show_text","contents":"选入槽 1"}}]
execute if data storage gosh_loadout:state slots.s1{id:0} run tellraw @s {"text":"    空槽","color":"gray"}
scoreboard players set #line gosh.lo.tmp 1
execute if data storage gosh_loadout:state slots.s1{id:1} run function gosh_loadout:internal/panel/g1
execute if data storage gosh_loadout:state slots.s1{id:2} run function gosh_loadout:internal/panel/g2
execute if data storage gosh_loadout:state slots.s1{id:3} run function gosh_loadout:internal/panel/g3
execute if data storage gosh_loadout:state slots.s1{id:4} run function gosh_loadout:internal/panel/g4
execute if data storage gosh_loadout:state slots.s1{id:5} run function gosh_loadout:internal/panel/g5
tellraw @s [{"text":"槽 2  ","color":"gold"},{"text":"[M700] ","color":"white","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 21"},"hoverEvent":{"action":"show_text","contents":"选入槽 2"}},{"text":"[M9A4] ","color":"white","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 22"},"hoverEvent":{"action":"show_text","contents":"选入槽 2"}},{"text":"[MP5A5] ","color":"white","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 23"},"hoverEvent":{"action":"show_text","contents":"选入槽 2"}},{"text":"[M870] ","color":"white","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 24"},"hoverEvent":{"action":"show_text","contents":"选入槽 2"}},{"text":"[AK47] ","color":"white","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 25"},"hoverEvent":{"action":"show_text","contents":"选入槽 2"}}]
execute if data storage gosh_loadout:state slots.s2{id:0} run tellraw @s {"text":"    空槽","color":"gray"}
scoreboard players set #line gosh.lo.tmp 2
execute if data storage gosh_loadout:state slots.s2{id:1} run function gosh_loadout:internal/panel/g1
execute if data storage gosh_loadout:state slots.s2{id:2} run function gosh_loadout:internal/panel/g2
execute if data storage gosh_loadout:state slots.s2{id:3} run function gosh_loadout:internal/panel/g3
execute if data storage gosh_loadout:state slots.s2{id:4} run function gosh_loadout:internal/panel/g4
execute if data storage gosh_loadout:state slots.s2{id:5} run function gosh_loadout:internal/panel/g5
execute if data storage gosh_loadout:state {tier:1} run tellraw @s [{"text":"补给难度  简单 · 充裕备弹  ","color":"gray"},{"text":"[ 补足备弹 ]","color":"green","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 40"},"hoverEvent":{"action":"show_text","contents":"仅补差额，不补医疗"}}]
execute if data storage gosh_loadout:state {tier:2} run tellraw @s [{"text":"补给难度  普通 · 标准备弹  ","color":"gray"},{"text":"[ 补足备弹 ]","color":"green","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 40"},"hoverEvent":{"action":"show_text","contents":"仅补差额，不补医疗"}}]
execute if data storage gosh_loadout:state {tier:3} run tellraw @s [{"text":"补给难度  困难 · 紧凑备弹  ","color":"gray"},{"text":"[ 补足备弹 ]","color":"green","clickEvent":{"action":"run_command","value":"/trigger gosh_lo set 40"},"hoverEvent":{"action":"show_text","contents":"仅补差额，不补医疗"}}]
scoreboard players set @s gosh_lo 0
scoreboard players enable @s gosh_lo
