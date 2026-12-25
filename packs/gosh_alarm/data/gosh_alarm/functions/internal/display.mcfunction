scoreboard players operation #pct gosh.al.tmp = #peak gosh.al.tmp
scoreboard players operation #pct gosh.al.tmp *= #hundred gosh.al.tmp
scoreboard players operation #pct gosh.al.tmp /= #max gosh.al.tmp
execute if score #latched gosh.al.tmp matches 1 run scoreboard players set #pct gosh.al.tmp 0
execute if score #pct gosh.al.tmp matches 0 unless score #mode gosh.al.tmp matches 0 run bossbar set gosh_alarm:warning visible false
execute if score #pct gosh.al.tmp matches 0 run scoreboard players set #mode gosh.al.tmp 0
execute if score #pct gosh.al.tmp matches 0 run return 0
execute unless score #mode gosh.al.tmp matches 1..2 run bossbar set gosh_alarm:warning max 120
execute unless score #mode gosh.al.tmp matches 1..2 run bossbar set gosh_alarm:warning players @s
execute unless score #mode gosh.al.tmp matches 1..2 run bossbar set gosh_alarm:warning visible true
execute if score #pct gosh.al.tmp matches ..74 unless score #mode gosh.al.tmp matches 1 run bossbar set gosh_alarm:warning color yellow
execute if score #pct gosh.al.tmp matches 75.. unless score #mode gosh.al.tmp matches 2 run bossbar set gosh_alarm:warning color red
execute if score #pct gosh.al.tmp matches ..74 run scoreboard players set #mode gosh.al.tmp 1
execute if score #pct gosh.al.tmp matches 75.. run scoreboard players set #mode gosh.al.tmp 2
execute store result bossbar gosh_alarm:warning value run scoreboard players get #peak gosh.al.tmp
bossbar set gosh_alarm:warning name [{"text":"正在暴露   ","color":"gold"},{"score":{"name":"#pct","objective":"gosh.al.tmp"},"color":"white"},{"text":"%","color":"white"}]
