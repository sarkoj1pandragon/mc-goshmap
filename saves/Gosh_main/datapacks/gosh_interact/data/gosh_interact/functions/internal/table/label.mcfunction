execute unless data storage gosh_interact:work task{card_eligible:1b} run data merge entity @s {text:'{"text":"先解决怀特","color":"gray"}'}
execute if data storage gosh_interact:work task{card_eligible:1b,card_verified:0b} run data merge entity @s {text:'{"text":"右键 · 领取货仓门禁卡","color":"aqua"}'}
execute if data storage gosh_interact:work task{card_verified:1b} run data merge entity @s {text:'{"text":"西南暗门已开 · 丢卡可右键补领","color":"green"}'}
