function gosh_spawn:internal/authorize
execute unless data storage gosh_spawn:work out{ok:1b} run return 0
data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work req
scoreboard players set #change gosh.sp.tmp 1
execute if data storage gosh_spawn:state order store success score #change gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:state order
execute if score #change gosh.sp.tmp matches 1 run function gosh_spawn:internal/select
execute unless data storage gosh_spawn:work out{ok:1b} run return 0
data modify storage gosh_spawn:work out.context set from storage gosh_spawn:state context
execute if data storage gosh_spawn:state context{zone:"off"} run return 0
execute if data storage gosh_spawn:state {paused:1b} run data modify storage gosh_spawn:work out.paused set value 1b
execute if data storage gosh_spawn:state {paused:1b} run return 0
execute at @s run function gosh_spawn:internal/spatial/scan
