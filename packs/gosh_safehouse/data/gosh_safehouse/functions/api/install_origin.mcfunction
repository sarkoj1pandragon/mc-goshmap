execute if data storage gosh_safehouse:runtime {info:{state:"active"}} run execute positioned 0 0 0 run function gosh_safehouse:internal/install
execute unless data storage gosh_safehouse:runtime {info:{state:"active"}} run function gosh_safehouse:api/status
