# 倒计时、切关前复检、成功锁档与关闭会话归章节包。
data modify storage gosh_protocol:call packet set value {from:"motel_204"}
data remove storage gosh_protocol:call result
function #gosh_safehouse:chapter_depart_request
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
