// 单人章节的红心恢复。时间只按在线游戏刻计算，黄心和饥饿值不参与。
;(function () {
  var delay = 120
  var interval = 20
  var ResourceLocation = Java.loadClass('net.minecraft.resources.ResourceLocation')
  var callId = new ResourceLocation('gosh_protocol', 'call')
  var active = 'execute if data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}]' +
    ' if data storage gosh_protocol:catalog current.status[{id:"gosh_checkpoint",state:"active"}]' +
    ' as @a[limit=1] at @s if dimension minecraft:overworld'
  var recovery = null
  var warned = false

  function playableRun(server) {
    if (server.runCommandSilent(active) <= 0) return null
    var storage = server.getCommandStorage()
    var slot = storage.get(callId)
    if (slot.contains('packet')) return null
    // 调试命令可能在公共槽留下回执。查询只借用该槽，不消费原回执。
    var saved = slot.copy()
    try {
      if (server.runCommandSilent('function gosh_chapter:api/query_task') <= 0) return null
      var result = storage.get(callId).getCompound('result')
      if (!result.getBoolean('ok') || !result.getBoolean('playable') || !result.contains('run_id')) return null
      return Number(result.getInt('run_id'))
    } finally {
      storage.set(callId, saved)
    }
  }

  function reset() {
    recovery = null
  }

  PlayerEvents.loggedOut(reset)
  EntityEvents.hurt('minecraft:player', function (event) {
    if (event.damage > 0) reset()
  })

  ServerEvents.tick(function (event) {
    var players = event.server.getPlayerList().getPlayers()
    if (Number(players.size()) !== 1) return reset()
    var player = players.get(0)
    if (!player.isAlive() || player.isCreative() || player.isSpectator()) return reset()
    var hp = Number(player.getHealth())
    var cap = Number(player.getMaxHealth()) / 2
    if (!(hp > 0 && hp < cap)) return reset()

    var id = String(player.uuid)
    // 同时检查直接扣血的脚本，避免绕过 hurt 事件后继续沿用旧计时。
    if (!recovery || recovery.id !== id || hp < recovery.hp) {
      recovery = { id: id, hp: hp, ticks: 0, run: null }
    } else {
      recovery.hp = hp
      recovery.ticks++
    }
    if (recovery.ticks % interval !== 0) return
    try {
      var run = playableRun(event.server)
      warned = false
      if (run === null || run !== recovery.run) {
        recovery.run = run
        recovery.ticks = 0
        return
      }
      if (recovery.ticks < delay) return
      player.setHealth(Math.min(hp + 1, cap))
      // 游戏用 float 存血量。读回实际值，避免小数舍入被当作刚刚扣血。
      recovery.hp = Number(player.getHealth())
    } catch (error) {
      reset()
      if (!warned) console.error('[gosh_recovery] ' + error)
      warned = true
    }
  })
})()
