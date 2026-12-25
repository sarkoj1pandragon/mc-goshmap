# 真实调试入口，调用方为玩家。重试只读取已保存的检查点。
data remove storage gosh_chapter:work jump
data modify storage gosh_chapter:work jump set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
execute unless data storage gosh_chapter:work jump{mode:"debug",stage:10} unless data storage gosh_chapter:work jump{mode:"debug",stage:0} run data remove storage gosh_chapter:work jump.fresh
execute unless data storage gosh_chapter:state run{started:1b} run data remove storage gosh_chapter:work jump.fresh
data modify storage gosh_protocol:call result set value {ok:0b,reason:"inactive"}
execute unless data storage gosh_chapter:runtime info{state:"active"} run return 0
execute unless data storage gosh_chapter:state {enabled:1b} run return 0
data modify storage gosh_protocol:call result.reason set value "invalid_player"
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
data modify storage gosh_protocol:call result.reason set value "busy"
execute if data storage gosh_chapter:state pending run return 0
execute if data storage gosh_chapter:state {debug:1b} run return 0
data modify storage gosh_protocol:call result.reason set value "invalid_mode"
execute unless data storage gosh_chapter:work jump{mode:"debug"} unless data storage gosh_chapter:work jump{mode:"retry"} run return 0
data modify storage gosh_protocol:call result.reason set value "no_checkpoint"
execute if data storage gosh_chapter:work jump{mode:"retry"} unless data storage gosh_chapter:state run{started:1b,settled:0b} run return 0
execute if data storage gosh_chapter:work jump{mode:"retry"} run data remove storage gosh_chapter:work jump.stage
execute if data storage gosh_chapter:work jump{mode:"retry"} run data modify storage gosh_chapter:work jump.stage set from storage gosh_chapter:state run.checkpoint
data remove storage gosh_chapter:work target
execute if data storage gosh_chapter:work jump{stage:0} run data modify storage gosh_chapter:work target set value {chapter_stage:0,checkpoint:0,scene:"safehouse",safe:0b,facts:{},settled:0b}
execute if data storage gosh_chapter:work jump{stage:0} run data modify storage gosh_chapter:work destination set value "off"
execute if data storage gosh_chapter:work jump{stage:10} run data modify storage gosh_chapter:work target set value {chapter_stage:10,checkpoint:10,scene:"s1",safe:0b,facts:{},settled:0b}
execute if data storage gosh_chapter:work jump{stage:10} run data modify storage gosh_chapter:work destination set value "1a"
execute if data storage gosh_chapter:work jump{stage:15} run data modify storage gosh_chapter:work target set value {chapter_stage:15,checkpoint:15,scene:"s1",safe:0b,facts:{},settled:0b}
execute if data storage gosh_chapter:work jump{stage:15} run data modify storage gosh_chapter:work destination set value "1b"
execute if data storage gosh_chapter:work jump{stage:20} run data modify storage gosh_chapter:work target set value {chapter_stage:20,checkpoint:20,scene:"s1",safe:0b,facts:{},settled:0b}
execute if data storage gosh_chapter:work jump{stage:20} run data modify storage gosh_chapter:work destination set value "off"
execute if data storage gosh_chapter:work jump{stage:30} run data modify storage gosh_chapter:work target set value {chapter_stage:30,checkpoint:30,scene:"s2",safe:1b,facts:{},settled:0b}
execute if data storage gosh_chapter:work jump{stage:30} run data modify storage gosh_chapter:work destination set value "off"
execute if data storage gosh_chapter:work jump{stage:40} run data modify storage gosh_chapter:work target set value {chapter_stage:40,checkpoint:40,scene:"s2",safe:0b,facts:{},settled:0b}
execute if data storage gosh_chapter:work jump{stage:40} run data modify storage gosh_chapter:work destination set value "2b"
execute if data storage gosh_chapter:work jump{stage:50} run data modify storage gosh_chapter:work target set value {chapter_stage:50,checkpoint:50,scene:"s2",safe:0b,facts:{},settled:0b}
execute if data storage gosh_chapter:work jump{stage:50} run data modify storage gosh_chapter:work destination set value "off"
# 只有真正从出口逃脱的存档才继承门禁卡。调试跳转和 CP-15 重试都重置。
execute if data storage gosh_chapter:work jump{mode:"retry",stage:20} if data storage gosh_chapter:state run.facts{escaped:1b} run data modify storage gosh_chapter:work target.facts set from storage gosh_chapter:state run.facts
execute if data storage gosh_chapter:work jump{mode:"retry"} if data storage gosh_chapter:work target{scene:"s2"} run function gosh_chapter:internal/warehouse/retry
data modify storage gosh_protocol:call result.reason set value "invalid_stage"
execute unless data storage gosh_chapter:work target run return 0
data modify storage gosh_protocol:call result.reason set value "missing_service"
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_spawn",state:"active"}] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_enemy",state:"active"}] run return 0
execute at @s run function gosh_chapter:internal/jump/apply
