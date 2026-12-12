function gosh_safehouse:internal/build
summon minecraft:marker ~ ~ ~ {Tags:["gosh.safehouse.anchor","gosh.safehouse.marker"]}
summon minecraft:marker ~0.5 ~0 ~-1.5 {Tags:["gosh.safehouse.spawn","gosh.safehouse.marker"]}
data merge storage gosh_safehouse:state {installed:1b}
setworldspawn ~0 ~0 ~-1
gamerule spawnRadius 0
function gosh_safehouse:internal/atmosphere
tellraw @a [{"text":"[GOSH 安全屋] ","color":"gold","bold":true},{"text":"汽车旅馆 204 室已建造完成。","color":"green"},{"text":"[ 传送进屋 ]","color":"aqua","clickEvent":{"action":"run_command","value":"/function gosh_safehouse:api/tp"}},{"text":"  "},{"text":"[ 领取悬赏档案 ]","color":"yellow","clickEvent":{"action":"run_command","value":"/function gosh_safehouse:api/briefing"}}]
