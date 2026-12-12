data modify storage gosh_safehouse:runtime need_refresh_rack set value 1b
execute if data storage gosh_safehouse:state {installed:1b,schema_version:2} at @e[type=minecraft:marker,tag=gosh.safehouse.anchor,limit=1] run function gosh_safehouse:internal/rack/when_loaded
