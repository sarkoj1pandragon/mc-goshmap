# 仅补齐缺失计分板与默认元数据，绝不覆盖已有实例记录。
scoreboard objectives add gosh.sh.in dummy
scoreboard objectives add gosh.sh.prompt dummy
execute unless data storage gosh_safehouse:state scene run data merge storage gosh_safehouse:state {scene:"motel_204",bound_scene:""}
