scoreboard players operation #action gosh.lo.tmp = @s gosh_lo
scoreboard players reset @s gosh_lo
function gosh_loadout:internal/check_stage
execute if data storage gosh_loadout:runtime field_equip run data modify storage gosh_loadout:runtime stage_ok set value 1b
scoreboard players set #valid gosh.lo.tmp 0
execute if data storage gosh_loadout:runtime {stage_ok:1b} if score @s gosh.lo.session matches 1 if entity @s[gamemode=creative] run scoreboard players set #valid gosh.lo.tmp 1
execute if data storage gosh_loadout:runtime {stage_ok:1b} if score @s gosh.lo.session matches 1 if entity @e[type=minecraft:marker,tag=gosh.loadout.session,distance=..8] run scoreboard players set #valid gosh.lo.tmp 1
execute if score #valid gosh.lo.tmp matches 0 run function gosh_loadout:internal/close_session
execute if score #valid gosh.lo.tmp matches 0 run tellraw @s {"text":"整备会话已失效，请在 204 室东墙重新打开。","color":"yellow"}
execute if score #valid gosh.lo.tmp matches 1 run function gosh_loadout:internal/dispatch
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
