# 只复制本次广播的剧情事实，不从事件回调重入调度。
execute unless data storage gosh_enemy:event packet{scene:"s2",slot:1} run return 0
execute unless data storage gosh_enemy:event packet.member_id run return 0
execute unless data storage gosh_chapter:runtime info{state:"active"} run return 0
execute unless data storage gosh_chapter:state {enabled:1b,debug:0b,run:{started:1b,settled:0b,scene:"s2",spawn:{scene:"s2"}}} run return 0
execute if data storage gosh_chapter:state pending run return 0
execute unless data storage gosh_enemy:event packet.zone run return 0
data modify storage gosh_chapter:work identity set from storage gosh_chapter:state run.spawn.zone
execute store success score #diff gosh.ch.tmp run data modify storage gosh_chapter:work identity set from storage gosh_enemy:event packet.zone
execute if score #diff gosh.ch.tmp matches 1 run return 0
execute unless data storage gosh_enemy:event packet.round run return 0
data modify storage gosh_chapter:work identity set from storage gosh_chapter:state run.spawn.round
execute store success score #diff gosh.ch.tmp run data modify storage gosh_chapter:work identity set from storage gosh_enemy:event packet.round
execute if score #diff gosh.ch.tmp matches 1 run return 0
execute unless data storage gosh_enemy:event packet.zone_epoch run return 0
data modify storage gosh_chapter:work identity set from storage gosh_chapter:state run.spawn.zone_epoch
execute store success score #diff gosh.ch.tmp run data modify storage gosh_chapter:work identity set from storage gosh_enemy:event packet.zone_epoch
execute if score #diff gosh.ch.tmp matches 1 run return 0
execute unless data storage gosh_enemy:event packet.clear_epoch run return 0
data modify storage gosh_chapter:work identity set from storage gosh_chapter:state run.spawn.clear_epoch
execute store success score #diff gosh.ch.tmp run data modify storage gosh_chapter:work identity set from storage gosh_enemy:event packet.clear_epoch
execute if score #diff gosh.ch.tmp matches 1 run return 0
execute if data storage gosh_chapter:state run{chapter_stage:30} if data storage gosh_enemy:event packet{zone:"2a",point_id:"s2a_sparky",actor_id:"RS-12",event:"death"} run data modify storage gosh_chapter:state run.facts.warehouse.sparky_dead set value 1b
execute if data storage gosh_chapter:state run{chapter_stage:40} if data storage gosh_enemy:event packet{zone:"2b",point_id:"s2b_lens",actor_id:"RS-13",event:"death"} run data modify storage gosh_chapter:state run.facts.warehouse.lens_dead set value 1b
execute if data storage gosh_chapter:state run{chapter_stage:40} if data storage gosh_enemy:event packet{zone:"2b",point_id:"s2b_butcher",actor_id:"RS-15",event:"half_hp"} run data modify storage gosh_chapter:state run.facts.warehouse.final_alarm set value 1b
execute if data storage gosh_chapter:state run{chapter_stage:40} if data storage gosh_enemy:event packet{zone:"2b",point_id:"s2b_butcher",actor_id:"RS-15",event:"death"} run data modify storage gosh_chapter:state run.facts.warehouse.butcher_dead set value 1b
execute if data storage gosh_chapter:state run.facts.warehouse{sparky_dead:1b} run data remove storage gosh_chapter:state run.facts.warehouse.reset
execute unless data storage gosh_chapter:state run.facts{power_cut:1b} if data storage gosh_enemy:event packet{event:"death",actor_id:"RS-13"} run tellraw @a {"text":"监控员已死。主仓普通警报延后 5 秒。","color":"aqua"}
