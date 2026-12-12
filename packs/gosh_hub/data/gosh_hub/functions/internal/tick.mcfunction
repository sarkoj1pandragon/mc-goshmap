execute if data storage gosh_hub:runtime {info:{state:"active"}} if data storage gosh_hub:state {installed:1b} as @a unless score @s gosh.joined matches 1 run function gosh_hub:internal/player/join
