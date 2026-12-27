# 离车时也要停声。成功抵达后另起的驶离声不受影响。
stopsound @a block gosh:car_start
# 只释放本次请求新增的区块票，不碰原有常加载区块。
execute if data storage gosh_chapter:runtime drive{ticket:1b} in minecraft:overworld run forceload remove 382 36
data remove storage gosh_chapter:runtime drive
