scoreboard players set #ok gosh.lo.tmp 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"no_space"}
tellraw @s [{"text":"背包空间不足。需要 ","color":"red"},{"score":{"name":"#need","objective":"gosh.lo.tmp"},"color":"yellow"},{"text":" 格，可用 ","color":"red"},{"score":{"name":"#free","objective":"gosh.lo.tmp"},"color":"yellow"},{"text":" 格（含可释放的格子）。","color":"red"}]
