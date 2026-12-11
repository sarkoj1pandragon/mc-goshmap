// kubejs/startup_scripts/npc_balance.js
// ============================================================
// 1.4「数值降维」第一轮：NPC 开枪打玩家时，伤害打 0.4 折
// 目标手感（docs/05-action-plan.md §1.4）：玩家露头 1 秒不死，站着不动约 3 秒才危险
//
// 为什么放在 startup_scripts：
//   KubeJS 只在 startup 作用域里绑定 ForgeEvents（已反编译
//   kubejs-forge-2001.6.5-build.26.jar 的 BuiltinKubeJSForgePlugin 确认）。
//   server_scripts 里用 ForgeEvents 会 undefined。
//
// 调参入口：只改下面的数字，改完重启游戏 / 重开世界生效。
//   0.4  → 手枪打玩家每发 6×0.4 ≈ 2.4 点
//   0.35 → 更宽松；0.5 → 更危险
// ============================================================
const GOSH_NPC_BULLET_DAMAGE_SCALE = 0.4

let goshBalanceWarned = false

try {
  ForgeEvents.onEvent('net.minecraftforge.event.entity.living.LivingHurtEvent', event => {
    try {
      const victim = event.getEntity()
      // 只处理「玩家被打」
      if (String(victim.type) !== 'minecraft:player') return

      const source = event.getSource()
      // TaCZ 子弹的伤害来源 msgId 就是 "bullet"（ModDamageTypes 里定义）
      if (String(source.getMsgId()) !== 'bullet') return

      const shooter = source.getEntity()
      if (shooter === null) return
      // 玩家自己打的（误伤/测试）不缩，只缩 NPC 打玩家
      if (String(shooter.type) === 'minecraft:player') return

      event.setAmount(event.getAmount() * GOSH_NPC_BULLET_DAMAGE_SCALE)
    } catch (err) {
      // 单次事件出错不刷屏，只记一次
      if (!goshBalanceWarned) {
        goshBalanceWarned = true
        console.warn('[gosh] npc_balance.js handler error: ' + err)
      }
    }
  })
  console.info('[gosh] npc_balance.js loaded, NPC bullet -> player damage x' + GOSH_NPC_BULLET_DAMAGE_SCALE)
} catch (err) {
  console.warn('[gosh] npc_balance.js: ForgeEvents 不可用，本文件未生效（伤害保持 TaCZ 原值）: ' + err)
}
