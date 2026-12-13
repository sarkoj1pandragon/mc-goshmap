function gosh_hub:internal/locate
execute if data storage gosh_hub:runtime site_ready in minecraft:overworld at @e[type=minecraft:marker,tag=gosh.hub.origin,tag=gosh.hub.marker,distance=0..,limit=1] align xyz run function gosh_hub:internal/build/repair_signs
