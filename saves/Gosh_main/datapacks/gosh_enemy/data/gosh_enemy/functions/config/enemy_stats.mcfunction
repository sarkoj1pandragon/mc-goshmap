# GOSH 敌人数值 · 编辑行尾数字并保存，在游戏中执行 /reload，使用 /function gosh_enemy:api/stats 查看。
# 不要删行或改路径。小数保留 d，开关保留 b，整数不加后缀。整份配置校验通过后一起生效。
# hp 为生命值（1～1024，最多三位小数），speed 为解锁后的移速（0.00001～1.024，最多五位小数）。
# ammo 为弹匣初始计数（整数 0～1024，按枪械实际容量设置），chamber 为膛内有弹（1b 是，0b 否）。
# follow 为该角色普通点与增援共用的追踪距离（整数 1～2048 格），0 表示继承对应来源的距离。
# RS-05 与 RS-06 的特殊点位优先级为 follow > route_follow > 全局普通点距离。
# reaction_ticks 为连续发现后等待的游戏刻（整数 0～200，20 刻约 1 秒）。0 为立即。受击和战斗警戒跳过等待，搜索时减半并向上取整。
# 已生成敌人更新视野、反应时间和枪械参数，不重置血量、移速、追踪或弹药。枪械参数需配套新版 TacZ: NPCs 补丁。
#
# ── 各兵种的枪械参数 ──
# damage_multiplier  子弹基础伤害倍率（0～10）。reload_speed  换弹速度倍率（0.1～10），2 表示耗时减半。
# 上述倍率及全局倍率保留两位小数，乘积也必须在对应范围内。
# shot_interval  成功开火后的最短间隔（0～200 tick），0 沿用武器射速。正常 20 tick 为 1 秒。
# burst_count    一组成功射击次数（0～100），0 沿用 NPC 默认值。霰弹枪扣一次扳机算一次。
# burst_delay    上一组最后一枪到下一组第一枪的间隔（0～400 tick），0 使用 AI 默认组间停顿。
# post_reload_delay  服务端换弹结束后等待的游戏刻（整数 -1～400，默认 5）。-1 沿用 AI 随机延迟，0 不额外等待。独立于间隔倍率。
# accuracy       精准度（整数 0～100，越高额外偏移越小），-1 沿用原值并忽略全局加成。

# ── 全局 ──
# 普通人数上限 / 含增援总上限（整数 0～1024，普通不能高于总数，也不能低于已占用和预留名额）
data modify storage gosh_enemy:config draft.global.cap_normal set value 50
data modify storage gosh_enemy:config draft.global.cap_alarm set value 70
# 普通点 / 增援追踪距离（1～2048 格，最多两位小数）
data modify storage gosh_enemy:config draft.global.follow_normal set value 28d
data modify storage gosh_enemy:config draft.global.follow_reinforce set value 128d
# 常态固定哨 / 常态巡逻 / 战斗和搜索共用视距（整数 1～128 格），不改变追踪距离或武器射程
data modify storage gosh_enemy:config draft.global.sight set value 16
data modify storage gosh_enemy:config draft.global.patrol_sight set value 16
data modify storage gosh_enemy:config draft.global.alert_sight set value 24
# 普通高点常态 / 战斗和搜索。广告牌和无线电手继续读取角色专属数值。
data modify storage gosh_enemy:config draft.global.high_sight set value 24
data modify storage gosh_enemy:config draft.global.high_alert_sight set value 32
# 26 号暗哨各阶段均用专属视距，断电后再按 7/8 折算。无线电手和广告牌哨兵见角色配置。
data modify storage gosh_enemy:config draft.global.ambush_sight set value 8
# 生命 / 移速倍率（0.01～10，最多两位小数，乘后仍须在对应属性范围内）
data modify storage gosh_enemy:config draft.global.hp_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.global.speed_multiplier set value 1.0d

