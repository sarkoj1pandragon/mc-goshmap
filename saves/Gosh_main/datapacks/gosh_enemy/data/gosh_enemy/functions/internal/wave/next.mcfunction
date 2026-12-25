scoreboard players add #slot gosh.en.tmp 1
data modify storage gosh_enemy:work unit set from storage gosh_enemy:work wave[0]
data remove storage gosh_enemy:work wave[0]
execute store result storage gosh_enemy:work unit.wave_slot int 1 run scoreboard players get #slot gosh.en.tmp
data modify storage gosh_enemy:work unit.pos set from storage gosh_enemy:work doors[0].pos
data modify storage gosh_enemy:work unit.rot set value [0f,0f]
data modify storage gosh_enemy:work unit.rot set from storage gosh_enemy:work doors[0].rot
data remove storage gosh_enemy:work unit.id
data remove storage gosh_enemy:work unit.special_drop
data modify storage gosh_enemy:work member set value {source:"wave",required:0b}
data modify storage gosh_enemy:work member.entrance_id set from storage gosh_enemy:work doors[0].id
data modify storage gosh_enemy:work member.wave_slot set from storage gosh_enemy:work unit.wave_slot
data modify storage gosh_enemy:work doors append from storage gosh_enemy:work doors[0]
data remove storage gosh_enemy:work doors[0]
function gosh_enemy:internal/identity/check
execute unless data storage gosh_enemy:work unit.pos[2] run data modify storage gosh_enemy:work fail set value "invalid_position"
execute unless data storage gosh_enemy:work member.entrance_id run data modify storage gosh_enemy:work fail set value "no_entrance"
execute unless data storage gosh_enemy:work fail run function gosh_enemy:internal/spawn/attempt
# doors 已轮转，末项就是刚试过的入口。只换本槽的落点，不多转一次入口或多算名额。
data remove storage gosh_enemy:work fallback_doors
execute if score #scene gosh.en.tmp matches 3 if data storage gosh_enemy:work fail if data storage gosh_enemy:work doors[1] run data modify storage gosh_enemy:work fallback_doors set from storage gosh_enemy:work doors
execute if data storage gosh_enemy:work fallback_doors run data remove storage gosh_enemy:work fallback_doors[-1]
execute if data storage gosh_enemy:work fallback_doors[0] run function gosh_enemy:internal/wave/retry_door
data remove storage gosh_enemy:work fallback_doors
execute if data storage gosh_enemy:work fail run function gosh_enemy:internal/error
execute unless data storage gosh_enemy:work fail run scoreboard players remove #free gosh.en.tmp 1
execute unless data storage gosh_enemy:work fail if score #made gosh.en.tmp matches 1 run function gosh_enemy:internal/wave/lock
execute if data storage gosh_enemy:work wave[0] if score #free gosh.en.tmp matches 1.. run function gosh_enemy:internal/wave/next
