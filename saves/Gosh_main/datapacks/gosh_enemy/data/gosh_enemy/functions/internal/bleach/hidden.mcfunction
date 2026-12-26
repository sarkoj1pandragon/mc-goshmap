# 进门后才清除迅捷。暗室卸载时，进入 2B 仍能取到藏身位置。
tp @s ~ ~ ~ 90 0
data modify storage gosh_enemy:state bleach.start.pos set from entity @s Pos
data modify storage gosh_enemy:state bleach.start.rot set from entity @s Rotation
data modify storage gosh_enemy:state bleach.start.leg set value 9
data modify storage gosh_enemy:state bleach.hidden set value 1b
execute if data storage gosh_enemy:state bleach.tickets run function gosh_enemy:internal/bleach/release
