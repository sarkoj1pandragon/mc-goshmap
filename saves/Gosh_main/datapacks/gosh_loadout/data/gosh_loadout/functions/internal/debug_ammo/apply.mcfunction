function gosh_loadout:internal/ammo/ensure_quotas
function gosh_loadout:internal/settle/init
scoreboard players set #mode gosh.lo.tmp 6
execute if data storage gosh_loadout:work target{s1:{id:0},s2:{id:0}} run data modify storage gosh_protocol:call result set value {ok:0b,reason:"no_loadout"}
execute if data storage gosh_loadout:work target{s1:{id:0},s2:{id:0}} run tellraw @s {"text":"当前尚未选配武器，请先到东墙选配后再重算背包备弹。","color":"yellow"}
execute unless data storage gosh_loadout:work target{s1:{id:0},s2:{id:0}} run function gosh_loadout:internal/settle/run
function gosh_loadout:internal/settle/cleanup
