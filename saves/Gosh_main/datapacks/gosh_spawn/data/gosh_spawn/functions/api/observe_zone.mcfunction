# @s 为玩家。只观察 Spawn 已提交的现场，绝不触发扫描、楼梯通过或派兵。
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b}
execute unless data storage gosh_spawn:runtime info{state:"active"} run return 0
execute unless data storage gosh_spawn:state {paused:0b} run return 0
execute unless data storage gosh_spawn:state context.zone_epoch run return 0
execute if data storage gosh_spawn:state context{zone:"off"} run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_enemy",state:"active"}] run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator] run return 0
execute if entity @s[nbt={Health:0f}] run return 0
data modify storage gosh_protocol:call result set value {ok:1b,inside:0b}
data modify storage gosh_protocol:call result.context set from storage gosh_spawn:state context
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute if data storage gosh_spawn:state context{zone:"1b"} if data storage gosh_spawn:runtime zones."1b".gate[0] unless data storage gosh_spawn:state scenes.s1{passed:1b} run return 0
# 只取边界，点位覆盖不能含 bounds。避开扫描队列、完整点位表及普通 API 工作字段。
data remove storage gosh_spawn:work watch_boxes
execute if data storage gosh_spawn:state context{scene:"s1",zone:"1a"} run data modify storage gosh_spawn:work watch_boxes set from storage gosh_spawn:runtime zones."1a".bounds
execute if data storage gosh_spawn:state context{scene:"s1",zone:"1a"} if data storage gosh_spawn:state overrides[{target:{zone:"1a"}}].bounds run data modify storage gosh_spawn:work watch_boxes set from storage gosh_spawn:state overrides[{target:{zone:"1a"}}].bounds
execute if data storage gosh_spawn:state context{scene:"s1",zone:"1b"} run data modify storage gosh_spawn:work watch_boxes set from storage gosh_spawn:runtime zones."1b".bounds
execute if data storage gosh_spawn:state context{scene:"s1",zone:"1b"} if data storage gosh_spawn:state overrides[{target:{zone:"1b"}}].bounds run data modify storage gosh_spawn:work watch_boxes set from storage gosh_spawn:state overrides[{target:{zone:"1b"}}].bounds
execute if data storage gosh_spawn:state context{scene:"s2",zone:"2a"} run data modify storage gosh_spawn:work watch_boxes set from storage gosh_spawn:runtime zones."2a".bounds
execute if data storage gosh_spawn:state context{scene:"s2",zone:"2a"} if data storage gosh_spawn:state overrides[{target:{zone:"2a"}}].bounds run data modify storage gosh_spawn:work watch_boxes set from storage gosh_spawn:state overrides[{target:{zone:"2a"}}].bounds
execute if data storage gosh_spawn:state context{scene:"s2",zone:"2b"} run data modify storage gosh_spawn:work watch_boxes set from storage gosh_spawn:runtime zones."2b".bounds
execute if data storage gosh_spawn:state context{scene:"s2",zone:"2b"} if data storage gosh_spawn:state overrides[{target:{zone:"2b"}}].bounds run data modify storage gosh_spawn:work watch_boxes set from storage gosh_spawn:state overrides[{target:{zone:"2b"}}].bounds
execute unless data storage gosh_spawn:work watch_boxes[0] run data modify storage gosh_protocol:call result set value {ok:0b}
execute unless data storage gosh_spawn:work watch_boxes[0] run return 0
execute store result score #watch_x gosh.sp.tmp run data get entity @s Pos[0]
execute store result score #watch_y gosh.sp.tmp run data get entity @s Pos[1]
execute store result score #watch_z gosh.sp.tmp run data get entity @s Pos[2]
function gosh_spawn:internal/observe_box
data remove storage gosh_spawn:work watch_boxes
