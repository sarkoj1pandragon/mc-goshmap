# 在调用订阅者之前提交销账或半血标志。独立事件通道，订阅者只读。
data modify storage gosh_enemy:event packet set value {}
data modify storage gosh_enemy:event packet.scene set from storage gosh_enemy:work match.scene
data modify storage gosh_enemy:event packet.zone set from storage gosh_enemy:work match.zone
data modify storage gosh_enemy:event packet.round set from storage gosh_enemy:work match.round
data modify storage gosh_enemy:event packet.clear_epoch set from storage gosh_enemy:work match.clear_epoch
data modify storage gosh_enemy:event packet.actor_id set from storage gosh_enemy:work match.actor_id
data modify storage gosh_enemy:event packet.point_id set from storage gosh_enemy:work match.point_id
data modify storage gosh_enemy:event packet.event set from storage gosh_enemy:work fact
data modify storage gosh_enemy:event packet.zone_epoch set from storage gosh_enemy:work match.zone_epoch
data modify storage gosh_enemy:event packet.member_id set from storage gosh_enemy:work match.member_id
data modify storage gosh_enemy:event packet.slot set from storage gosh_enemy:work match.slot
function #gosh_enemy:on_actor_event
data remove storage gosh_enemy:event packet
