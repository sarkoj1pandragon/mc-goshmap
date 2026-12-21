# GOSH 敌人数值 · 编辑行尾数字并保存，在游戏中执行 /reload，使用 /function gosh_enemy:api/stats 查看。
# 不要删行或改路径。小数保留 d，开关保留 b，整数不加后缀。整份配置校验通过后一起生效。
# hp 为生命值（1～1024，最多三位小数），speed 为解锁后的移速（0.00001～1.024，最多五位小数）。
# ammo 为弹匣初始计数（整数 0～1024，按枪械实际容量设置），chamber 为膛内有弹（1b 是，0b 否）。
# follow 为该角色普通点与增援共用的追踪距离（整数 1～2048 格），0 表示继承对应来源的距离。
# RS-05 与 RS-06 的特殊点位优先级为 follow > route_follow > 全局普通点距离。
# 已生成敌人只更新视野，不重置血量、移速、追踪或弹药。

# ── 全局 ──
# 普通人数上限 / 含增援总上限（整数 0～1024，普通不能高于总数，也不能低于已占用和预留名额）
data modify storage gosh_enemy:config draft.global.cap_normal set value 12
data modify storage gosh_enemy:config draft.global.cap_alarm set value 15
# 普通点 / 增援追踪距离（1～2048 格，最多两位小数）
data modify storage gosh_enemy:config draft.global.follow_normal set value 28d
data modify storage gosh_enemy:config draft.global.follow_reinforce set value 64d
# 固定哨兵 / 普通巡逻点主动发现距离（整数 1～128 格），不改变武器射程
data modify storage gosh_enemy:config draft.global.sight set value 8
data modify storage gosh_enemy:config draft.global.patrol_sight set value 8
# 生命 / 移速倍率（0.01～10，最多两位小数，乘后仍须在对应属性范围内）
data modify storage gosh_enemy:config draft.global.hp_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.global.speed_multiplier set value 1.0d

# ── RS-01 烟哨 · m9a4 ──
data modify storage gosh_enemy:config draft.actors.RS-01.hp set value 9d
data modify storage gosh_enemy:config draft.actors.RS-01.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-01.ammo set value 15
data modify storage gosh_enemy:config draft.actors.RS-01.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-01.follow set value 0
# 固定哨视野（1～128 格，0 继承全局 sight，带巡逻路线时改用 patrol_sight）
data modify storage gosh_enemy:config draft.actors.RS-01.sight set value 0

# ── RS-02 酒鬼 · m870 ──
data modify storage gosh_enemy:config draft.actors.RS-02.hp set value 9d
data modify storage gosh_enemy:config draft.actors.RS-02.speed set value 0.21d
data modify storage gosh_enemy:config draft.actors.RS-02.ammo set value 6
data modify storage gosh_enemy:config draft.actors.RS-02.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-02.follow set value 0

# ── RS-03 巡逻仔 · hk_mp5a5 ──
data modify storage gosh_enemy:config draft.actors.RS-03.hp set value 9d
data modify storage gosh_enemy:config draft.actors.RS-03.speed set value 0.27d
data modify storage gosh_enemy:config draft.actors.RS-03.ammo set value 30
data modify storage gosh_enemy:config draft.actors.RS-03.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-03.follow set value 0

# ── RS-04 双管 · m870 ──
data modify storage gosh_enemy:config draft.actors.RS-04.hp set value 14d
data modify storage gosh_enemy:config draft.actors.RS-04.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-04.ammo set value 6
data modify storage gosh_enemy:config draft.actors.RS-04.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-04.follow set value 0

# ── RS-05 无线电手 · m9a4 ──
data modify storage gosh_enemy:config draft.actors.RS-05.hp set value 10d
data modify storage gosh_enemy:config draft.actors.RS-05.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-05.ammo set value 15
data modify storage gosh_enemy:config draft.actors.RS-05.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-05.follow set value 0
# 无线电手巡逻路线视野（1～128 格）
data modify storage gosh_enemy:config draft.actors.RS-05.sight set value 32
# 上述特殊点位的追踪距离（整数 1～2048 格，0 继承全局普通点距离）
data modify storage gosh_enemy:config draft.actors.RS-05.route_follow set value 32

# ── RS-06 广告牌哨兵 · m700 ──
data modify storage gosh_enemy:config draft.actors.RS-06.hp set value 12d
data modify storage gosh_enemy:config draft.actors.RS-06.speed set value 0.27d
data modify storage gosh_enemy:config draft.actors.RS-06.ammo set value 5
data modify storage gosh_enemy:config draft.actors.RS-06.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-06.follow set value 0
# 带 watch_z 的广告牌哨兵视野（1～128 格）
data modify storage gosh_enemy:config draft.actors.RS-06.sight set value 64
# 上述特殊点位的追踪距离（整数 1～2048 格，0 继承全局普通点距离）
data modify storage gosh_enemy:config draft.actors.RS-06.route_follow set value 64

# ── RS-07 白领 · m9a4 ──
data modify storage gosh_enemy:config draft.actors.RS-07.hp set value 15d
data modify storage gosh_enemy:config draft.actors.RS-07.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-07.ammo set value 15
data modify storage gosh_enemy:config draft.actors.RS-07.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-07.follow set value 0

