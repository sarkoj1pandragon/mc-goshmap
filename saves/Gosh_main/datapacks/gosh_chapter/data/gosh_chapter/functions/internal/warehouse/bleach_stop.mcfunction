data modify storage gosh_protocol:call packet set value {from:"gosh_chapter",action:"stop"}
function #gosh_chapter:call/enemy/bleach
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
data remove storage gosh_chapter:state bleach_active
data remove storage gosh_chapter:state run.facts.bleach_doors
