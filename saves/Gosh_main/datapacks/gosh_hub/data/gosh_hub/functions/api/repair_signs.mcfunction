execute if data storage gosh_hub:runtime {info:{state:"active"}} run function gosh_hub:internal/repair_signs
execute unless data storage gosh_hub:runtime {info:{state:"active"}} run function gosh_hub:api/status
