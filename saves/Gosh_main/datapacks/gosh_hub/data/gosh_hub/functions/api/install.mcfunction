execute if data storage gosh_hub:runtime {info:{state:"active"}} run function gosh_hub:internal/install
execute unless data storage gosh_hub:runtime {info:{state:"active"}} run function gosh_hub:api/status
