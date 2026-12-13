execute if data storage gosh_hub:runtime {info:{state:"active"}} in minecraft:overworld positioned 0 64 0 run function gosh_hub:internal/install
execute unless data storage gosh_hub:runtime {info:{state:"active"}} run function gosh_hub:api/status
