# gosh:chapter1/alarm_on —— 幂等入口：警报已响就什么都不做
execute if score gosh_alarm gosh.alarm matches 0 run function gosh:chapter1/_alarm_start