# 难度倍率（生命 / 移速，0.01～10，最多两位小数）；仅作用于新生成的正式敌人，白盒不受影响
data modify storage gosh_enemy:config draft.global.difficulty_easy_hp set value 0.85d
data modify storage gosh_enemy:config draft.global.difficulty_easy_speed set value 0.9d
data modify storage gosh_enemy:config draft.global.difficulty_normal_hp set value 1.0d
data modify storage gosh_enemy:config draft.global.difficulty_normal_speed set value 1.0d
data modify storage gosh_enemy:config draft.global.difficulty_hard_hp set value 1.25d
data modify storage gosh_enemy:config draft.global.difficulty_hard_speed set value 1.1d

# ── 全局枪械参数 ──
# 伤害倍率（0～10）与换弹速度倍率（0.1～10）
data modify storage gosh_enemy:config draft.global.damage_multiplier set value 0.5d
data modify storage gosh_enemy:config draft.global.reload_multiplier set value 1.0d
# 间隔倍率（0.1～10，越大越慢），同时调整指定的单发间隔、组间间隔和 AI 默认组间停顿
data modify storage gosh_enemy:config draft.global.interval_multiplier set value 1.0d
# 精准度加成（整数 -100～100），指定精准度的结果限制在 0～100
data modify storage gosh_enemy:config draft.global.accuracy_bonus set value 0

# ── RS-01 烟哨 · m9a4 ──
data modify storage gosh_enemy:config draft.actors.RS-01.hp set value 17d
data modify storage gosh_enemy:config draft.actors.RS-01.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-01.ammo set value 15
data modify storage gosh_enemy:config draft.actors.RS-01.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-01.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-01.reaction_ticks set value 24
# 固定哨视野（1～128 格，0 继承全局 sight，带巡逻路线时改用 patrol_sight）
data modify storage gosh_enemy:config draft.actors.RS-01.sight set value 0
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-01.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.actors.RS-01.shot_interval set value 6
data modify storage gosh_enemy:config draft.actors.RS-01.burst_count set value 3
data modify storage gosh_enemy:config draft.actors.RS-01.burst_delay set value 20
data modify storage gosh_enemy:config draft.actors.RS-01.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-01.accuracy set value 60
data modify storage gosh_enemy:config draft.actors.RS-01.reload_speed set value 0.9d

# ── RS-02 酒鬼 · m870 ──
data modify storage gosh_enemy:config draft.actors.RS-02.hp set value 17d
data modify storage gosh_enemy:config draft.actors.RS-02.speed set value 0.21d
data modify storage gosh_enemy:config draft.actors.RS-02.ammo set value 6
data modify storage gosh_enemy:config draft.actors.RS-02.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-02.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-02.reaction_ticks set value 20
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-02.damage_multiplier set value 0.8d
data modify storage gosh_enemy:config draft.actors.RS-02.shot_interval set value 4
data modify storage gosh_enemy:config draft.actors.RS-02.burst_count set value 1
data modify storage gosh_enemy:config draft.actors.RS-02.burst_delay set value 24
data modify storage gosh_enemy:config draft.actors.RS-02.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-02.accuracy set value 60
data modify storage gosh_enemy:config draft.actors.RS-02.reload_speed set value 0.85d

# ── RS-03 巡逻仔 · hk_mp5a5 ──
data modify storage gosh_enemy:config draft.actors.RS-03.hp set value 17d
data modify storage gosh_enemy:config draft.actors.RS-03.speed set value 0.27d
data modify storage gosh_enemy:config draft.actors.RS-03.ammo set value 30
data modify storage gosh_enemy:config draft.actors.RS-03.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-03.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-03.reaction_ticks set value 16
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-03.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.actors.RS-03.shot_interval set value 5
data modify storage gosh_enemy:config draft.actors.RS-03.burst_count set value 4
data modify storage gosh_enemy:config draft.actors.RS-03.burst_delay set value 16
data modify storage gosh_enemy:config draft.actors.RS-03.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-03.accuracy set value 60
data modify storage gosh_enemy:config draft.actors.RS-03.reload_speed set value 0.9d

