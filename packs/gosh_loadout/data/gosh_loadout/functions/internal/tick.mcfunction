execute if data storage gosh_loadout:runtime {info:{state:"active"}} as @a[scores={gosh_lo=..-1}] at @s run function gosh_loadout:internal/trigger_dispatch
execute if data storage gosh_loadout:runtime {info:{state:"active"}} as @a[scores={gosh_lo=1..}] at @s run function gosh_loadout:internal/trigger_dispatch
