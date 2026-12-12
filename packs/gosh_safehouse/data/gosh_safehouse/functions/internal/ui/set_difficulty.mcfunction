function gosh_safehouse:internal/ui/read_tier
execute if data storage gosh_safehouse:work tier{ok:1b,locked:0b} run function gosh_safehouse:internal/ui/apply_difficulty
execute unless data storage gosh_safehouse:work tier{ok:1b,locked:0b} run function gosh_safehouse:internal/ui/invalid_diff
data remove storage gosh_safehouse:work tier
