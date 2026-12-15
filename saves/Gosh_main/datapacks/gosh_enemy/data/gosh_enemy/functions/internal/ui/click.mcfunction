data modify storage gosh_enemy:work cmp set from storage gosh_enemy:runtime owner
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from entity @s UUID
execute if score #diff gosh.en.tmp matches 1 run return 0
scoreboard players operation #click gosh.en.tmp = @s gosh_en
data remove storage gosh_protocol:call result
data modify storage gosh_protocol:call packet set from storage gosh_enemy:runtime ui
execute if data storage gosh_enemy:runtime ui{scene:"test_a"} run execute store result score #uiRound gosh.en.tmp run data get storage gosh_enemy:state scenes.test_a.active_round
execute if data storage gosh_enemy:runtime ui{scene:"test_a"} run data modify storage gosh_protocol:call packet.clear_epoch set from storage gosh_enemy:state scenes.test_a.clear_epoch
execute if data storage gosh_enemy:runtime ui{scene:"test_b"} run execute store result score #uiRound gosh.en.tmp run data get storage gosh_enemy:state scenes.test_b.active_round
execute if data storage gosh_enemy:runtime ui{scene:"test_b"} run data modify storage gosh_protocol:call packet.clear_epoch set from storage gosh_enemy:state scenes.test_b.clear_epoch
execute store result storage gosh_protocol:call packet.round int 1 run scoreboard players get #uiRound gosh.en.tmp
execute unless score #click gosh.en.tmp matches 76 run data remove storage gosh_enemy:runtime reset_request
execute if score #click gosh.en.tmp matches 75 run data modify storage gosh_enemy:runtime reset_request set from storage gosh_protocol:call packet
execute if score #click gosh.en.tmp matches 76 run function gosh_enemy:internal/ui/reset_round
execute if score #click gosh.en.tmp matches 76 run data remove storage gosh_enemy:runtime reset_request
execute if score #click gosh.en.tmp matches 1 run data modify storage gosh_enemy:runtime ui merge value {scene:"test_a",zone:"main"}
execute if score #click gosh.en.tmp matches 2 run data modify storage gosh_enemy:runtime ui merge value {scene:"test_b",zone:"main"}
execute if score #click gosh.en.tmp matches 3 run data modify storage gosh_enemy:runtime ui merge value {zone:"main"}
execute if score #click gosh.en.tmp matches 4 run data modify storage gosh_enemy:runtime ui merge value {zone:"upper"}
execute if score #click gosh.en.tmp matches 5 run data modify storage gosh_enemy:runtime ui merge value {zone:"lower"}
execute if score #click gosh.en.tmp matches 6 run function gosh_enemy:api/query_current
execute if score #click gosh.en.tmp matches 7 run function gosh_enemy:api/query_scene
execute if score #click gosh.en.tmp matches 8 run function gosh_enemy:api/validate_scene
execute if score #click gosh.en.tmp matches 9 run data modify storage gosh_enemy:runtime ui merge value {id:"p1"}
execute if score #click gosh.en.tmp matches 10 run data modify storage gosh_enemy:runtime ui merge value {id:"p2"}
execute if score #click gosh.en.tmp matches 11 run data modify storage gosh_enemy:runtime ui merge value {id:"p3"}
execute if score #click gosh.en.tmp matches 12 run data modify storage gosh_enemy:runtime ui merge value {id:"p4"}
execute if score #click gosh.en.tmp matches 13 run data modify storage gosh_enemy:runtime ui merge value {id:"p5"}
execute if score #click gosh.en.tmp matches 14 run data modify storage gosh_enemy:runtime ui merge value {id:"p6"}
execute if score #click gosh.en.tmp matches 15 run data modify storage gosh_enemy:runtime ui merge value {id:"p7"}
execute if score #click gosh.en.tmp matches 16 run data modify storage gosh_enemy:runtime ui merge value {id:"p8"}
execute if score #click gosh.en.tmp matches 17 run data modify storage gosh_enemy:runtime ui merge value {id:"p9"}
execute if score #click gosh.en.tmp matches 18 run data modify storage gosh_enemy:runtime ui merge value {id:"p10"}
execute if score #click gosh.en.tmp matches 19 run data modify storage gosh_enemy:runtime ui merge value {id:"p11"}
execute if score #click gosh.en.tmp matches 20 run data modify storage gosh_enemy:runtime ui merge value {id:"p12"}
execute if score #click gosh.en.tmp matches 21 run data remove storage gosh_enemy:runtime ui.actor_id
execute if score #click gosh.en.tmp matches 21 run data modify storage gosh_enemy:runtime ui merge value {test_role:"sentry"}
execute if score #click gosh.en.tmp matches 22 run data remove storage gosh_enemy:runtime ui.actor_id
execute if score #click gosh.en.tmp matches 22 run data modify storage gosh_enemy:runtime ui merge value {test_role:"smg"}
execute if score #click gosh.en.tmp matches 23 run data remove storage gosh_enemy:runtime ui.actor_id
execute if score #click gosh.en.tmp matches 23 run data modify storage gosh_enemy:runtime ui merge value {test_role:"heavy"}
execute if score #click gosh.en.tmp matches 24 run data remove storage gosh_enemy:runtime ui.actor_id
execute if score #click gosh.en.tmp matches 24 run data modify storage gosh_enemy:runtime ui merge value {test_role:"lt"}
execute if score #click gosh.en.tmp matches 25 run data remove storage gosh_enemy:runtime ui.actor_id
execute if score #click gosh.en.tmp matches 25 run data modify storage gosh_enemy:runtime ui merge value {test_role:"boss"}
execute if score #click gosh.en.tmp matches 26 run data modify storage gosh_enemy:runtime ui merge value {required:1b}
execute if score #click gosh.en.tmp matches 27 run data modify storage gosh_enemy:runtime ui merge value {required:0b}
execute if score #click gosh.en.tmp matches 28 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 28 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-01"}
execute if score #click gosh.en.tmp matches 29 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 29 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-02"}
execute if score #click gosh.en.tmp matches 30 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 30 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-03"}
execute if score #click gosh.en.tmp matches 31 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 31 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-04"}
execute if score #click gosh.en.tmp matches 32 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 32 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-05"}
execute if score #click gosh.en.tmp matches 33 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 33 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-06"}
execute if score #click gosh.en.tmp matches 34 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 34 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-07"}
execute if score #click gosh.en.tmp matches 35 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 35 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-08"}
execute if score #click gosh.en.tmp matches 36 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 36 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-09"}
execute if score #click gosh.en.tmp matches 37 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 37 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-10"}
execute if score #click gosh.en.tmp matches 38 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 38 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-11"}
execute if score #click gosh.en.tmp matches 39 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 39 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-12"}
execute if score #click gosh.en.tmp matches 40 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 40 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-13"}
execute if score #click gosh.en.tmp matches 41 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 41 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-14"}
execute if score #click gosh.en.tmp matches 42 run data remove storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 42 run data modify storage gosh_enemy:runtime ui merge value {actor_id:"RS-15"}
execute if score #click gosh.en.tmp matches 43 run data modify storage gosh_enemy:runtime ui merge value {post:"guard"}
execute if score #click gosh.en.tmp matches 44 run data modify storage gosh_enemy:runtime ui merge value {post:"hold"}
execute if score #click gosh.en.tmp matches 45 run data modify storage gosh_enemy:runtime ui merge value {post:"roam"}
execute if score #click gosh.en.tmp matches 46 run function gosh_enemy:api/point/corner
execute if score #click gosh.en.tmp matches 47 run function gosh_enemy:api/point/bounds
execute if score #click gosh.en.tmp matches 48 run function gosh_enemy:api/point/center
execute if score #click gosh.en.tmp matches 49 run function gosh_enemy:api/point/record
execute if score #click gosh.en.tmp matches 50 run data modify storage gosh_protocol:call packet.id set value "west"
execute if score #click gosh.en.tmp matches 50 run function gosh_enemy:api/point/entrance
execute if score #click gosh.en.tmp matches 51 run data modify storage gosh_protocol:call packet.id set value "east"
execute if score #click gosh.en.tmp matches 51 run function gosh_enemy:api/point/entrance
execute if score #click gosh.en.tmp matches 52 run data modify storage gosh_protocol:call packet.kind set value "points"
execute if score #click gosh.en.tmp matches 52 run function gosh_enemy:api/point/clear
execute if score #click gosh.en.tmp matches 53 run data modify storage gosh_protocol:call packet.kind set value "entrances"
execute if score #click gosh.en.tmp matches 53 run function gosh_enemy:api/point/clear
execute if score #click gosh.en.tmp matches 54 run data modify storage gosh_enemy:runtime ui.wave[0] set value {}
execute if score #click gosh.en.tmp matches 54 run data modify storage gosh_enemy:runtime ui.wave[0].test_role set from storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 54 run data modify storage gosh_enemy:runtime ui.wave[0].actor_id set from storage gosh_enemy:runtime ui.actor_id
execute if score #click gosh.en.tmp matches 54 run data modify storage gosh_enemy:runtime ui.wave[0].post set from storage gosh_enemy:runtime ui.post
execute if score #click gosh.en.tmp matches 55 run data modify storage gosh_enemy:runtime ui.wave[1] set value {}
execute if score #click gosh.en.tmp matches 55 run data modify storage gosh_enemy:runtime ui.wave[1].test_role set from storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 55 run data modify storage gosh_enemy:runtime ui.wave[1].actor_id set from storage gosh_enemy:runtime ui.actor_id
execute if score #click gosh.en.tmp matches 55 run data modify storage gosh_enemy:runtime ui.wave[1].post set from storage gosh_enemy:runtime ui.post
execute if score #click gosh.en.tmp matches 56 run data modify storage gosh_enemy:runtime ui.wave[2] set value {}
execute if score #click gosh.en.tmp matches 56 run data modify storage gosh_enemy:runtime ui.wave[2].test_role set from storage gosh_enemy:runtime ui.test_role
execute if score #click gosh.en.tmp matches 56 run data modify storage gosh_enemy:runtime ui.wave[2].actor_id set from storage gosh_enemy:runtime ui.actor_id
execute if score #click gosh.en.tmp matches 56 run data modify storage gosh_enemy:runtime ui.wave[2].post set from storage gosh_enemy:runtime ui.post
execute if score #click gosh.en.tmp matches 57 run function gosh_enemy:api/point/wave
execute if score #click gosh.en.tmp matches 58 run function gosh_enemy:api/test/load_stress_preset
execute if score #click gosh.en.tmp matches 59 run function gosh_enemy:api/test/load_full_preset
execute if score #click gosh.en.tmp matches 60 run data modify storage gosh_protocol:call packet.point_id set from storage gosh_enemy:runtime ui.id
execute if score #click gosh.en.tmp matches 60 run function gosh_enemy:api/spawn_point
execute if score #click gosh.en.tmp matches 61 run function gosh_enemy:api/spawn_zone
execute if score #click gosh.en.tmp matches 62 run data modify storage gosh_protocol:call packet.alert_only set value 1b
execute if score #click gosh.en.tmp matches 62 run function gosh_enemy:api/request_reinforce
execute if score #click gosh.en.tmp matches 63 run function gosh_enemy:api/request_reinforce
execute if score #click gosh.en.tmp matches 64 run data modify storage gosh_protocol:call packet.power_cut set value 1b
execute if score #click gosh.en.tmp matches 64 run function gosh_enemy:api/request_reinforce
execute if score #click gosh.en.tmp matches 65 run function gosh_enemy:api/clear_scene
execute if score #click gosh.en.tmp matches 66 run function gosh_enemy:api/stop_scene
execute if score #click gosh.en.tmp matches 67 run scoreboard players add #uiRound gosh.en.tmp 1
execute if score #click gosh.en.tmp matches 67 run execute store result storage gosh_protocol:call packet.round int 1 run scoreboard players get #uiRound gosh.en.tmp
execute if score #click gosh.en.tmp matches 67 run data remove storage gosh_protocol:call packet.zone
execute if score #click gosh.en.tmp matches 67 run function gosh_enemy:api/begin_round
execute if score #click gosh.en.tmp matches 68 run scoreboard players set #add gosh.en.tmp 1
execute if score #click gosh.en.tmp matches 68 run function gosh_enemy:internal/ui/hp
execute if score #click gosh.en.tmp matches 69 run scoreboard players set #add gosh.en.tmp -1
execute if score #click gosh.en.tmp matches 69 run function gosh_enemy:internal/ui/hp
execute if score #click gosh.en.tmp matches 70 run data modify storage gosh_protocol:call packet.cap_normal set value 12
execute if score #click gosh.en.tmp matches 70 run data modify storage gosh_protocol:call packet.cap_alarm set value 12
execute if score #click gosh.en.tmp matches 70 run function gosh_enemy:api/tune/caps
execute if score #click gosh.en.tmp matches 71 run data modify storage gosh_protocol:call packet.cap_normal set value 12
execute if score #click gosh.en.tmp matches 71 run data modify storage gosh_protocol:call packet.cap_alarm set value 13
execute if score #click gosh.en.tmp matches 71 run function gosh_enemy:api/tune/caps
execute if score #click gosh.en.tmp matches 72 run data modify storage gosh_protocol:call packet.cap_normal set value 12
execute if score #click gosh.en.tmp matches 72 run data modify storage gosh_protocol:call packet.cap_alarm set value 15
execute if score #click gosh.en.tmp matches 72 run function gosh_enemy:api/tune/caps
execute if score #click gosh.en.tmp matches 9..20 run data modify storage gosh_protocol:call packet.id set from storage gosh_enemy:runtime ui.id
execute if score #click gosh.en.tmp matches 9..20 run function gosh_enemy:internal/ui/point_status
execute if score #click gosh.en.tmp matches 73..74 run function gosh_enemy:internal/ui/point_status
data remove storage gosh_protocol:call packet
function gosh_enemy:internal/ui/show
execute if data storage gosh_protocol:call result run function gosh_enemy:internal/ui/feedback
execute if score #click gosh.en.tmp matches 75 run tellraw @s [{"text":"场景 ","color":"yellow"},{"nbt":"display.scene","storage":"gosh_enemy:runtime"},{"text":" 将清除本场所有敌人，保留点位并回到第 1 轮。"},{"text":"[确认重置]","color":"red","clickEvent":{"action":"run_command","value":"/trigger gosh_en set 76"}},{"text":"  点其他按钮取消。","color":"gray"}]
