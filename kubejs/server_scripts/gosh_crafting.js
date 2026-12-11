// gosh_crafting.js — 第一章「制作」玩法：原料 → 零件 → 弹药/枪械
// 设计目标：在没有 Create 的情况下，先给现有模组（TaCZ + KubeJS）补一条
// 有台阶、可反复生产的枪械产业链：铜/铁/火药 → 弹壳、弹芯、发射药 → 子弹；
// 铁/铜/木 → 枪管、枪机、枪托 → 装配枪械。
// 改完游戏内 /reload 即可生效（只影响服务端配方）。

ServerEvents.recipes(event => {
  // ========== 一、弹药链 ==========
  // 铜锭 → 4 个弹壳毛坯
  event.shapeless('4x gosh:blank_casing', ['minecraft:copper_ingot'])

  // 火药 + 糖 → 2 份发射药
  event.shapeless('2x gosh:propellant', ['minecraft:gunpowder', 'minecraft:sugar'])

  // 铁锭 → 8 个弹芯
  event.shapeless('8x gosh:bullet_core', ['minecraft:iron_ingot'])

  // 9mm 子弹：8 发（对应 TaCZ 的 tacz:ammo + AmmoId）
  event.shapeless(
    Item.of('tacz:ammo', '{AmmoId:"tacz:9mm"}').withCount(8),
    ['8x gosh:blank_casing', '1x gosh:propellant', '8x gosh:bullet_core']
  )

  // 7.62x39 子弹：8 发
  event.shapeless(
    Item.of('tacz:ammo', '{AmmoId:"tacz:762x39"}').withCount(8),
    ['8x gosh:blank_casing', '2x gosh:propellant', '8x gosh:bullet_core']
  )

  // 12 号霰弹：6 发
  event.shapeless(
    Item.of('tacz:ammo', '{AmmoId:"tacz:12g"}').withCount(6),
    ['6x gosh:blank_casing', '2x gosh:propellant', '6x gosh:bullet_core']
  )

  // ========== 二、枪械零件链 ==========
  // 枪管：铁锭 ×2 + 铜锭
  event.shapeless('1x gosh:gun_barrel', ['2x minecraft:iron_ingot', '1x minecraft:copper_ingot'])

  // 枪机：铁锭 + 铜锭 + 火药
  event.shapeless('1x gosh:gun_bolt', ['minecraft:iron_ingot', 'minecraft:copper_ingot', 'minecraft:gunpowder'])

  // 枪托：木板 ×2 + 铁锭
  event.shapeless('1x gosh:gun_stock', ['2x minecraft:oak_planks', '1x minecraft:iron_ingot'])

  // ========== 三、装配枪械 ==========
  // 手枪：枪管 + 枪机 + 3 铁锭
  event.shaped(
    Item.of('tacz:modern_kinetic_gun', '{GunId:"tacz:glock_17",GunCurrentAmmoCount:0}'),
    ['   ', 'AB ', 'CCC'],
    { A: 'gosh:gun_barrel', B: 'gosh:gun_bolt', C: 'minecraft:iron_ingot' }
  )

  // 步枪：枪管 + 枪机 + 枪托 + 4 铁锭
  event.shaped(
    Item.of('tacz:modern_kinetic_gun', '{GunId:"tacz:ak47",GunCurrentAmmoCount:0}'),
    ['A  ', 'B  ', 'CD '],
    { A: 'gosh:gun_barrel', B: 'gosh:gun_bolt', C: 'gosh:gun_stock', D: 'minecraft:iron_ingot' }
  )
})
