# 非负数留给原有存档。首次重置切换到负数区间，此后每次重置或清场向上推进。
execute if score #epoch gosh.en.tmp matches -1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"epoch_limit"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if score #epoch gosh.en.tmp matches ..-2 run scoreboard players add #epoch gosh.en.tmp 1
execute if score #epoch gosh.en.tmp matches 0.. run scoreboard players set #epoch gosh.en.tmp -2147483648
execute store result storage gosh_enemy:work s.clear_epoch int 1 run scoreboard players get #epoch gosh.en.tmp
function gosh_enemy:internal/apply_pauses
execute if data storage gosh_enemy:work s.zones.main.points[0] run data modify storage gosh_enemy:work s.zones.main.points[].spawned_round set value 0
execute if data storage gosh_enemy:work s.zones.upper.points[0] run data modify storage gosh_enemy:work s.zones.upper.points[].spawned_round set value 0
execute if data storage gosh_enemy:work s.zones.lower.points[0] run data modify storage gosh_enemy:work s.zones.lower.points[].spawned_round set value 0
data modify storage gosh_enemy:work s merge value {active_round:1,reinforced_round:0,power_cut_round:0,cleared:0b,stopped:0b}
scoreboard players set #round gosh.en.tmp 1
function gosh_enemy:internal/invalidate
data modify storage gosh_enemy:work out.reason set value "round_reset"
