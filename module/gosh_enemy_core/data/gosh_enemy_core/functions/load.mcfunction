# gosh_enemy_core:load —— 世界加载 / /reload 时补一次引擎调度
# schedule 是易失的（存档重开、/reload 都会清掉），所以每次 load 都重挂。
schedule clear gosh_enemy_core:engine
schedule function gosh_enemy_core:engine 1s
