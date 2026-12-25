execute unless score #mode gosh.al.tmp matches 3 run function gosh_alarm:internal/red
execute store result bossbar gosh_alarm:warning value run scoreboard players get #ring gosh.al.tmp
scoreboard players set #cycle gosh.al.tmp 20
scoreboard players operation #pulse gosh.al.tmp = #ring gosh.al.tmp
scoreboard players operation #pulse gosh.al.tmp %= #cycle gosh.al.tmp
execute if score #pulse gosh.al.tmp matches 0 run function gosh_alarm:internal/lamps/on
execute if score #pulse gosh.al.tmp matches 10 run function gosh_alarm:internal/lamps/off
# 只在红条期间从当前片区的警报灯重复发声，先检查再递减，结束时不补响。
execute unless score #beep gosh.al.tmp matches 1.. run function gosh_alarm:internal/lamps/sound
scoreboard players remove #beep gosh.al.tmp 1
scoreboard players remove #ring gosh.al.tmp 1
execute if score #ring gosh.al.tmp matches 0 run function gosh_alarm:internal/lamps/off
