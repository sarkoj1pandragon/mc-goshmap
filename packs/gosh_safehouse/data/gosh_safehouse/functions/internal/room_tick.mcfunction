# 先处理离屋，再消费 trigger。锚点区块暂未加载时保留刷新标志。
execute if data storage gosh_safehouse:runtime {need_refresh_rack:1b} as @e[type=minecraft:marker,tag=gosh.safehouse.anchor,limit=1] at @s align xyz run function gosh_safehouse:internal/migrate/check
tag @a remove gosh.sh.now_in
execute at @e[type=minecraft:marker,tag=gosh.safehouse.anchor,limit=1] run function gosh_safehouse:internal/check_entry
execute as @a[tag=!gosh.sh.now_in,scores={gosh.sh.in=1}] at @s run function gosh_safehouse:internal/on_leave
execute as @a[scores={gosh_sh=..-1}] at @s run function gosh_safehouse:internal/ui/trigger_dispatch
execute as @a[scores={gosh_sh=1..}] at @s run function gosh_safehouse:internal/ui/trigger_dispatch
