# 确认五个展示挂板所在区块已加载且方块就位后再消费刷新标志。
execute if loaded ~5 ~1 ~-4 if loaded ~5 ~2 ~0 if block ~5 ~2 ~-3 tacz:glow_gun_pegboard if block ~5 ~1 ~-4 tacz:glow_gun_pegboard if block ~5 ~1 ~0 tacz:glow_gun_pegboard if block ~5 ~1 ~-2 tacz:glow_gun_pegboard if block ~5 ~2 ~-1 tacz:glow_gun_pegboard run function gosh_safehouse:internal/rack/update
