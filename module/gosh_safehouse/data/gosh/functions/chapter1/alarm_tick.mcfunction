# ============================================================
# gosh:chapter1/alarm_tick —— 每 tick 由 gosh:tick 调用（1.5 警报最小闭环）
#
# 判定「无消音开枪」用弹匣差分：TaCZ 每开一枪把 GunCurrentAmmoCount -1，
# 「本 tick 弹数 < 上一 tick 弹数」= 开过枪。
#
# 2026-12-12 防误判（用户确认要修）：换枪/换弹/刚掏枪那一帧弹数会突变，会被当成开枪。
#   修法：只有在「上一 tick 也拿着枪」且「手持槽没变」时才做差分；换槽/换枪当帧直接重新同步。
# ============================================================

# --- 0. 手持槽变化检测 + 是否持枪 ---
scoreboard players set @a gosh.switch 0
execute as @a run execute store result score @s gosh.slot from entity @s SelectedItemSlot
execute as @a unless score @s gosh.slot = @s gosh.slot_prev run scoreboard players set @s gosh.switch 1
scoreboard players set @a gosh.had 0
execute as @a if data entity @s SelectedItem.tag.GunCurrentAmmoCount run scoreboard players set @s gosh.had 1

# --- 1. 读当前弹数 ---
execute as @a[scores={gosh.had=1}] run execute store result score @s gosh.ammo from entity @s SelectedItem.tag.GunCurrentAmmoCount

# --- 2. 差值：必须「上 tick 也持枪 + 槽没换」才算开过枪 ---
scoreboard players set @a gosh.fired 0
scoreboard players set @a gosh.diff 0
execute as @a[scores={gosh.had=1,gosh.hadprev=1,gosh.switch=0}] run scoreboard players operation @s gosh.diff = @s gosh.ammo_prev
execute as @a[scores={gosh.had=1,gosh.hadprev=1,gosh.switch=0}] run scoreboard players operation @s gosh.diff -= @s gosh.ammo
execute as @a[scores={gosh.diff=1..}] run scoreboard players set @s gosh.fired 1

# --- 3. 消音器白名单（枪包里 9 款消音器）---
scoreboard players set @a gosh.silent 0
execute as @a[scores={gosh.fired=1}] if data entity @s {SelectedItem:{tag:{AttachmentMUZZLE:{tag:{AttachmentId:"tacz:muzzle_silencer_wraith"}}}}} run scoreboard players set @s gosh.silent 1
execute as @a[scores={gosh.fired=1}] if data entity @s {SelectedItem:{tag:{AttachmentMUZZLE:{tag:{AttachmentId:"tacz:muzzle_silencer_phantom_s1"}}}}} run scoreboard players set @s gosh.silent 1
execute as @a[scores={gosh.fired=1}] if data entity @s {SelectedItem:{tag:{AttachmentMUZZLE:{tag:{AttachmentId:"tacz:muzzle_silencer_ursus"}}}}} run scoreboard players set @s gosh.silent 1
execute as @a[scores={gosh.fired=1}] if data entity @s {SelectedItem:{tag:{AttachmentMUZZLE:{tag:{AttachmentId:"tacz:muzzle_silencer_mirage"}}}}} run scoreboard players set @s gosh.silent 1
execute as @a[scores={gosh.fired=1}] if data entity @s {SelectedItem:{tag:{AttachmentMUZZLE:{tag:{AttachmentId:"tacz:muzzle_silencer_ptilopsis"}}}}} run scoreboard players set @s gosh.silent 1
execute as @a[scores={gosh.fired=1}] if data entity @s {SelectedItem:{tag:{AttachmentMUZZLE:{tag:{AttachmentId:"tacz:muzzle_silencer_sg"}}}}} run scoreboard players set @s gosh.silent 1
execute as @a[scores={gosh.fired=1}] if data entity @s {SelectedItem:{tag:{AttachmentMUZZLE:{tag:{AttachmentId:"tacz:muzzle_silencer_socom_rc1"}}}}} run scoreboard players set @s gosh.silent 1
execute as @a[scores={gosh.fired=1}] if data entity @s {SelectedItem:{tag:{AttachmentMUZZLE:{tag:{AttachmentId:"tacz:muzzle_silencer_vulture"}}}}} run scoreboard players set @s gosh.silent 1
execute as @a[scores={gosh.fired=1}] if data entity @s {SelectedItem:{tag:{AttachmentMUZZLE:{tag:{AttachmentId:"tacz:muzzle_silencer_knight_qd"}}}}} run scoreboard players set @s gosh.silent 1

# --- 4. 未消音 + 警报未响 + 48 格内有敌对 NPC → 拉警报 ---
execute as @a[scores={gosh.fired=1,gosh.silent=0}] if score gosh_alarm gosh.alarm matches 0 if entity @e[type=tacznpcs:npc,tag=gosh.hostile,distance=..48,limit=1] run function gosh:chapter1/alarm_on

# --- 5. 记录本 tick 状态，供下一 tick 比较 ---
execute as @a[scores={gosh.had=1}] run scoreboard players operation @s gosh.ammo_prev = @s gosh.ammo
execute as @a run scoreboard players operation @s gosh.slot_prev = @s gosh.slot
execute as @a run scoreboard players operation @s gosh.hadprev = @s gosh.had
