function gosh_loadout:internal/close_session
summon minecraft:marker ~ ~ ~ {Tags:["gosh.loadout.session"]}
scoreboard players set @s gosh.lo.session 1
function gosh_loadout:internal/panel
data modify storage gosh_protocol:call result set value {ok:1b}
