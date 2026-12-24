// 与金苹果一样，饱食时也能长按使用。保留原版完成、取消和扣除物品的时机。
StartupEvents.registry('item', function (event) {
  event.create('gosh:medkit_field')
    .displayName('战地急救包')
    .texture('gosh:item/medkit_field')
    .tooltip(Text.of('按住使用 · 回满生命，获得 2 颗黄心（15 秒）').gold())
    .food(function (food) {
      food.hunger(0).saturation(0).alwaysEdible().eaten(function (event) {
        var player = event.player
        if (!player || player.level.isClientSide() || !player.isAlive()) return
        player.setHealth(player.getMaxHealth())
        player.potionEffects.add('minecraft:absorption', 300, 0, false, true)
        // 同等级只会刷新时间。补回已消耗的黄心，不叠加，也不削弱更强的外部效果。
        if (player.getAbsorptionAmount() < 4) player.setAbsorptionAmount(4)
      })
    })
})
