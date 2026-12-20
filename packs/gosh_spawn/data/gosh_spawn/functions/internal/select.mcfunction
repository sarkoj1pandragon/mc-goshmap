# 切换前预检。只有 Enemy 确认清退和新代号后才提交工作片区。
execute unless data storage gosh_spawn:work req{zone:"off"} run function gosh_spawn:internal/prepare_scene
execute if data storage gosh_spawn:work req{zone:"off"} run function gosh_spawn:internal/closing
execute unless data storage gosh_spawn:work out{ok:1b} run return 0
function gosh_spawn:internal/zone
data modify storage gosh_spawn:work out set value {ok:0b,reason:"invalid_zone"}
execute unless data storage gosh_spawn:work req{zone:"off"} unless data storage gosh_spawn:work z.scene run return 0
data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work req.scene
execute if data storage gosh_spawn:work z.scene store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work z.scene
execute if data storage gosh_spawn:work z.scene if score #diff gosh.sp.tmp matches 1 run return 0
data modify storage gosh_spawn:work out.reason set value "stale_order"
execute store result score #prior gosh.sp.tmp run data get storage gosh_spawn:work scene.round
execute store result score #next gosh.sp.tmp run data get storage gosh_spawn:work req.round
execute unless score #next gosh.sp.tmp matches 1.. run return 0
execute if score #next gosh.sp.tmp < #prior gosh.sp.tmp run return 0
execute if score #next gosh.sp.tmp = #prior gosh.sp.tmp run function gosh_spawn:internal/check_order
execute if score #next gosh.sp.tmp = #prior gosh.sp.tmp unless score #valid gosh.sp.tmp matches 1 run return 0
scoreboard players add #prior gosh.sp.tmp 1
execute if score #next gosh.sp.tmp > #prior gosh.sp.tmp run return 0
execute if score #next gosh.sp.tmp = #prior gosh.sp.tmp run data modify storage gosh_spawn:work scene set value {consumed:[]}
data modify storage gosh_spawn:work ctx set from storage gosh_spawn:work req
execute store result score #epoch gosh.sp.tmp run data get storage gosh_spawn:work external.context.zone_epoch
scoreboard players add #epoch gosh.sp.tmp 1
execute store result storage gosh_spawn:work ctx.zone_epoch int 1 run scoreboard players get #epoch gosh.sp.tmp
# 曾提交到 Enemy 但 Spawn 未收回执的操作先对账，不再分配新代号。
data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work external.context
data remove storage gosh_spawn:work cmp.zone_epoch
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work req
execute if score #diff gosh.sp.tmp matches 0 run data modify storage gosh_spawn:work ctx set from storage gosh_spawn:work external.context
data modify storage gosh_protocol:call packet set value {}
data modify storage gosh_protocol:call packet.context set from storage gosh_spawn:work ctx
data modify storage gosh_protocol:call packet.expected set from storage gosh_spawn:work external.context
execute store result storage gosh_protocol:call packet.must int 1 run scoreboard players get #must gosh.sp.tmp
execute if data storage gosh_spawn:work z.anchor run data modify storage gosh_protocol:call packet.anchor set from storage gosh_spawn:work z.anchor
# 1A 无必需点，进入 1B 前地上成员已清退。1B 继续完整预留两名交易角色。
execute if data storage gosh_spawn:work req{scene:"s1",zone:"1a"} run data modify storage gosh_protocol:call packet.must set value 0
function gosh_spawn:internal/call/enemy/select
data modify storage gosh_spawn:work out set from storage gosh_spawn:work res
execute unless data storage gosh_spawn:work res{ok:1b} run return 0
execute unless data storage gosh_spawn:work res.context.zone_epoch run data modify storage gosh_spawn:work out set value {ok:0b,reason:"bad_reply"}
execute unless data storage gosh_spawn:work res.context.zone_epoch run return 0
data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work ctx
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work res.context
execute if score #diff gosh.sp.tmp matches 1 run data modify storage gosh_spawn:work out set value {ok:0b,reason:"bad_reply"}
execute if score #diff gosh.sp.tmp matches 1 run return 0
data modify storage gosh_spawn:state order set from storage gosh_spawn:work req
data modify storage gosh_spawn:state context set from storage gosh_spawn:work ctx
data remove storage gosh_spawn:state last_scan
data remove storage gosh_spawn:runtime pending
data modify storage gosh_spawn:work scene.run_id set from storage gosh_spawn:work req.run_id
data modify storage gosh_spawn:work scene.round set from storage gosh_spawn:work req.round
data modify storage gosh_spawn:work scene.clear_epoch set from storage gosh_spawn:work req.clear_epoch
data modify storage gosh_spawn:work scene.zone set from storage gosh_spawn:work req.zone
data modify storage gosh_spawn:work scene.op set from storage gosh_spawn:work req.op
data modify storage gosh_spawn:work scene.consumed set from storage gosh_spawn:work res.consumed
function gosh_spawn:internal/save
data remove storage gosh_spawn:work out.consumed
