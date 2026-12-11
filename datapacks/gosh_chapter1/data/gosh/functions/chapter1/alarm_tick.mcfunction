# ============================================================
# gosh:chapter1/alarm_tick —— 每 tick 由 gosh:tick 调用（1.5 警报最小闭环）
#
# 判定「无消音开枪」用的不是 Hurt 事件，而是**弹匣数变化**：
#   TaCZ 每开一枪会把主手枪 NBT 里的 GunCurrentAmmoCount -1，
#   所以「本 tick 弹数 < 上一 tick 弹数」= 这一 tick 开过枪。
#   好处：打空枪也算、打没打中人都算；坏处：换枪/换弹瞬间可能误判一帧，
#   用 gosh.alarm 的 0/1 幂等 + 20 秒自动复位兜住（见 alarm_on）。
#
# 消音器判定：直接比对 AttachmentMUZZLE 的 AttachmentId 是否属于「消音器」白名单。
#   枪包里的消音器共 6 款（手枪 3 + 步枪 3），换枪包版本时这里要跟着改。
# ============================================================

# --- 1. 读当前弹数 ---
scoreboard players set @a gosh.had 0
execute as @a if data entity @s SelectedItem.tag.GunCurrentAmmoCount run scoreboard players set @s gosh.had 1
execute as @a[scores={gosh.had=1}] run execute store result score @s gosh.ammo from entity @s SelectedItem.tag.GunCurrentAmmoCount

# --- 2. 弹数变小 = 开过枪（用差值，避免 `execute if score ... <` 的比较符写法）---
scoreboard players set @a gosh.fired 0
execute as @a[scores={gosh.had=1}] run scoreboard players operation @s gosh.diff = @s gosh.ammo_prev
execute as @a[scores={gosh.had=1}] run scoreboard players operation @s gosh.diff -= @s gosh.ammo
execute as @a[scores={gosh.diff=1..}] run scoreboard players set @s gosh.fired 1

# --- 3. 消音器白名单 ---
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

# --- 5. 记录本 tick 弹数，供下一 tick 比较 ---
execute as @a[scores={gosh.had=1}] run scoreboard players operation @s gosh.ammo_prev = @s gosh.ammo
