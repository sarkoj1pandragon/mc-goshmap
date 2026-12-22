execute if data storage gosh_enemy:work req{scene:"test_a"} run data modify storage gosh_enemy:state scenes.test_a set from storage gosh_enemy:work s
execute if data storage gosh_enemy:work req{scene:"test_b"} run data modify storage gosh_enemy:state scenes.test_b set from storage gosh_enemy:work s
execute if data storage gosh_enemy:work s{code:3} run data modify storage gosh_enemy:state field set from storage gosh_enemy:work s
