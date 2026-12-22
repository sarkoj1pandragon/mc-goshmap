function gosh_spawn:internal/open
execute if data storage gosh_spawn:runtime {info:{state:"active"}} run function gosh_spawn:internal/prepare_scene
data modify storage gosh_protocol:call result set from storage gosh_spawn:work out
