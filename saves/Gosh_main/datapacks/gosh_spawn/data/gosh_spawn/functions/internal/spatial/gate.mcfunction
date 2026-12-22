scoreboard players set #hit gosh.sp.tmp 0
data modify storage gosh_spawn:work boxes set from storage gosh_spawn:work z.gate
function gosh_spawn:internal/spatial/box
execute if score #hit gosh.sp.tmp matches 1 run data modify storage gosh_spawn:work scene.passed set value 1b
execute if score #hit gosh.sp.tmp matches 1 run function gosh_spawn:internal/save
