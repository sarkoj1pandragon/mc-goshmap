scoreboard objectives add gosh.sh.in dummy
scoreboard objectives add gosh.sh.prompt dummy
scoreboard objectives add gosh.sh.car_cd dummy
scoreboard objectives add gosh.sh.diff dummy
scoreboard objectives add gosh_sh trigger
execute unless data storage gosh_safehouse:state scene run data merge storage gosh_safehouse:state {scene:"motel_204",bound_scene:""}
