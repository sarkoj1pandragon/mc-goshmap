data remove storage gosh_spawn:work scene
execute if data storage gosh_spawn:work req{scene:"s1"} run data modify storage gosh_spawn:work scene set from storage gosh_spawn:state scenes.s1
execute if data storage gosh_spawn:work req{scene:"s2"} run data modify storage gosh_spawn:work scene set from storage gosh_spawn:state scenes.s2
