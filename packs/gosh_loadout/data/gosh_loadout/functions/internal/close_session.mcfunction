# 清掉 trigger 分数也会撤销 enable。即使会话实体所在区块卸载，旧按钮也立即失效。
scoreboard players reset * gosh_lo
scoreboard players reset * gosh.lo.session
kill @e[type=minecraft:marker,tag=gosh.loadout.session]
