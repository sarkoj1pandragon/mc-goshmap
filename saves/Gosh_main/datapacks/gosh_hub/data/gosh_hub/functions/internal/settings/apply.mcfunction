execute if score #gosh gosh.cfg.time matches 0 run time set day
execute if score #gosh gosh.cfg.time matches 1 run time set noon
execute if score #gosh gosh.cfg.time matches 2 run time set 12000
execute if score #gosh gosh.cfg.time matches 3 run time set 18000
execute if score #gosh gosh.cfg.wx matches 0 run weather clear
execute if score #gosh gosh.cfg.wx matches 1 run weather rain
execute if score #gosh gosh.cfg.wx matches 2 run weather thunder
execute if score #gosh gosh.cfg.diff matches 0 run difficulty peaceful
execute if score #gosh gosh.cfg.diff matches 1 run difficulty easy
execute if score #gosh gosh.cfg.diff matches 2 run difficulty normal
execute if score #gosh gosh.cfg.diff matches 3 run difficulty hard
execute if score #gosh gosh.cfg.day matches 1 run gamerule doDaylightCycle true
execute if score #gosh gosh.cfg.day matches 0 run gamerule doDaylightCycle false
execute if score #gosh gosh.cfg.wcycle matches 1 run gamerule doWeatherCycle true
execute if score #gosh gosh.cfg.wcycle matches 0 run gamerule doWeatherCycle false
execute if score #gosh gosh.cfg.keep matches 1 run gamerule keepInventory true
execute if score #gosh gosh.cfg.keep matches 0 run gamerule keepInventory false
execute if score #gosh gosh.cfg.grief matches 1 run gamerule mobGriefing true
execute if score #gosh gosh.cfg.grief matches 0 run gamerule mobGriefing false
execute if score #gosh gosh.cfg.iresp matches 1 run gamerule doImmediateRespawn true
execute if score #gosh gosh.cfg.iresp matches 0 run gamerule doImmediateRespawn false
execute if score #gosh gosh.cfg.regen matches 1 run gamerule naturalRegeneration true
execute if score #gosh gosh.cfg.regen matches 0 run gamerule naturalRegeneration false
execute if score #gosh gosh.cfg.fire matches 1 run gamerule doFireTick true
execute if score #gosh gosh.cfg.fire matches 0 run gamerule doFireTick false
execute if score #gosh gosh.cfg.mobs matches 1 run gamerule doMobSpawning true
execute if score #gosh gosh.cfg.mobs matches 0 run gamerule doMobSpawning false
gamerule spawnRadius 0
gamerule doInsomnia false
gamerule doPatrolSpawning false
gamerule doTraderSpawning false
gamerule disableRaids true
gamerule announceAdvancements false
gamerule commandBlockOutput false
gamerule showDeathMessages true
