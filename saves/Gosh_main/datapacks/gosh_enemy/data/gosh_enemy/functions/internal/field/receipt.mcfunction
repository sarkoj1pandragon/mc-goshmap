data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work receipts[0].id
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work unit.id
execute store result score #used gosh.en.tmp run data get storage gosh_enemy:work receipts[0].slot
execute if score #diff gosh.en.tmp matches 0 if score #used gosh.en.tmp = #index gosh.en.tmp run data modify storage gosh_enemy:work out merge value {ok:1b,reason:"already_spawned"}
execute if data storage gosh_enemy:work out{ok:1b} run data modify storage gosh_enemy:work out.receipt set from storage gosh_enemy:work receipts[0]
data remove storage gosh_enemy:work receipts[0]
execute unless data storage gosh_enemy:work out{ok:1b} if data storage gosh_enemy:work receipts[0] run function gosh_enemy:internal/field/receipt