# ── RS-04 双管 · m870 ──
data modify storage gosh_enemy:config draft.actors.RS-04.hp set value 35d
data modify storage gosh_enemy:config draft.actors.RS-04.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-04.ammo set value 6
data modify storage gosh_enemy:config draft.actors.RS-04.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-04.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-04.reaction_ticks set value 20
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-04.damage_multiplier set value 0.8d
data modify storage gosh_enemy:config draft.actors.RS-04.shot_interval set value 4
data modify storage gosh_enemy:config draft.actors.RS-04.burst_count set value 1
data modify storage gosh_enemy:config draft.actors.RS-04.burst_delay set value 22
data modify storage gosh_enemy:config draft.actors.RS-04.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-04.accuracy set value 65
data modify storage gosh_enemy:config draft.actors.RS-04.reload_speed set value 0.85d

# ── RS-05 无线电手 · m9a4 ──
data modify storage gosh_enemy:config draft.actors.RS-05.hp set value 32d
data modify storage gosh_enemy:config draft.actors.RS-05.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-05.ammo set value 15
data modify storage gosh_enemy:config draft.actors.RS-05.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-05.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-05.reaction_ticks set value 14
# 无线电手巡逻路线视野（1～128 格）
data modify storage gosh_enemy:config draft.actors.RS-05.sight set value 32
# 上述特殊点位的追踪距离（整数 1～2048 格，0 继承全局普通点距离）
data modify storage gosh_enemy:config draft.actors.RS-05.route_follow set value 32
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-05.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.actors.RS-05.shot_interval set value 6
data modify storage gosh_enemy:config draft.actors.RS-05.burst_count set value 3
data modify storage gosh_enemy:config draft.actors.RS-05.burst_delay set value 18
data modify storage gosh_enemy:config draft.actors.RS-05.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-05.accuracy set value 65
data modify storage gosh_enemy:config draft.actors.RS-05.reload_speed set value 0.9d

# ── RS-06 广告牌哨兵 · m700 ──
data modify storage gosh_enemy:config draft.actors.RS-06.hp set value 32d
data modify storage gosh_enemy:config draft.actors.RS-06.speed set value 0.27d
data modify storage gosh_enemy:config draft.actors.RS-06.ammo set value 5
data modify storage gosh_enemy:config draft.actors.RS-06.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-06.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-06.reaction_ticks set value 16
# 带 watch_z 的广告牌哨兵视野（1～128 格）
data modify storage gosh_enemy:config draft.actors.RS-06.sight set value 128
# 常态且未过线时的近身发现范围（整数 0～128 格，0 关闭）。战斗和搜索时临时用完整 sight，仍检查遮挡。
data modify storage gosh_enemy:config draft.actors.RS-06.close_sight set value 8
# 上述特殊点位的追踪距离（整数 1～2048 格，0 继承全局普通点距离）
data modify storage gosh_enemy:config draft.actors.RS-06.route_follow set value 128
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-06.damage_multiplier set value 0.8d
data modify storage gosh_enemy:config draft.actors.RS-06.shot_interval set value 0
data modify storage gosh_enemy:config draft.actors.RS-06.burst_count set value 1
data modify storage gosh_enemy:config draft.actors.RS-06.burst_delay set value 30
data modify storage gosh_enemy:config draft.actors.RS-06.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-06.accuracy set value 90
data modify storage gosh_enemy:config draft.actors.RS-06.reload_speed set value 0.8d

# ── RS-07 白领 · m9a4 ──
data modify storage gosh_enemy:config draft.actors.RS-07.hp set value 100d
data modify storage gosh_enemy:config draft.actors.RS-07.speed set value 0.4d
data modify storage gosh_enemy:config draft.actors.RS-07.ammo set value 15
data modify storage gosh_enemy:config draft.actors.RS-07.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-07.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-07.reaction_ticks set value 16
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-07.damage_multiplier set value 0.8d
data modify storage gosh_enemy:config draft.actors.RS-07.shot_interval set value 8
data modify storage gosh_enemy:config draft.actors.RS-07.burst_count set value 2
data modify storage gosh_enemy:config draft.actors.RS-07.burst_delay set value 24
data modify storage gosh_enemy:config draft.actors.RS-07.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-07.accuracy set value 60
data modify storage gosh_enemy:config draft.actors.RS-07.reload_speed set value 0.9d

