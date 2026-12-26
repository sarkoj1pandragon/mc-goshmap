# 只有收到本区警报或警戒中确认目击才会调用。计时独立于警报灯和增援名额。
execute unless data storage gosh_enemy:state field.alert{phase:"combat",remaining:400} run data modify storage gosh_enemy:state field.alert set value {phase:"combat",remaining:400}
