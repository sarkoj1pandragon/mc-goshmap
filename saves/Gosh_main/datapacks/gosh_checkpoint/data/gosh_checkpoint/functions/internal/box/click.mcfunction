advancement revoke @s only gosh_checkpoint:box
function gosh_checkpoint:api/claim
execute if data storage gosh_protocol:call result{ok:1b} run tellraw @s [{"text":"[补给箱] ","color":"gold"},{"text":"生命和备弹已补满，随身急救包 × ","color":"green"},{"score":{"name":"#target","objective":"gosh.cp.tmp"},"color":"white"}]
execute if data storage gosh_protocol:call result{reason:"wrong_stage"} run tellraw @s {"text":"[补给箱] 还没到这处检查点，暂时不能领。","color":"gray"}
execute if data storage gosh_protocol:call result{reason:"closed"} run tellraw @s {"text":"[补给箱] 重试后已补充物资，这箱不能再领了。","color":"gray"}
execute if data storage gosh_protocol:call result{reason:"used"} run tellraw @s {"text":"[补给箱] 这箱物资已经领过了。","color":"gray"}
execute if data storage gosh_protocol:call result{reason:"already_full"} run tellraw @s {"text":"[补给箱] 生命和物资都已满，稍后还可以来领。","color":"aqua"}
execute unless data storage gosh_protocol:call result{ok:1b} unless data storage gosh_protocol:call result{reason:"wrong_stage"} unless data storage gosh_protocol:call result{reason:"closed"} unless data storage gosh_protocol:call result{reason:"used"} unless data storage gosh_protocol:call result{reason:"already_full"} run tellraw @s {"text":"[补给箱] 补给没领成，次数还在。检查背包和配装后再试。","color":"yellow"}
data remove storage gosh_protocol:call result
