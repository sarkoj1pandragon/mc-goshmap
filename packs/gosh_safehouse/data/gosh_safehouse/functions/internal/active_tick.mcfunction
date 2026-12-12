execute unless data storage gosh_safehouse:state {installed:1b} as @a unless score @s gosh.sh.prompt matches 1 run function gosh_safehouse:internal/prompt_install
scoreboard players remove @a[scores={gosh.sh.car_cd=1..}] gosh.sh.car_cd 1
execute if data storage gosh_safehouse:state {installed:1b} run function gosh_safehouse:internal/room_tick
