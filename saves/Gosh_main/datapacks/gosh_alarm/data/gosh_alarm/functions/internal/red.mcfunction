scoreboard players set #mode gosh.al.tmp 3
bossbar set gosh_alarm:warning max 400
bossbar set gosh_alarm:warning color red
bossbar set gosh_alarm:warning players @s
execute if data storage gosh_alarm:runtime context{zone:"1a"} run bossbar set gosh_alarm:warning name {"text":"区域警报  ·  加油站地面","color":"red","bold":true}
execute if data storage gosh_alarm:runtime context{zone:"1b"} run bossbar set gosh_alarm:warning name {"text":"区域警报  ·  加油站地下","color":"red","bold":true}
execute if data storage gosh_alarm:runtime context{zone:"2a"} run bossbar set gosh_alarm:warning name {"text":"区域警报  ·  货仓外围","color":"red","bold":true}
execute if data storage gosh_alarm:runtime context{zone:"2b"} run bossbar set gosh_alarm:warning name {"text":"区域警报  ·  主仓","color":"red","bold":true}
bossbar set gosh_alarm:warning visible true
