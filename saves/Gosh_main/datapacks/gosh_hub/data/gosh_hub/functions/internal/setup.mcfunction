# 仅补齐缺失计分板与默认配置，绝不覆盖已有设置。
scoreboard objectives add gosh.cfg.time dummy
scoreboard objectives add gosh.cfg.day dummy
scoreboard objectives add gosh.cfg.wx dummy
scoreboard objectives add gosh.cfg.wcycle dummy
scoreboard objectives add gosh.cfg.diff dummy
scoreboard objectives add gosh.cfg.keep dummy
scoreboard objectives add gosh.cfg.grief dummy
scoreboard objectives add gosh.cfg.iresp dummy
scoreboard objectives add gosh.cfg.regen dummy
scoreboard objectives add gosh.cfg.fire dummy
scoreboard objectives add gosh.cfg.mobs dummy
scoreboard objectives add gosh.cfg.wel dummy
scoreboard objectives add gosh.joined dummy
scoreboard objectives add gosh.wp.x dummy
scoreboard objectives add gosh.wp.y dummy
scoreboard objectives add gosh.wp.z dummy
scoreboard objectives add gosh_hub trigger
scoreboard objectives add gosh.hub.tmp dummy
function gosh_hub:internal/settings/defaults
execute unless data storage gosh_hub:state {initialized:1b} run data merge storage gosh_hub:state {initialized:1b}
