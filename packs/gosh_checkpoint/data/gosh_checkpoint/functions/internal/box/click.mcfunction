advancement revoke @s only gosh_checkpoint:box
function gosh_checkpoint:api/claim
execute if data storage gosh_protocol:call result{ok:1b} run tellraw @s [{"text":"[补给箱] ","color":"gold"},{"text":"生命和备弹已补满，随身急救包 × ","color":"green"},{"score":{"name":"#target","objective":"gosh.cp.tmp"},"color":"white"}]
execute if data storage gosh_protocol:call result{reason:"wrong_stage"} run tellraw @s {"text":"[补给箱] 当前检查点未开放。","color":"gray"}
execute if data storage gosh_protocol:call result{reason:"closed"} run tellraw @s {"text":"[补给箱] 本检查点已重试，只提供重生配给。","color":"gray"}
execute if data storage gosh_protocol:call result{reason:"used"} run tellraw @s {"text":"[补给箱] 本局已领取过这箱物资。","color":"gray"}
execute if data storage gosh_protocol:call result{reason:"already_full"} run tellraw @s {"text":"[补给箱] 生命和物资都已满，稍后还可以来领。","color":"aqua"}
execute unless data storage gosh_protocol:call result{ok:1b} unless data storage gosh_protocol:call result{reason:"wrong_stage"} unless data storage gosh_protocol:call result{reason:"closed"} unless data storage gosh_protocol:call result{reason:"used"} unless data storage gosh_protocol:call result{reason:"already_full"} run tellraw @s {"text":"[补给箱] 本次未领取，已保留次数。请检查背包和配装。","color":"yellow"}
data remove storage gosh_protocol:call result
