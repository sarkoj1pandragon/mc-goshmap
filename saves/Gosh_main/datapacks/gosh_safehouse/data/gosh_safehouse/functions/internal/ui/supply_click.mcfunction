advancement revoke @s only gosh_safehouse:ui/supply_table
execute if data storage gosh_safehouse:runtime {info:{state:"active"}} if data storage gosh_safehouse:state {installed:1b} run function gosh_safehouse:internal/ui/supply
