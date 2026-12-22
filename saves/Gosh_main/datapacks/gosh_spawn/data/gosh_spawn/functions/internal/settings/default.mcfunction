execute if data storage gosh_spawn:work req.reset run data remove storage gosh_spawn:state distance
execute if data storage gosh_spawn:work req.distance run data modify storage gosh_spawn:state distance set from storage gosh_spawn:work req.distance
data modify storage gosh_spawn:work out set value {ok:1b,source:"default"}
data modify storage gosh_spawn:work out.distance set from storage gosh_spawn:runtime defaults.distance
execute if data storage gosh_spawn:state distance run data modify storage gosh_spawn:work out.distance set from storage gosh_spawn:state distance
