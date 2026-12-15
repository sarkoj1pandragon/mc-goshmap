function gosh_enemy:internal/scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/context
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/zone
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work req.alert_only unless data storage gosh_enemy:work req{alert_only:0b} unless data storage gosh_enemy:work req{alert_only:1b} run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_alert_only"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work req.power_cut unless data storage gosh_enemy:work req{power_cut:0b} unless data storage gosh_enemy:work req{power_cut:1b} run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_power_cut"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work s{cleared:1b} run data modify storage gosh_enemy:work out set value {ok:0b,reason:"cleared"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
# 有效报警总要先唤醒本区站岗者。
execute as @e[type=tacznpcs:npc,tag=gosh.en.owned,tag=gosh.en.guard] if score @s gosh.en.scene = #scene gosh.en.tmp if score @s gosh.en.zone = #zone gosh.en.tmp if score @s gosh.en.round = #round gosh.en.tmp if score @s gosh.en.epoch = #epoch gosh.en.tmp run function gosh_enemy:internal/entity/unlock
data modify storage gosh_enemy:work out merge value {zone_alerted:1b,reinforcement_sent:0b,spawned:0,errors:[]}
execute if data storage gosh_enemy:work req{alert_only:1b} run data modify storage gosh_enemy:work out.reason set value "alert_only"
execute if data storage gosh_enemy:work req{alert_only:1b} run return 0
execute if score #sent gosh.en.tmp = #round gosh.en.tmp run data modify storage gosh_enemy:work out.reason set value "already_reinforced"
execute if score #sent gosh.en.tmp = #round gosh.en.tmp run return 0
execute unless data storage gosh_enemy:work z.entrances[0] run data modify storage gosh_enemy:work out.reason set value "no_entrance"
execute unless data storage gosh_enemy:work z.entrances[0] run return 0
function gosh_enemy:internal/wave/check
execute if data storage gosh_enemy:work out.errors[0] run data modify storage gosh_enemy:work out.reason set from storage gosh_enemy:work out.errors[0].reason
execute if data storage gosh_enemy:work out.errors[0] run return 0
function gosh_enemy:internal/counts
scoreboard players set #made gosh.en.tmp 0
scoreboard players set #slot gosh.en.tmp 0
data modify storage gosh_enemy:work doors set from storage gosh_enemy:work z.entrances
execute store result score #want gosh.en.tmp run data get storage gosh_enemy:work wave
execute if score #free gosh.en.tmp matches ..0 run data modify storage gosh_enemy:work out.reason set value "cap_reached"
execute if score #free gosh.en.tmp matches ..0 run function gosh_enemy:internal/wave/lock
execute if score #free gosh.en.tmp matches ..0 run return 0
function gosh_enemy:internal/wave/next
execute store result storage gosh_enemy:work out.spawned int 1 run scoreboard players get #made gosh.en.tmp
execute if score #made gosh.en.tmp matches 0 run data modify storage gosh_enemy:work out.reason set from storage gosh_enemy:work out.errors[0].reason
execute if score #made gosh.en.tmp matches 0 run return 0
data modify storage gosh_enemy:work out.reinforcement_sent set value 1b
data modify storage gosh_enemy:work out.reason set value "partial"
execute if score #made gosh.en.tmp = #want gosh.en.tmp run data modify storage gosh_enemy:work out.reason set value "sent"
function gosh_enemy:internal/commit
