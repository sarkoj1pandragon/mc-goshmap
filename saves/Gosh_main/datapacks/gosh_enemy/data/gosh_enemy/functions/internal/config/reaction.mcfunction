data modify storage gosh_enemy:config issue.field set value "reaction_ticks"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.reaction_ticks 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 0..200 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config row.reaction_ticks
execute if score #different gosh.en.tmp matches 1 run return 0
data remove storage gosh_enemy:config issue.field
