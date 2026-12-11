# gosh:system/reset_done —— 解除重入锁（由 _reset_body 用 schedule 调用）
scoreboard players set gosh_state resetting 0
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"已回到检查点，敌人已重刷","color":"green"}]
