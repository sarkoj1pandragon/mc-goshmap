# 玩家只读入口。单独拼装显示数据，不使用业务工作区或协议包。
execute if data storage gosh_enemy:config issue run tellraw @s [{"text":""},{"text":"[敌人数值] 未采用新配置，请检查 ","color":"red"},{"nbt":"issue","storage":"gosh_enemy:config","color":"yellow"}]
execute unless data storage gosh_enemy:runtime info{state:"active"} run tellraw @s [{"text":""},{"text":"敌人包未启用。当前状态为 ","color":"yellow"},{"nbt":"info.state","storage":"gosh_enemy:runtime","color":"white"}]
execute unless data storage gosh_enemy:runtime info{state:"active"} run return 0
execute if data storage gosh_enemy:config issue run tellraw @s [{"text":""},{"text":"以下显示上一次有效配置及当前临时调整。","color":"yellow"}]
tellraw @s [{"text":""},{"text":"敌人数值 · 下次生成","color":"gold"},{"text":"  生命 ×","color":"gray"},{"nbt":"tuning.hp_multiplier","storage":"gosh_enemy:state","color":"white"},{"text":"  移速 ×","color":"gray"},{"nbt":"tuning.speed_multiplier","storage":"gosh_enemy:state","color":"white"}]
tellraw @s [{"text":""},{"text":"人数上限  普通 ","color":"gray"},{"nbt":"tuning.cap_normal","storage":"gosh_enemy:state","color":"white"},{"text":"  含增援 ","color":"gray"},{"nbt":"tuning.cap_alarm","storage":"gosh_enemy:state","color":"white"}]
tellraw @s [{"text":""},{"text":"追踪距离  普通 ","color":"gray"},{"nbt":"tuning.follow_normal","storage":"gosh_enemy:state","color":"white"},{"text":"  增援 ","color":"gray"},{"nbt":"tuning.follow_reinforce","storage":"gosh_enemy:state","color":"white"}]
tellraw @s [{"text":""},{"text":"主动发现  固定哨默认 ","color":"gray"},{"nbt":"tuning.sight","storage":"gosh_enemy:state","color":"white"},{"text":"  普通巡逻 ","color":"gray"},{"nbt":"tuning.patrol_sight","storage":"gosh_enemy:state","color":"white"}]

tellraw @s [{"text":"特殊点追踪  RS-05 巡逻 ","color":"gray"},{"nbt":"active.actors.RS-05.route_follow","storage":"gosh_enemy:config","color":"white"},{"text":"  RS-06 广告牌 "},{"nbt":"active.actors.RS-06.route_follow","storage":"gosh_enemy:config","color":"white"}]
data modify storage gosh_enemy:config view set value {rows:[]}
data modify storage gosh_enemy:config view.actors set from storage gosh_enemy:runtime actors
data modify storage gosh_enemy:config view.tests set from storage gosh_enemy:runtime tests
data modify storage gosh_enemy:config view.actors.RS-01.sight set from storage gosh_enemy:state tuning.sight
data modify storage gosh_enemy:config view.actors.RS-10.sight set from storage gosh_enemy:state tuning.sight
data modify storage gosh_enemy:config view.actors merge from storage gosh_enemy:state tuning.actor_overrides
data modify storage gosh_enemy:config view.tests merge from storage gosh_enemy:state tuning.test_roles
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-01
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-02
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-03
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-04
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-05
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-06
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-07
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-08
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-09
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-10
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-11
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-12
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-13
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-14
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.actors.RS-15
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.tests.sentry
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.tests.smg
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.tests.heavy
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.tests.lt
data modify storage gosh_enemy:config view.rows append from storage gosh_enemy:config view.tests.boss
tellraw @s [{"text":""},{"text":"角色  生命 / 移速 / 弹匣 / 上膛 / 追踪 / 视野","color":"aqua"}]
execute if data storage gosh_enemy:config view.rows[0] run function gosh_enemy:internal/config/show
data remove storage gosh_enemy:config view
tellraw @s [{"text":""},{"text":"追踪为 0 时继承特殊点或全局距离。RS-01、RS-10 显示固定哨视野。","color":"gray"}]
