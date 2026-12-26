scoreboard objectives add gosh.en.tmp dummy
scoreboard objectives add gosh.en.route dummy
scoreboard objectives add gosh.en.leg dummy
scoreboard objectives add gosh.en.rest dummy
scoreboard objectives add gosh.en.lap dummy
scoreboard objectives add gosh.en.order dummy
scoreboard objectives add gosh.en.eyeTick dummy
scoreboard objectives add gosh.en.eye dummy
scoreboard objectives add gosh.en.rev dummy
scoreboard objectives add gosh.en.kind dummy
scoreboard objectives add gosh.en.react dummy
scoreboard objectives add gosh.en.wait dummy
scoreboard objectives add gosh.en.dmg dummy
scoreboard objectives add gosh.en.shot dummy
scoreboard objectives add gosh.en.burst dummy
scoreboard objectives add gosh.en.delay dummy
scoreboard objectives add gosh.en.post dummy
scoreboard objectives add gosh.en.aim dummy
scoreboard objectives add gosh.en.reload dummy
scoreboard objectives add gosh.en.pace dummy
scoreboard objectives add gosh.en.scene dummy
scoreboard objectives add gosh.en.zone dummy
scoreboard objectives add gosh.en.round dummy
scoreboard objectives add gosh.en.epoch dummy
scoreboard objectives add gosh.en.member dummy
scoreboard objectives add gosh.en.speed dummy
scoreboard objectives add gosh.en.edge dummy
scoreboard objectives add gosh.en.leave minecraft.custom:minecraft.leave_game
scoreboard objectives add gosh.en.seen dummy
scoreboard objectives add gosh_en trigger
scoreboard players set #clock gosh.en.tmp 0
scoreboard players set #two gosh.en.tmp 2
scoreboard players set #scale gosh.en.tmp 32
execute unless data storage gosh_enemy:state dimension run data modify storage gosh_enemy:state dimension set value "minecraft:overworld"
execute unless data storage gosh_enemy:state last_id run data modify storage gosh_enemy:state last_id set value 0
execute unless data storage gosh_enemy:state installed_templates run data modify storage gosh_enemy:state installed_templates set value ["gosh_raider_sentry","gosh_raider_smg","gosh_raider_heavy","gosh_raider_lt","gosh_raider_suit_boss"]
execute unless data storage gosh_enemy:state scenes.test_a.code run data modify storage gosh_enemy:state scenes.test_a.code set value 1
execute unless data storage gosh_enemy:state scenes.test_a.active_round run data modify storage gosh_enemy:state scenes.test_a.active_round set value 1
execute unless data storage gosh_enemy:state scenes.test_a.clear_epoch run data modify storage gosh_enemy:state scenes.test_a.clear_epoch set value 0
execute unless data storage gosh_enemy:state scenes.test_a.cleared run data modify storage gosh_enemy:state scenes.test_a.cleared set value 0b
execute unless data storage gosh_enemy:state scenes.test_a.stopped run data modify storage gosh_enemy:state scenes.test_a.stopped set value 0b
execute unless data storage gosh_enemy:state scenes.test_a.reinforce_scope run data modify storage gosh_enemy:state scenes.test_a.reinforce_scope set value "scene"
execute unless data storage gosh_enemy:state scenes.test_a.reinforced_round run data modify storage gosh_enemy:state scenes.test_a.reinforced_round set value 0
execute unless data storage gosh_enemy:state scenes.test_a.power_cut_round run data modify storage gosh_enemy:state scenes.test_a.power_cut_round set value 0
execute unless data storage gosh_enemy:state scenes.test_a.members run data modify storage gosh_enemy:state scenes.test_a.members set value []
execute unless data storage gosh_enemy:state scenes.test_a.wave run data modify storage gosh_enemy:state scenes.test_a.wave set value [{test_role:"smg",post:"roam"},{test_role:"smg",post:"roam"},{test_role:"heavy",post:"roam"}]
execute unless data storage gosh_enemy:state scenes.test_a.zones run data modify storage gosh_enemy:state scenes.test_a.zones set value {main:{bounds:[{min:[150,-4,-30],max:[211,12,31]}],trigger_center:[180d,0d,0d],trigger_radius:28,leash_radius:24,entrances:[{id:"west",pos:[160.5d,0d,0.5d]},{id:"east",pos:[200.5d,0d,0.5d]}],points:[{id:"p1",pos:[186.5d,0d,-4.5d],rot:[90f,0f],test_role:"sentry",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"p2",pos:[186.5d,0d,4.5d],rot:[90f,0f],test_role:"heavy",post:"hold",required:0b,special_drop:"",spawned_round:0}]}}
execute if data storage gosh_enemy:state scenes.test_a.zones.main unless data storage gosh_enemy:state scenes.test_a.zones.main.points run data modify storage gosh_enemy:state scenes.test_a.zones.main.points set value []
execute if data storage gosh_enemy:state scenes.test_a.zones.main unless data storage gosh_enemy:state scenes.test_a.zones.main.entrances run data modify storage gosh_enemy:state scenes.test_a.zones.main.entrances set value []
execute if data storage gosh_enemy:state scenes.test_a.zones.main unless data storage gosh_enemy:state scenes.test_a.zones.main.bounds run data modify storage gosh_enemy:state scenes.test_a.zones.main.bounds set value []
execute if data storage gosh_enemy:state scenes.test_a.zones.upper unless data storage gosh_enemy:state scenes.test_a.zones.upper.points run data modify storage gosh_enemy:state scenes.test_a.zones.upper.points set value []
execute if data storage gosh_enemy:state scenes.test_a.zones.upper unless data storage gosh_enemy:state scenes.test_a.zones.upper.entrances run data modify storage gosh_enemy:state scenes.test_a.zones.upper.entrances set value []
execute if data storage gosh_enemy:state scenes.test_a.zones.upper unless data storage gosh_enemy:state scenes.test_a.zones.upper.bounds run data modify storage gosh_enemy:state scenes.test_a.zones.upper.bounds set value []
execute if data storage gosh_enemy:state scenes.test_a.zones.lower unless data storage gosh_enemy:state scenes.test_a.zones.lower.points run data modify storage gosh_enemy:state scenes.test_a.zones.lower.points set value []
execute if data storage gosh_enemy:state scenes.test_a.zones.lower unless data storage gosh_enemy:state scenes.test_a.zones.lower.entrances run data modify storage gosh_enemy:state scenes.test_a.zones.lower.entrances set value []
execute if data storage gosh_enemy:state scenes.test_a.zones.lower unless data storage gosh_enemy:state scenes.test_a.zones.lower.bounds run data modify storage gosh_enemy:state scenes.test_a.zones.lower.bounds set value []
execute unless data storage gosh_enemy:state scenes.test_b.code run data modify storage gosh_enemy:state scenes.test_b.code set value 2
execute unless data storage gosh_enemy:state scenes.test_b.active_round run data modify storage gosh_enemy:state scenes.test_b.active_round set value 1
execute unless data storage gosh_enemy:state scenes.test_b.clear_epoch run data modify storage gosh_enemy:state scenes.test_b.clear_epoch set value 0
execute unless data storage gosh_enemy:state scenes.test_b.cleared run data modify storage gosh_enemy:state scenes.test_b.cleared set value 0b
execute unless data storage gosh_enemy:state scenes.test_b.stopped run data modify storage gosh_enemy:state scenes.test_b.stopped set value 0b
execute unless data storage gosh_enemy:state scenes.test_b.reinforce_scope run data modify storage gosh_enemy:state scenes.test_b.reinforce_scope set value "scene"
execute unless data storage gosh_enemy:state scenes.test_b.reinforced_round run data modify storage gosh_enemy:state scenes.test_b.reinforced_round set value 0
execute unless data storage gosh_enemy:state scenes.test_b.power_cut_round run data modify storage gosh_enemy:state scenes.test_b.power_cut_round set value 0
execute unless data storage gosh_enemy:state scenes.test_b.members run data modify storage gosh_enemy:state scenes.test_b.members set value []
execute unless data storage gosh_enemy:state scenes.test_b.wave run data modify storage gosh_enemy:state scenes.test_b.wave set value [{test_role:"smg",post:"roam"},{test_role:"smg",post:"roam"},{test_role:"heavy",post:"roam"}]
execute unless data storage gosh_enemy:state scenes.test_b.zones run data modify storage gosh_enemy:state scenes.test_b.zones set value {main:{bounds:[{min:[250,-4,-30],max:[311,12,31]}],trigger_center:[280d,0d,0d],trigger_radius:28,leash_radius:24,entrances:[{id:"west",pos:[260.5d,0d,0.5d]},{id:"east",pos:[300.5d,0d,0.5d]}],points:[{id:"p1",pos:[286.5d,0d,-4.5d],rot:[90f,0f],test_role:"sentry",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"p2",pos:[286.5d,0d,4.5d],rot:[90f,0f],test_role:"heavy",post:"hold",required:0b,special_drop:"",spawned_round:0}]}}
execute if data storage gosh_enemy:state scenes.test_b.zones.main unless data storage gosh_enemy:state scenes.test_b.zones.main.points run data modify storage gosh_enemy:state scenes.test_b.zones.main.points set value []
execute if data storage gosh_enemy:state scenes.test_b.zones.main unless data storage gosh_enemy:state scenes.test_b.zones.main.entrances run data modify storage gosh_enemy:state scenes.test_b.zones.main.entrances set value []
execute if data storage gosh_enemy:state scenes.test_b.zones.main unless data storage gosh_enemy:state scenes.test_b.zones.main.bounds run data modify storage gosh_enemy:state scenes.test_b.zones.main.bounds set value []
execute if data storage gosh_enemy:state scenes.test_b.zones.upper unless data storage gosh_enemy:state scenes.test_b.zones.upper.points run data modify storage gosh_enemy:state scenes.test_b.zones.upper.points set value []
execute if data storage gosh_enemy:state scenes.test_b.zones.upper unless data storage gosh_enemy:state scenes.test_b.zones.upper.entrances run data modify storage gosh_enemy:state scenes.test_b.zones.upper.entrances set value []
execute if data storage gosh_enemy:state scenes.test_b.zones.upper unless data storage gosh_enemy:state scenes.test_b.zones.upper.bounds run data modify storage gosh_enemy:state scenes.test_b.zones.upper.bounds set value []
execute if data storage gosh_enemy:state scenes.test_b.zones.lower unless data storage gosh_enemy:state scenes.test_b.zones.lower.points run data modify storage gosh_enemy:state scenes.test_b.zones.lower.points set value []
execute if data storage gosh_enemy:state scenes.test_b.zones.lower unless data storage gosh_enemy:state scenes.test_b.zones.lower.entrances run data modify storage gosh_enemy:state scenes.test_b.zones.lower.entrances set value []
execute if data storage gosh_enemy:state scenes.test_b.zones.lower unless data storage gosh_enemy:state scenes.test_b.zones.lower.bounds run data modify storage gosh_enemy:state scenes.test_b.zones.lower.bounds set value []
execute if data storage gosh_enemy:state scenes.test_a.zones.main unless data storage gosh_enemy:state scenes.test_a.zones.main.trigger_radius run data modify storage gosh_enemy:state scenes.test_a.zones.main.trigger_radius set value 28
execute if data storage gosh_enemy:state scenes.test_a.zones.main unless data storage gosh_enemy:state scenes.test_a.zones.main.leash_radius run data modify storage gosh_enemy:state scenes.test_a.zones.main.leash_radius set value 24
execute if data storage gosh_enemy:state scenes.test_a.zones.upper unless data storage gosh_enemy:state scenes.test_a.zones.upper.trigger_radius run data modify storage gosh_enemy:state scenes.test_a.zones.upper.trigger_radius set value 28
execute if data storage gosh_enemy:state scenes.test_a.zones.upper unless data storage gosh_enemy:state scenes.test_a.zones.upper.leash_radius run data modify storage gosh_enemy:state scenes.test_a.zones.upper.leash_radius set value 24
execute if data storage gosh_enemy:state scenes.test_a.zones.lower unless data storage gosh_enemy:state scenes.test_a.zones.lower.trigger_radius run data modify storage gosh_enemy:state scenes.test_a.zones.lower.trigger_radius set value 28
execute if data storage gosh_enemy:state scenes.test_a.zones.lower unless data storage gosh_enemy:state scenes.test_a.zones.lower.leash_radius run data modify storage gosh_enemy:state scenes.test_a.zones.lower.leash_radius set value 24
execute if data storage gosh_enemy:state scenes.test_b.zones.main unless data storage gosh_enemy:state scenes.test_b.zones.main.trigger_radius run data modify storage gosh_enemy:state scenes.test_b.zones.main.trigger_radius set value 28
execute if data storage gosh_enemy:state scenes.test_b.zones.main unless data storage gosh_enemy:state scenes.test_b.zones.main.leash_radius run data modify storage gosh_enemy:state scenes.test_b.zones.main.leash_radius set value 24
execute if data storage gosh_enemy:state scenes.test_b.zones.upper unless data storage gosh_enemy:state scenes.test_b.zones.upper.trigger_radius run data modify storage gosh_enemy:state scenes.test_b.zones.upper.trigger_radius set value 28
execute if data storage gosh_enemy:state scenes.test_b.zones.upper unless data storage gosh_enemy:state scenes.test_b.zones.upper.leash_radius run data modify storage gosh_enemy:state scenes.test_b.zones.upper.leash_radius set value 24
execute if data storage gosh_enemy:state scenes.test_b.zones.lower unless data storage gosh_enemy:state scenes.test_b.zones.lower.trigger_radius run data modify storage gosh_enemy:state scenes.test_b.zones.lower.trigger_radius set value 28
execute if data storage gosh_enemy:state scenes.test_b.zones.lower unless data storage gosh_enemy:state scenes.test_b.zones.lower.leash_radius run data modify storage gosh_enemy:state scenes.test_b.zones.lower.leash_radius set value 24
# 代号 3 是唯一由外部调度的现场。旧存档只迁移进度，不再启动旧触发器。
execute unless data storage gosh_enemy:state field if data storage gosh_enemy:state scenes.s1.active_round run function gosh_enemy:internal/field/migrate
execute unless data storage gosh_enemy:state field run data modify storage gosh_enemy:state field set value {code:3,active_round:0,clear_epoch:0,stopped:1b,context:{zone_epoch:5},members:[],consumed:[],must:0,reinforced_round:-1}
# 旧存档的永久警戒只转换一次。以后重载沿用当前阶段和剩余刻数。
execute if data storage gosh_enemy:state field{stopped:0b,alerted:1b} unless data storage gosh_enemy:state field.alert run function gosh_enemy:internal/alert/combat
data remove storage gosh_enemy:state field.alerted
function gosh_enemy:internal/config/load
execute unless data storage gosh_enemy:config active run return 0
# 初始缓存普通难度，之后每 5 tick 按 loadout 当前档位刷新；只影响新生成的正式敌人。
data modify storage gosh_enemy:runtime difficulty set value {tier:2,difficulty:"normal",hp_pct:100,speed_pct:100}
function gosh_enemy:internal/difficulty/pcts
function gosh_enemy:internal/identity/catalog
data modify storage gosh_enemy:runtime info.state set value "active"
# 一次发布只更新已装载角色的枪械参数。未装载成员首次回到现场时补发。
scoreboard players add #combat gosh.en.rev 1
execute as @e[type=tacznpcs:npc,tag=gosh.en.owned] run function gosh_enemy:internal/combat/refresh
