function gosh_enemy:internal/round_number
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute unless score #target gosh.en.tmp = #round gosh.en.tmp run data modify storage gosh_enemy:work out set value {ok:0b,reason:"stale_round"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute unless data storage gosh_enemy:work req.clear_epoch run data modify storage gosh_enemy:work req.clear_epoch set value 0
data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work s.clear_epoch
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.clear_epoch
execute if score #diff gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"stale_epoch"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work s{stopped:1b} unless data storage gosh_enemy:work {op:"stop"} run data modify storage gosh_enemy:work out set value {ok:0b,reason:"stopped"}
