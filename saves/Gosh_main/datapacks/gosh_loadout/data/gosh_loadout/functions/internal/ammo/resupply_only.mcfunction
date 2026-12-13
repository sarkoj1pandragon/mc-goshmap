scoreboard players set #mode gosh.lo.tmp 3
execute if data storage gosh_loadout:work target{s1:{id:0},s2:{id:0}} run data modify storage gosh_protocol:call result set value {ok:0b,reason:"no_loadout"}
execute if data storage gosh_loadout:work target{s1:{id:0},s2:{id:0}} run tellraw @s {"text":"请先到东墙选配。","color":"yellow"}
execute unless data storage gosh_loadout:work target{s1:{id:0},s2:{id:0}} run function gosh_loadout:internal/settle/run
