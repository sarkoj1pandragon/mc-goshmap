scoreboard objectives add gosh.sh.in dummy
scoreboard objectives add gosh.sh.prompt dummy
scoreboard objectives add gosh.sh.car_cd dummy
scoreboard objectives remove gosh.sh.diff
scoreboard objectives remove gosh_sh
kill @e[type=minecraft:marker,tag=gosh.safehouse.diff_session]
execute unless data storage gosh_safehouse:state scene run data merge storage gosh_safehouse:state {scene:"motel_204",bound_scene:""}
