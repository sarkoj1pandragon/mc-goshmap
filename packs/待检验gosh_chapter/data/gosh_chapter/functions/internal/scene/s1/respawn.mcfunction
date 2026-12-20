# 出车落点 (-19.5, 0, -373.5) 所在方块，方块坐标按负方向取整。
execute in minecraft:overworld store success score #s1_spawn gosh.ch.tmp run spawnpoint @s -20 0 -374 180
execute if score #s1_spawn gosh.ch.tmp matches 1 run data modify storage gosh_chapter:state run.respawn set value "s1"
