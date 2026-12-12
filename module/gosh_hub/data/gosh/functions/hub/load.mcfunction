scoreboard objectives add gosh.tp dummy
execute unless data storage gosh_hub:state {initialized:1b} run function gosh:hub/setup
function gosh:hub/settings/apply
execute unless entity @e[tag=gosh.hub.origin] unless data storage gosh_hub:state {disabled:1b} run function gosh:hub/auto_install
