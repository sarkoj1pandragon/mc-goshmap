scoreboard players operation #v gosh.en.tmp += #aimBonus gosh.en.tmp
execute if score #v gosh.en.tmp matches ..-1 run scoreboard players set #v gosh.en.tmp 0
execute if score #v gosh.en.tmp matches 101.. run scoreboard players set #v gosh.en.tmp 100
execute store result storage gosh_enemy:config row.accuracy int 1 run scoreboard players get #v gosh.en.tmp
