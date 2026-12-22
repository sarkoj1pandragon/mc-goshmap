scoreboard players set #valid gosh.sp.tmp 0
data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work req.run_id
execute if data storage gosh_spawn:work scene.run_id store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work scene.run_id
execute if data storage gosh_spawn:work scene.run_id if score #diff gosh.sp.tmp matches 1 run return 0
data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work req.clear_epoch
execute if data storage gosh_spawn:work scene.clear_epoch store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work scene.clear_epoch
execute if data storage gosh_spawn:work scene.clear_epoch if score #diff gosh.sp.tmp matches 1 run return 0
execute if data storage gosh_spawn:work scene{zone:"off"} run return 0
execute if data storage gosh_spawn:work scene{zone:"1b"} if data storage gosh_spawn:work req{zone:"1a"} run return 0
execute if data storage gosh_spawn:work scene{zone:"2b"} if data storage gosh_spawn:work req{zone:"2a"} run return 0
scoreboard players set #valid gosh.sp.tmp 1
