# ============================================================
# gosh:debug/spawn_test_range —— 在玩家正前方摆一排 4 个兵种
# 用法：站在**平地**、面向空地方向，先抬头/低头都不影响（已锁定俯仰角）
# 注意：NPC 的 opposed 含 players，生成后会立刻攻击你 —— 测试时穿好甲
# ============================================================
execute at @s rotated ~ 0 anchored feet positioned ^ ^ ^7 run function gosh:chapter1/spawn_raider_sentry
execute at @s rotated ~ 0 anchored feet positioned ^ ^ ^9 run function gosh:chapter1/spawn_raider_suit_boss
execute at @s rotated ~ 0 anchored feet positioned ^ ^ ^11 run function gosh:chapter1/spawn_raider_heavy
execute at @s rotated ~ 0 anchored feet positioned ^ ^ ^13 run function gosh:chapter1/spawn_raider_lt
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"已生成 4 个兵种：放哨兵 / 西装头目 / 重装保安 / 小头目（前排到后排）。记得掐表测「发现→开火」时间","color":"yellow"}]
