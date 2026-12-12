execute if data storage gosh_safehouse:runtime {info:{state:"active"}} run function gosh_safehouse:internal/rebuild
execute unless data storage gosh_safehouse:runtime {info:{state:"active"}} run function gosh_safehouse:api/status