# ── RS-08 西装保镖 · hk_mp5a5 ──
data modify storage gosh_enemy:config draft.actors.RS-08.hp set value 40d
data modify storage gosh_enemy:config draft.actors.RS-08.speed set value 0.26d
data modify storage gosh_enemy:config draft.actors.RS-08.ammo set value 30
data modify storage gosh_enemy:config draft.actors.RS-08.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-08.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-08.reaction_ticks set value 16
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-08.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.actors.RS-08.shot_interval set value 5
data modify storage gosh_enemy:config draft.actors.RS-08.burst_count set value 4
data modify storage gosh_enemy:config draft.actors.RS-08.burst_delay set value 16
data modify storage gosh_enemy:config draft.actors.RS-08.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-08.accuracy set value 65
data modify storage gosh_enemy:config draft.actors.RS-08.reload_speed set value 0.9d

# ── RS-09 清洁工 · m9a4 ──
data modify storage gosh_enemy:config draft.actors.RS-09.hp set value 55d
data modify storage gosh_enemy:config draft.actors.RS-09.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-09.ammo set value 15
data modify storage gosh_enemy:config draft.actors.RS-09.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-09.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-09.reaction_ticks set value 16
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-09.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.actors.RS-09.shot_interval set value 6
data modify storage gosh_enemy:config draft.actors.RS-09.burst_count set value 3
data modify storage gosh_enemy:config draft.actors.RS-09.burst_delay set value 18
data modify storage gosh_enemy:config draft.actors.RS-09.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-09.accuracy set value 65
data modify storage gosh_enemy:config draft.actors.RS-09.reload_speed set value 0.9d

# ── RS-10 门岗 · m870 ──
data modify storage gosh_enemy:config draft.actors.RS-10.hp set value 35d
data modify storage gosh_enemy:config draft.actors.RS-10.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-10.ammo set value 6
data modify storage gosh_enemy:config draft.actors.RS-10.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-10.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-10.reaction_ticks set value 20
# 固定哨视野（1～128 格，0 继承全局 sight，带巡逻路线时改用 patrol_sight）
data modify storage gosh_enemy:config draft.actors.RS-10.sight set value 0
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-10.damage_multiplier set value 0.8d
data modify storage gosh_enemy:config draft.actors.RS-10.shot_interval set value 4
data modify storage gosh_enemy:config draft.actors.RS-10.burst_count set value 1
data modify storage gosh_enemy:config draft.actors.RS-10.burst_delay set value 22
data modify storage gosh_enemy:config draft.actors.RS-10.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-10.accuracy set value 65
data modify storage gosh_enemy:config draft.actors.RS-10.reload_speed set value 0.85d

# ── RS-11 巡线工 · hk_mp5a5 ──
data modify storage gosh_enemy:config draft.actors.RS-11.hp set value 17d
data modify storage gosh_enemy:config draft.actors.RS-11.speed set value 0.27d
data modify storage gosh_enemy:config draft.actors.RS-11.ammo set value 30
data modify storage gosh_enemy:config draft.actors.RS-11.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-11.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-11.reaction_ticks set value 16
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-11.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.actors.RS-11.shot_interval set value 5
data modify storage gosh_enemy:config draft.actors.RS-11.burst_count set value 4
data modify storage gosh_enemy:config draft.actors.RS-11.burst_delay set value 18
data modify storage gosh_enemy:config draft.actors.RS-11.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-11.accuracy set value 60
data modify storage gosh_enemy:config draft.actors.RS-11.reload_speed set value 0.9d

