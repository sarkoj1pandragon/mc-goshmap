execute if data storage gosh_hub:runtime {info:{state:"active"}} if data storage gosh_hub:state {installed:1b} as @a unless score @s gosh.joined matches 1 run function gosh_hub:internal/player/join
execute if data storage gosh_hub:runtime {info:{state:"active"}} as @a[scores={gosh_hub=1..}] at @s run function gosh_hub:internal/trigger_dispatch
