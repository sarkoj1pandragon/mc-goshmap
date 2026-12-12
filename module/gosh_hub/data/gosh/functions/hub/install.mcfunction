function gosh:hub/build
function gosh:hub/settings/defaults
function gosh:hub/settings/apply
setworldspawn ~ ~1 ~
gamerule spawnRadius 0
summon minecraft:marker ~ ~ ~ {Tags:["gosh.hub.origin","gosh.hub.marker"]}
summon minecraft:marker ~0.5 ~1 ~0.5 {Tags:["gosh.hub.center","gosh.hub.marker"]}
summon minecraft:marker ~0.5 ~1 ~0.5 {Tags:["gosh.spawn","gosh.hub.marker"]}
data merge storage gosh_hub:state {installed:1b}
data remove storage gosh_hub:state disabled
