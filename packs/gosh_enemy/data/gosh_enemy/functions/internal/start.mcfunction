scoreboard objectives add gosh.en.tmp dummy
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
execute unless data storage gosh_enemy:state tuning.cap_normal run data modify storage gosh_enemy:state tuning.cap_normal set value 12
execute unless data storage gosh_enemy:state tuning.cap_alarm run data modify storage gosh_enemy:state tuning.cap_alarm set value 15
execute unless data storage gosh_enemy:state tuning.follow_normal run data modify storage gosh_enemy:state tuning.follow_normal set value 28d
execute unless data storage gosh_enemy:state tuning.follow_reinforce run data modify storage gosh_enemy:state tuning.follow_reinforce set value 64d
execute unless data storage gosh_enemy:state tuning.actor_overrides run data modify storage gosh_enemy:state tuning.actor_overrides set value {}
execute unless data storage gosh_enemy:state tuning.test_roles.sentry.hp run data modify storage gosh_enemy:state tuning.test_roles.sentry.hp set value 9d
execute unless data storage gosh_enemy:state tuning.test_roles.sentry.speed run data modify storage gosh_enemy:state tuning.test_roles.sentry.speed set value 0.25d
execute unless data storage gosh_enemy:state tuning.test_roles.smg.hp run data modify storage gosh_enemy:state tuning.test_roles.smg.hp set value 9d
execute unless data storage gosh_enemy:state tuning.test_roles.smg.speed run data modify storage gosh_enemy:state tuning.test_roles.smg.speed set value 0.27d
execute unless data storage gosh_enemy:state tuning.test_roles.heavy.hp run data modify storage gosh_enemy:state tuning.test_roles.heavy.hp set value 20d
execute unless data storage gosh_enemy:state tuning.test_roles.heavy.speed run data modify storage gosh_enemy:state tuning.test_roles.heavy.speed set value 0.21d
execute unless data storage gosh_enemy:state tuning.test_roles.lt.hp run data modify storage gosh_enemy:state tuning.test_roles.lt.hp set value 14d
execute unless data storage gosh_enemy:state tuning.test_roles.lt.speed run data modify storage gosh_enemy:state tuning.test_roles.lt.speed set value 0.26d
execute unless data storage gosh_enemy:state tuning.test_roles.boss.hp run data modify storage gosh_enemy:state tuning.test_roles.boss.hp set value 40d
execute unless data storage gosh_enemy:state tuning.test_roles.boss.speed run data modify storage gosh_enemy:state tuning.test_roles.boss.speed set value 0.25d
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
execute unless data storage gosh_enemy:state scenes.s1.code run data modify storage gosh_enemy:state scenes.s1.code set value 3
execute unless data storage gosh_enemy:state scenes.s1.active_round run data modify storage gosh_enemy:state scenes.s1.active_round set value 1
execute unless data storage gosh_enemy:state scenes.s1.clear_epoch run data modify storage gosh_enemy:state scenes.s1.clear_epoch set value 0
execute unless data storage gosh_enemy:state scenes.s1.cleared run data modify storage gosh_enemy:state scenes.s1.cleared set value 0b
execute unless data storage gosh_enemy:state scenes.s1.stopped run data modify storage gosh_enemy:state scenes.s1.stopped set value 0b
execute unless data storage gosh_enemy:state scenes.s1.reinforce_scope run data modify storage gosh_enemy:state scenes.s1.reinforce_scope set value "scene"
execute unless data storage gosh_enemy:state scenes.s1.reinforced_round run data modify storage gosh_enemy:state scenes.s1.reinforced_round set value 0
execute unless data storage gosh_enemy:state scenes.s1.power_cut_round run data modify storage gosh_enemy:state scenes.s1.power_cut_round set value 0
execute unless data storage gosh_enemy:state scenes.s1.members run data modify storage gosh_enemy:state scenes.s1.members set value []
execute unless data storage gosh_enemy:state scenes.s1.wave run data modify storage gosh_enemy:state scenes.s1.wave set value [{test_role:"smg",post:"roam"},{test_role:"smg",post:"roam"},{test_role:"lt",post:"guard"}]
execute unless data storage gosh_enemy:state scenes.s1.zones."1a" run data modify storage gosh_enemy:state scenes.s1.zones."1a" set value {bounds:[{min:[-72,-4,-530],max:[73,28,-355]}],trigger_center:[0.5d,0.0d,-424.5d],trigger_radius:86,leash_radius:106,entrances:[{id:"west",pos:[-65.5d,0.0d,-392.5d]},{id:"east",pos:[66.5d,0.0d,-392.5d]}]}
execute unless data storage gosh_enemy:state scenes.s1.zones."1b" run data modify storage gosh_enemy:state scenes.s1.zones."1b" set value {bounds:[{min:[-46,-15,-514],max:[20,-4,-417]}],trigger_center:[0.0d,-11.0d,-475.0d],trigger_radius:36,leash_radius:44,entrances:[{id:"cellar_stair",pos:[-12.5d,-8.0d,-502.5d]},{id:"sort_north",pos:[5.5d,-11.0d,-481.5d]}]}
execute if data storage gosh_enemy:state scenes.s1.zones."1a" unless data storage gosh_enemy:state scenes.s1.zones."1a".points run data modify storage gosh_enemy:state scenes.s1.zones."1a".points set value [{id:"s1a_smoke_w",pos:[-27.5d,0.0d,-404.5d],rot:[0.0f,0.0f],test_role:"sentry",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"s1a_smoke_e",pos:[26.5d,0.0d,-405.5d],rot:[0.0f,0.0f],test_role:"sentry",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"s1a_coyote",pos:[0.5d,0.0d,-417.5d],rot:[0.0f,0.0f],test_role:"smg",post:"roam",required:0b,special_drop:"",spawned_round:0},{id:"s1a_rye",pos:[-22.5d,0.0d,-435.5d],rot:[0.0f,0.0f],test_role:"lt",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"s1a_double",pos:[18.5d,1.0d,-433.5d],rot:[0.0f,0.0f],test_role:"lt",post:"hold",required:0b,special_drop:"",spawned_round:0},{id:"s1a_static",pos:[-1.5d,7.0d,-447.5d],rot:[0.0f,0.0f],test_role:"sentry",post:"hold",required:0b,special_drop:"",spawned_round:0},{id:"s1a_yard2_w",pos:[-35.5d,0.0d,-471.5d],rot:[0.0f,0.0f],test_role:"smg",post:"roam",required:0b,special_drop:"",spawned_round:0},{id:"s1a_yard2_high",pos:[32.5d,6.0d,-471.5d],rot:[0.0f,0.0f],test_role:"sentry",post:"hold",required:0b,special_drop:"",spawned_round:0},{id:"s1a_yard2_gate",pos:[0.5d,0.0d,-498.5d],rot:[0.0f,0.0f],test_role:"lt",post:"guard",required:0b,special_drop:"",spawned_round:0}]
execute if data storage gosh_enemy:state scenes.s1.zones."1b" unless data storage gosh_enemy:state scenes.s1.zones."1b".points run data modify storage gosh_enemy:state scenes.s1.zones."1b".points set value [{id:"s1b_cellar",pos:[7.5d,-8.0d,-502.5d],rot:[90.0f,0.0f],test_role:"sentry",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"s1b_sort_floor",pos:[10.5d,-11.0d,-467.5d],rot:[180.0f,0.0f],test_role:"lt",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"s1b_sort_catwalk",pos:[-12.5d,-8.0d,-474.5d],rot:[-90.0f,0.0f],test_role:"smg",post:"hold",required:0b,special_drop:"",spawned_round:0},{id:"trade_white",pos:[12.5d,-12.0d,-443.5d],rot:[90.0f,0.0f],test_role:"boss",post:"hold",required:1b,special_drop:"",spawned_round:0},{id:"trade_cuff",pos:[-11.5d,-12.0d,-443.5d],rot:[-90.0f,0.0f],test_role:"smg",post:"guard",required:1b,special_drop:"",spawned_round:0}]
execute if data storage gosh_enemy:state scenes.s1.zones."1a" unless data storage gosh_enemy:state scenes.s1.zones."1a".entrances run data modify storage gosh_enemy:state scenes.s1.zones."1a".entrances set value []
execute if data storage gosh_enemy:state scenes.s1.zones."1a" unless data storage gosh_enemy:state scenes.s1.zones."1a".bounds run data modify storage gosh_enemy:state scenes.s1.zones."1a".bounds set value []
execute if data storage gosh_enemy:state scenes.s1.zones."1b" unless data storage gosh_enemy:state scenes.s1.zones."1b".entrances run data modify storage gosh_enemy:state scenes.s1.zones."1b".entrances set value []
execute if data storage gosh_enemy:state scenes.s1.zones."1b" unless data storage gosh_enemy:state scenes.s1.zones."1b".bounds run data modify storage gosh_enemy:state scenes.s1.zones."1b".bounds set value []
execute if data storage gosh_enemy:state scenes.s1.zones."1a" unless data storage gosh_enemy:state scenes.s1.zones."1a".trigger_radius run data modify storage gosh_enemy:state scenes.s1.zones."1a".trigger_radius set value 86
execute if data storage gosh_enemy:state scenes.s1.zones."1a" unless data storage gosh_enemy:state scenes.s1.zones."1a".leash_radius run data modify storage gosh_enemy:state scenes.s1.zones."1a".leash_radius set value 106
execute if data storage gosh_enemy:state scenes.s1.zones."1b" unless data storage gosh_enemy:state scenes.s1.zones."1b".trigger_radius run data modify storage gosh_enemy:state scenes.s1.zones."1b".trigger_radius set value 36
execute if data storage gosh_enemy:state scenes.s1.zones."1b" unless data storage gosh_enemy:state scenes.s1.zones."1b".leash_radius run data modify storage gosh_enemy:state scenes.s1.zones."1b".leash_radius set value 44
function gosh_enemy:internal/identity/catalog
data modify storage gosh_enemy:runtime info.state set value "active"