# ── RS-12 电工 · m9a4 ──
data modify storage gosh_enemy:config draft.actors.RS-12.hp set value 17d
data modify storage gosh_enemy:config draft.actors.RS-12.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-12.ammo set value 15
data modify storage gosh_enemy:config draft.actors.RS-12.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-12.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-12.reaction_ticks set value 16
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-12.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.actors.RS-12.shot_interval set value 6
data modify storage gosh_enemy:config draft.actors.RS-12.burst_count set value 3
data modify storage gosh_enemy:config draft.actors.RS-12.burst_delay set value 22
data modify storage gosh_enemy:config draft.actors.RS-12.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-12.accuracy set value 60
data modify storage gosh_enemy:config draft.actors.RS-12.reload_speed set value 0.9d

# ── RS-13 监控员 · m9a4 ──
data modify storage gosh_enemy:config draft.actors.RS-13.hp set value 32d
data modify storage gosh_enemy:config draft.actors.RS-13.speed set value 0.25d
data modify storage gosh_enemy:config draft.actors.RS-13.ammo set value 15
data modify storage gosh_enemy:config draft.actors.RS-13.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-13.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-13.reaction_ticks set value 16
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-13.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.actors.RS-13.shot_interval set value 6
data modify storage gosh_enemy:config draft.actors.RS-13.burst_count set value 3
data modify storage gosh_enemy:config draft.actors.RS-13.burst_delay set value 18
data modify storage gosh_enemy:config draft.actors.RS-13.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-13.accuracy set value 65
data modify storage gosh_enemy:config draft.actors.RS-13.reload_speed set value 0.9d

# ── RS-14 铁壳 · ak47 ──
data modify storage gosh_enemy:config draft.actors.RS-14.hp set value 60d
data modify storage gosh_enemy:config draft.actors.RS-14.speed set value 0.21d
data modify storage gosh_enemy:config draft.actors.RS-14.ammo set value 30
data modify storage gosh_enemy:config draft.actors.RS-14.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-14.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-14.reaction_ticks set value 16
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-14.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.actors.RS-14.shot_interval set value 4
data modify storage gosh_enemy:config draft.actors.RS-14.burst_count set value 4
data modify storage gosh_enemy:config draft.actors.RS-14.burst_delay set value 18
data modify storage gosh_enemy:config draft.actors.RS-14.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-14.accuracy set value 70
data modify storage gosh_enemy:config draft.actors.RS-14.reload_speed set value 0.85d

# ── RS-15 屠夫 · ak47 ──
data modify storage gosh_enemy:config draft.actors.RS-15.hp set value 120d
data modify storage gosh_enemy:config draft.actors.RS-15.speed set value 0.5d
data modify storage gosh_enemy:config draft.actors.RS-15.ammo set value 30
data modify storage gosh_enemy:config draft.actors.RS-15.chamber set value 1b
data modify storage gosh_enemy:config draft.actors.RS-15.follow set value 0
data modify storage gosh_enemy:config draft.actors.RS-15.reaction_ticks set value 12
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.actors.RS-15.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.actors.RS-15.shot_interval set value 4
data modify storage gosh_enemy:config draft.actors.RS-15.burst_count set value 4
data modify storage gosh_enemy:config draft.actors.RS-15.burst_delay set value 14
data modify storage gosh_enemy:config draft.actors.RS-15.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.actors.RS-15.accuracy set value 70
data modify storage gosh_enemy:config draft.actors.RS-15.reload_speed set value 0.85d

# ── 白盒测试兵种 ──

# ── sentry 哨兵 · glock_17 ──
data modify storage gosh_enemy:config draft.tests.sentry.hp set value 9d
data modify storage gosh_enemy:config draft.tests.sentry.speed set value 0.25d
data modify storage gosh_enemy:config draft.tests.sentry.ammo set value 17
data modify storage gosh_enemy:config draft.tests.sentry.chamber set value 1b
data modify storage gosh_enemy:config draft.tests.sentry.follow set value 0
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.tests.sentry.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.tests.sentry.shot_interval set value 0
data modify storage gosh_enemy:config draft.tests.sentry.burst_count set value 0
data modify storage gosh_enemy:config draft.tests.sentry.burst_delay set value 0
data modify storage gosh_enemy:config draft.tests.sentry.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.tests.sentry.accuracy set value -1
data modify storage gosh_enemy:config draft.tests.sentry.reload_speed set value 1.0d