# ── RS-08 西装保镖 · hk_mp5a5 ──
data modify storage gosh_enemy:config draft.actors.RS-08.hp set value 18d
data modify storage gosh_enemy:config draft.actors.RS-08.speed set value 0.26d
data modify storage gosh_enemy:config draft.actors.RS-08.ammo set value 30
data modify storage gosh_enemy:config draft.actors.RS-08.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-08.follow set value 0

# ── RS-09 清洁工 · m9a4 ──
data modify storage gosh_enemy:config draft.actors.RS-09.hp set value 20d
data modify storage gosh_enemy:config draft.actors.RS-09.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-09.ammo set value 15
data modify storage gosh_enemy:config draft.actors.RS-09.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-09.follow set value 0

# ── RS-10 门岗 · m870 ──
data modify storage gosh_enemy:config draft.actors.RS-10.hp set value 14d
data modify storage gosh_enemy:config draft.actors.RS-10.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-10.ammo set value 6
data modify storage gosh_enemy:config draft.actors.RS-10.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-10.follow set value 0
# 固定哨视野（1～128 格，0 继承全局 sight，带巡逻路线时改用 patrol_sight）
data modify storage gosh_enemy:config draft.actors.RS-10.sight set value 0

# ── RS-11 巡线工 · hk_mp5a5 ──
data modify storage gosh_enemy:config draft.actors.RS-11.hp set value 10d
data modify storage gosh_enemy:config draft.actors.RS-11.speed set value 0.27d
data modify storage gosh_enemy:config draft.actors.RS-11.ammo set value 30
data modify storage gosh_enemy:config draft.actors.RS-11.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-11.follow set value 0

# ── RS-12 电工 · m9a4 ──
data modify storage gosh_enemy:config draft.actors.RS-12.hp set value 10d
data modify storage gosh_enemy:config draft.actors.RS-12.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-12.ammo set value 15
data modify storage gosh_enemy:config draft.actors.RS-12.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-12.follow set value 0

# ── RS-13 监控员 · m9a4 ──
data modify storage gosh_enemy:config draft.actors.RS-13.hp set value 12d
data modify storage gosh_enemy:config draft.actors.RS-13.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-13.ammo set value 15
data modify storage gosh_enemy:config draft.actors.RS-13.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-13.follow set value 0

# ── RS-14 铁壳 · ak47 ──
data modify storage gosh_enemy:config draft.actors.RS-14.hp set value 20d
data modify storage gosh_enemy:config draft.actors.RS-14.speed set value 0.21d
data modify storage gosh_enemy:config draft.actors.RS-14.ammo set value 30
data modify storage gosh_enemy:config draft.actors.RS-14.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-14.follow set value 0

# ── RS-15 屠夫 · ak47 ──
data modify storage gosh_enemy:config draft.actors.RS-15.hp set value 40d
data modify storage gosh_enemy:config draft.actors.RS-15.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-15.ammo set value 30
data modify storage gosh_enemy:config draft.actors.RS-15.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-15.follow set value 0

# ── 白盒测试兵种 ──

# ── sentry 哨兵 · glock_17 ──
data modify storage gosh_enemy:config draft.tests.sentry.hp set value 9d
data modify storage gosh_enemy:config draft.tests.sentry.speed set value 0.25d
data modify storage gosh_enemy:config draft.tests.sentry.ammo set value 17
data modify storage gosh_enemy:config draft.tests.sentry.chamber set value 1b
data modify storage gosh_enemy:config draft.tests.sentry.follow set value 0

# ── smg 冲锋兵 · hk_mp5a5 ──
data modify storage gosh_enemy:config draft.tests.smg.hp set value 9d
data modify storage gosh_enemy:config draft.tests.smg.speed set value 0.27d
data modify storage gosh_enemy:config draft.tests.smg.ammo set value 30
data modify storage gosh_enemy:config draft.tests.smg.chamber set value 1b
data modify storage gosh_enemy:config draft.tests.smg.follow set value 0

# ── heavy 重装兵 · m870 ──
data modify storage gosh_enemy:config draft.tests.heavy.hp set value 20d
data modify storage gosh_enemy:config draft.tests.heavy.speed set value 0.21d
data modify storage gosh_enemy:config draft.tests.heavy.ammo set value 5
data modify storage gosh_enemy:config draft.tests.heavy.chamber set value 1b
data modify storage gosh_enemy:config draft.tests.heavy.follow set value 0

# ── lt 副官 · ak47 ──
data modify storage gosh_enemy:config draft.tests.lt.hp set value 14d
data modify storage gosh_enemy:config draft.tests.lt.speed set value 0.26d
data modify storage gosh_enemy:config draft.tests.lt.ammo set value 30
data modify storage gosh_enemy:config draft.tests.lt.chamber set value 1b
data modify storage gosh_enemy:config draft.tests.lt.follow set value 0

# ── boss 首领 · rhino357 ──
data modify storage gosh_enemy:config draft.tests.boss.hp set value 40d
data modify storage gosh_enemy:config draft.tests.boss.speed set value 0.25d
data modify storage gosh_enemy:config draft.tests.boss.ammo set value 6
data modify storage gosh_enemy:config draft.tests.boss.chamber set value 1b
data modify storage gosh_enemy:config draft.tests.boss.follow set value 0
