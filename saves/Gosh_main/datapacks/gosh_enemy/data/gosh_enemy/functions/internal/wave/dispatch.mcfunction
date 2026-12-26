# 仅保留 1A 第三人错开出发的间隔。这里不锁定报警坐标，也不限制追击时长。
scoreboard players set @s gosh.en.order 0
execute if data storage gosh_enemy:work s.context{scene:"s1",zone:"1a"} if data storage gosh_enemy:work member{wave_slot:3} run scoreboard players set @s gosh.en.order 18