# ── smg 冲锋兵 · hk_mp5a5 ──
data modify storage gosh_enemy:config draft.tests.smg.hp set value 9d
data modify storage gosh_enemy:config draft.tests.smg.speed set value 0.27d
data modify storage gosh_enemy:config draft.tests.smg.ammo set value 30
data modify storage gosh_enemy:config draft.tests.smg.chamber set value 1b
data modify storage gosh_enemy:config draft.tests.smg.follow set value 0
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.tests.smg.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.tests.smg.shot_interval set value 0
data modify storage gosh_enemy:config draft.tests.smg.burst_count set value 0
data modify storage gosh_enemy:config draft.tests.smg.burst_delay set value 0
data modify storage gosh_enemy:config draft.tests.smg.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.tests.smg.accuracy set value -1
data modify storage gosh_enemy:config draft.tests.smg.reload_speed set value 1.0d

# ── heavy 重装兵 · m870 ──
data modify storage gosh_enemy:config draft.tests.heavy.hp set value 20d
data modify storage gosh_enemy:config draft.tests.heavy.speed set value 0.21d
data modify storage gosh_enemy:config draft.tests.heavy.ammo set value 5
data modify storage gosh_enemy:config draft.tests.heavy.chamber set value 1b
data modify storage gosh_enemy:config draft.tests.heavy.follow set value 0
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.tests.heavy.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.tests.heavy.shot_interval set value 0
data modify storage gosh_enemy:config draft.tests.heavy.burst_count set value 0
data modify storage gosh_enemy:config draft.tests.heavy.burst_delay set value 0
data modify storage gosh_enemy:config draft.tests.heavy.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.tests.heavy.accuracy set value -1
data modify storage gosh_enemy:config draft.tests.heavy.reload_speed set value 1.0d

# ── lt 副官 · ak47 ──
data modify storage gosh_enemy:config draft.tests.lt.hp set value 14d
data modify storage gosh_enemy:config draft.tests.lt.speed set value 0.26d
data modify storage gosh_enemy:config draft.tests.lt.ammo set value 30
data modify storage gosh_enemy:config draft.tests.lt.chamber set value 1b
data modify storage gosh_enemy:config draft.tests.lt.follow set value 0
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.tests.lt.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.tests.lt.shot_interval set value 0
data modify storage gosh_enemy:config draft.tests.lt.burst_count set value 0
data modify storage gosh_enemy:config draft.tests.lt.burst_delay set value 0
data modify storage gosh_enemy:config draft.tests.lt.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.tests.lt.accuracy set value -1
data modify storage gosh_enemy:config draft.tests.lt.reload_speed set value 1.0d

# ── boss 首领 · rhino357 ──
data modify storage gosh_enemy:config draft.tests.boss.hp set value 40d
data modify storage gosh_enemy:config draft.tests.boss.speed set value 0.25d
data modify storage gosh_enemy:config draft.tests.boss.ammo set value 6
data modify storage gosh_enemy:config draft.tests.boss.chamber set value 1b
data modify storage gosh_enemy:config draft.tests.boss.follow set value 0
# 枪械 · 伤害倍率 / 单发间隔 / 连射次数 / 组间间隔 / 换弹后等待 / 精准度 / 换弹速度
data modify storage gosh_enemy:config draft.tests.boss.damage_multiplier set value 1.0d
data modify storage gosh_enemy:config draft.tests.boss.shot_interval set value 0
data modify storage gosh_enemy:config draft.tests.boss.burst_count set value 0
data modify storage gosh_enemy:config draft.tests.boss.burst_delay set value 0
data modify storage gosh_enemy:config draft.tests.boss.post_reload_delay set value 5
data modify storage gosh_enemy:config draft.tests.boss.accuracy set value -1
data modify storage gosh_enemy:config draft.tests.boss.reload_speed set value 1.0d
