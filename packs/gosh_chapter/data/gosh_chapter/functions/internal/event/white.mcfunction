# 只在同步广播里读取当前 1B 实名成员的死亡。卸载、清场和半血都不能解锁。
execute unless data storage gosh_enemy:event packet{scene:"s1",zone:"1b",point_id:"trade_white",actor_id:"RS-07",event:"death",slot:1} run return 0
execute unless data storage gosh_chapter:runtime info{state:"active"} run return 0
execute unless data storage gosh_chapter:state {enabled:1b,debug:0b,run:{started:1b,settled:0b,chapter_stage:15,scene:"s1",spawn:{scene:"s1",zone:"1b"}}} run return 0
execute if data storage gosh_chapter:state pending run return 0
execute if data storage gosh_chapter:state run.facts.card_source run return 0
execute unless data storage gosh_chapter:state run.spawn.op run return 0
execute unless data storage gosh_enemy:event packet.member_id run return 0
execute unless data storage gosh_enemy:event packet.round run return 0
execute unless data storage gosh_chapter:state run.spawn.round run return 0
execute store result score #event gosh.ch.tmp run data get storage gosh_enemy:event packet.round
execute store result score #present gosh.ch.tmp run data get storage gosh_chapter:state run.spawn.round
execute unless score #event gosh.ch.tmp = #present gosh.ch.tmp run return 0
execute unless data storage gosh_enemy:event packet.clear_epoch run return 0
execute unless data storage gosh_chapter:state run.spawn.clear_epoch run return 0
execute store result score #event gosh.ch.tmp run data get storage gosh_enemy:event packet.clear_epoch
execute store result score #present gosh.ch.tmp run data get storage gosh_chapter:state run.spawn.clear_epoch
execute unless score #event gosh.ch.tmp = #present gosh.ch.tmp run return 0
execute unless data storage gosh_enemy:event packet.zone_epoch run return 0
execute unless data storage gosh_chapter:state run.spawn.zone_epoch run return 0
execute store result score #event gosh.ch.tmp run data get storage gosh_enemy:event packet.zone_epoch
execute store result score #present gosh.ch.tmp run data get storage gosh_chapter:state run.spawn.zone_epoch
execute unless score #event gosh.ch.tmp = #present gosh.ch.tmp run return 0
data modify storage gosh_chapter:state run.facts.white_member set from storage gosh_enemy:event packet.member_id
data modify storage gosh_chapter:state run.facts.card_source set from storage gosh_chapter:state run.spawn.op
data modify storage gosh_chapter:state run.facts.card_eligible set value 1b
tellraw @a [{"text":"怀特已死。","color":"gold"},{"text":"右键交易厅中央的长桌，拿走货仓门禁卡。","color":"aqua"}]
