function gosh_hub:internal/build/check_site
execute unless data storage gosh_hub:runtime site_ready run return 0
function gosh_hub:internal/build
summon minecraft:marker ~ ~ ~ {Tags:["gosh.hub.origin","gosh.hub.marker"]}
function gosh_hub:internal/build/center
function gosh_hub:internal/settings/apply
setworldspawn ~ ~1 ~
tellraw @s {"text":"起始小屋已建造，世界出生点已设在屋内。","color":"green"}
