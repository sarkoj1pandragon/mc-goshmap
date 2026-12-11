// gosh_items.js — 第一章「制作」玩法：枪械零件与弹药半成品（KubeJS 自定义物品）
// 说明：贴图借用原版物品，避免额外资源包；中文名在 kubejs/assets/gosh/lang/zh_cn.json
// 改完必须重启游戏（startup 脚本只在启动时加载）。

StartupEvents.registry('item', event => {
  // —— 弹药链 ——
  event.create('gosh:blank_casing')
    .texture('minecraft:item/copper_nugget')
    .maxStackSize(64)          // 弹壳毛坯

  event.create('gosh:propellant')
    .texture('minecraft:item/gunpowder')
    .maxStackSize(64)          // 发射药

  event.create('gosh:bullet_core')
    .texture('minecraft:item/iron_nugget')
    .maxStackSize(64)          // 弹芯

  // —— 枪械零件链 ——
  event.create('gosh:gun_barrel')
    .texture('minecraft:item/iron_ingot')
    .maxStackSize(16)          // 枪管

  event.create('gosh:gun_bolt')
    .texture('minecraft:item/copper_ingot')
    .maxStackSize(16)          // 枪机

  event.create('gosh:gun_stock')
    .texture('minecraft:item/oak_planks')
    .maxStackSize(16)          // 枪托
})
