scoreboard players add @s gosh.en.leave 0
execute unless score @s gosh.en.leave = @s gosh.en.seen run scoreboard players set @s gosh.en.edge 0
scoreboard players operation @s gosh.en.seen = @s gosh.en.leave
function gosh_enemy:internal/spatial/locate
scoreboard players set #inside gosh.en.tmp 0
execute if data storage gosh_enemy:work out{ok:1b} run function gosh_enemy:internal/spatial/distance
execute if score #inside gosh.en.tmp matches 0 run scoreboard players set @s gosh.en.edge 0
execute if score #inside gosh.en.tmp matches 1 unless score @s gosh.en.edge = #edge gosh.en.tmp run function gosh_enemy:internal/spatial/enter
