tag @s add gosh.en.watch
execute store success score #mounted gosh.en.tmp run ride @s mount @e[type=tacznpcs:npc,tag=gosh.en.init,limit=1,sort=nearest]
execute if score #mounted gosh.en.tmp matches 0 run kill @s
