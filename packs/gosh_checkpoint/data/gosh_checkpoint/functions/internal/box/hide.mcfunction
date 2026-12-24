# 只撤去本包在当前已加载区块放置的展示和交互，保留领取记录与原有方块。
kill @e[type=minecraft:interaction,tag=gosh.cp.box]
kill @e[type=minecraft:text_display,tag=gosh.cp.label]
kill @e[type=minecraft:block_display,tag=gosh.cp.crate]
