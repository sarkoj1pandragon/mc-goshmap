function gosh_enemy:internal/put_zone
function gosh_enemy:internal/counts
execute if score #conflict gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"cap_conflict"}
execute if score #conflict gosh.en.tmp matches 0 run function gosh_enemy:internal/commit
