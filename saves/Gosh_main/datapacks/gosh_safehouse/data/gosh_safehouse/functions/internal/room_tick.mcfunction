# 先处理挂板刷新与迁移，再更新进出屋状态。锚点区块暂未加载时保留刷新标志。
execute if data storage gosh_safehouse:runtime {need_refresh_rack:1b} as @e[type=minecraft:marker,tag=gosh.safehouse.anchor,limit=1] at @s align xyz run function gosh_safehouse:internal/migrate/check
# 背包和讲台可能在不同时间加载，不跟随挂板刷新标志一起清除。
execute if data storage gosh_safehouse:runtime {check_briefing:1b} as @a[limit=1] run function gosh_safehouse:internal/migrate/briefing
execute if data storage gosh_safehouse:runtime {check_lectern:1b} at @e[type=minecraft:marker,tag=gosh.safehouse.anchor,limit=1] align xyz if loaded ~ ~ ~-5 run function gosh_safehouse:internal/migrate/lectern
tag @a remove gosh.sh.now_in
execute at @e[type=minecraft:marker,tag=gosh.safehouse.anchor,limit=1] run function gosh_safehouse:internal/check_entry
execute as @a[tag=!gosh.sh.now_in,scores={gosh.sh.in=1}] at @s run function gosh_safehouse:internal/on_leave
