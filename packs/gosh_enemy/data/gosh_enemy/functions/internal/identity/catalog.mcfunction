# 身份、枪型、配件和掉落保留在此。数值由 internal/config/load 在校验通过后合入。
data modify storage gosh_enemy:runtime actors.RS-01 set value {template:"rs_01_smoke",name:"RS-01 烟哨",custom:'{"text":"RS-01 烟哨"}',gun:{GunId:"tacz:m9a4",GunFireMode:"SEMI"},loot:"gosh_enemy:ammo/9mm"}
data modify storage gosh_enemy:runtime actors.RS-02 set value {template:"rs_02_rye",name:"RS-02 酒鬼",custom:'{"text":"RS-02 酒鬼"}',gun:{GunId:"tacz:m870",GunFireMode:"SEMI"},loot:"gosh_enemy:ammo/12g"}
data modify storage gosh_enemy:runtime actors.RS-03 set value {template:"rs_03_coyote",name:"RS-03 巡逻仔",custom:'{"text":"RS-03 巡逻仔"}',gun:{GunId:"tacz:hk_mp5a5",GunFireMode:"AUTO"},loot:"gosh_enemy:ammo/9mm"}
data modify storage gosh_enemy:runtime actors.RS-04 set value {template:"rs_04_double",name:"RS-04 双管",custom:'{"text":"RS-04 双管"}',gun:{GunId:"tacz:m870",GunFireMode:"SEMI"},loot:"gosh_enemy:ammo/12g"}
data modify storage gosh_enemy:runtime actors.RS-05 set value {template:"rs_05_static",name:"RS-05 无线电手",custom:'{"text":"RS-05 无线电手"}',gun:{GunId:"tacz:m9a4",GunFireMode:"SEMI"},loot:"gosh_enemy:ammo/9mm"}
data modify storage gosh_enemy:runtime actors.RS-06 set value {template:"rs_06_spider",name:"RS-06 广告牌哨兵",custom:'{"text":"RS-06 广告牌哨兵"}',gun:{GunId:"tacz:m700",GunFireMode:"SEMI",AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_mk5hd"}}},loot:"gosh_enemy:ammo/30_06"}
data modify storage gosh_enemy:runtime actors.RS-07 set value {template:"rs_07_white",name:"RS-07 白领",custom:'{"text":"RS-07 白领"}',gun:{GunId:"tacz:m9a4",GunFireMode:"SEMI"},loot:"gosh_enemy:ammo/9mm"}
data modify storage gosh_enemy:runtime actors.RS-08 set value {template:"rs_08_cuff",name:"RS-08 西装保镖",custom:'{"text":"RS-08 西装保镖"}',gun:{GunId:"tacz:hk_mp5a5",GunFireMode:"AUTO"},loot:"gosh_enemy:ammo/9mm"}
data modify storage gosh_enemy:runtime actors.RS-09 set value {template:"rs_09_bleach",name:"RS-09 清洁工",custom:'{"text":"RS-09 清洁工"}',gun:{GunId:"tacz:m9a4",GunFireMode:"SEMI"},loot:"gosh_enemy:ammo/9mm"}
data modify storage gosh_enemy:runtime actors.RS-10 set value {template:"rs_10_gate",name:"RS-10 门岗",custom:'{"text":"RS-10 门岗"}',gun:{GunId:"tacz:m870",GunFireMode:"SEMI"},loot:"gosh_enemy:ammo/12g"}
data modify storage gosh_enemy:runtime actors.RS-11 set value {template:"rs_11_fence",name:"RS-11 巡线工",custom:'{"text":"RS-11 巡线工"}',gun:{GunId:"tacz:hk_mp5a5",GunFireMode:"AUTO"},loot:"gosh_enemy:ammo/9mm"}
data modify storage gosh_enemy:runtime actors.RS-12 set value {template:"rs_12_sparky",name:"RS-12 电工",custom:'{"text":"RS-12 电工"}',gun:{GunId:"tacz:m9a4",GunFireMode:"SEMI"},loot:"gosh_enemy:ammo/9mm"}
data modify storage gosh_enemy:runtime actors.RS-13 set value {template:"rs_13_lens",name:"RS-13 监控员",custom:'{"text":"RS-13 监控员"}',gun:{GunId:"tacz:m9a4",GunFireMode:"SEMI"},loot:"gosh_enemy:ammo/9mm"}
data modify storage gosh_enemy:runtime actors.RS-14 set value {template:"rs_14_ironclad",name:"RS-14 铁壳",custom:'{"text":"RS-14 铁壳"}',gun:{GunId:"tacz:ak47",GunFireMode:"AUTO"},loot:"gosh_enemy:ammo/762x39"}
data modify storage gosh_enemy:runtime actors.RS-15 set value {template:"rs_15_butcher",name:"RS-15 屠夫",custom:'{"text":"RS-15 屠夫"}',gun:{GunId:"tacz:ak47",GunFireMode:"AUTO"},loot:"gosh_enemy:ammo/762x39"}
data modify storage gosh_enemy:runtime tests.sentry set value {template:"gosh_raider_sentry",name:"哨兵",custom:'{"text":"哨兵"}',gun:{GunId:"tacz:glock_17",GunFireMode:"SEMI"},loot:"gosh_enemy:ammo/9mm"}
# 白盒冲锋兵沿用已验证的哨兵 NPC 模板，只替换枪械、移速和名称。
# 这样基础包不要求客户端额外安装 gosh_raider_smg 模板，仍可测试冲锋兵战斗参数。
data modify storage gosh_enemy:runtime tests.smg set value {template:"gosh_raider_sentry",name:"冲锋兵",custom:'{"text":"冲锋兵"}',gun:{GunId:"tacz:hk_mp5a5",GunFireMode:"AUTO"},loot:"gosh_enemy:ammo/9mm"}
# 白盒重装兵沿用已验证的哨兵 NPC 模板，只替换枪械、移速、生命值和名称。
data modify storage gosh_enemy:runtime tests.heavy set value {template:"gosh_raider_sentry",name:"重装兵",custom:'{"text":"重装兵"}',gun:{GunId:"tacz:m870",GunFireMode:"SEMI"},loot:"gosh_enemy:ammo/12g"}
# 白盒副官沿用已验证的哨兵 NPC 模板，只替换枪械、移速、生命值和名称。
data modify storage gosh_enemy:runtime tests.lt set value {template:"gosh_raider_sentry",name:"副官",custom:'{"text":"副官"}',gun:{GunId:"tacz:ak47",GunFireMode:"AUTO"},loot:"gosh_enemy:ammo/762x39"}
# 白盒首领沿用已验证的哨兵 NPC 模板，只替换枪械、生命值和名称。
data modify storage gosh_enemy:runtime tests.boss set value {template:"gosh_raider_sentry",name:"首领",custom:'{"text":"首领"}',gun:{GunId:"tacz:rhino357",GunFireMode:"SEMI"},loot:"minecraft:empty"}
data modify storage gosh_enemy:runtime actors merge from storage gosh_enemy:config active.actors
data modify storage gosh_enemy:runtime tests merge from storage gosh_enemy:config active.tests
