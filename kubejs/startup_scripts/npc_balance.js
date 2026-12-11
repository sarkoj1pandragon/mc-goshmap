// kubejs/startup_scripts/npc_balance.js
// ============================================================
// 1.4「数值降维」：NPC 开枪打玩家时，伤害打 0.4 折
// 目标手感（docs/05-action-plan.md §1.4）：玩家露头 1 秒不死，站着不动约 3 秒才危险
//
// 【为什么必须放 startup_scripts】
//   KubeJS 只在 startup 作用域绑定 ForgeEvents（反编译 BuiltinKubeJSForgePlugin 确认）。
//   放进 server_scripts 里 ForgeEvents 是 undefined。
//
// 【为什么不用箭头函数的局部变量】（B-013，实机崩过）
//   v1 写成 `event => { const victim = ... }`，第一次挨枪就抛
//   `TypeError: redeclaration of var victim`——本版 Rhino 把箭头函数的
//   局部声明塞进了外层作用域，重复声明 const 直接报错。
//   所以本文件：① 用传统 function 表达式；② 函数内只用 var，且不重复声明。
//
// 【为什么用三个兜底判断玩家】
//   ForgeEvents 传进来的参数是「裸 Java 对象」还是「KubeJS 包装对象」取决于
//   KubeJS 的 WrapFactory 配置，两种都可能。三个兜底依次是：
//   isPlayer()  → 包装对象；type === 'minecraft:player' → 包装对象；
//   类名 ServerPlayer / LocalPlayer → 裸对象。只要一个成立就够。
//
// 调参：改下面的 0.4 后重启游戏（startup 脚本只在启动时加载）。
// ============================================================
var GOSH_NPC_BULLET_DAMAGE_SCALE = 0.4

var goshDiagLogged = false
var goshScaledHits = 0

function goshClassName(obj) {
  if (obj === null || obj === undefined) return ''
  try { return String(obj.getClass().getName()) } catch (e) {}
  return ''
}

function goshIsPlayer(entity) {
  if (entity === null || entity === undefined) return false
  try { if (entity.isPlayer()) return true } catch (e) {}
  try { if (String(entity.type) === 'minecraft:player') return true } catch (e2) {}
  var cn = goshClassName(entity)
  if (cn === 'net.minecraft.server.level.ServerPlayer') return true
  if (cn === 'net.minecraft.client.player.LocalPlayer') return true
  return false
}

function goshDamageSourceId(source) {
  if (source === null || source === undefined) return ''
  try { return String(source.getMsgId()) } catch (e) {}
  try { return String(source.type) } catch (e2) {}
  return ''
}

function goshOnLivingHurt(event) {
  try {
    var victim = event.getEntity()
    var source = event.getSource()

    if (!goshDiagLogged) {
      goshDiagLogged = true
      console.info('[gosh] npc_balance diag: victim=' + goshClassName(victim)
        + ' src=' + goshClassName(source)
        + ' id=' + goshDamageSourceId(source)
        + ' amount=' + event.getAmount())
    }

    // 只拦「玩家中弹」
    if (!goshIsPlayer(victim)) return
    if (goshDamageSourceId(source) !== 'bullet') return

    // 玩家自己打的（误伤/测试）不缩，只缩 NPC 打玩家
    var shooter = null
    try { shooter = source.getEntity() } catch (e3) { shooter = null }
    if (goshIsPlayer(shooter)) return

    var before = event.getAmount()
    event.setAmount(before * GOSH_NPC_BULLET_DAMAGE_SCALE)
    goshScaledHits = goshScaledHits + 1
    if (goshScaledHits === 1) {
      console.info('[gosh] npc_balance first scaled hit: ' + before + ' -> ' + (before * GOSH_NPC_BULLET_DAMAGE_SCALE))
    }
  } catch (err) {
    console.warn('[gosh] npc_balance.js handler error: ' + err)
  }
}

try {
  ForgeEvents.onEvent('net.minecraftforge.event.entity.living.LivingHurtEvent', goshOnLivingHurt)
  console.info('[gosh] npc_balance.js registered, NPC bullet -> player x' + GOSH_NPC_BULLET_DAMAGE_SCALE)
} catch (err2) {
  console.warn('[gosh] npc_balance.js: ForgeEvents 不可用，本文件未生效（伤害保持 TaCZ 原值）: ' + err2)
}
