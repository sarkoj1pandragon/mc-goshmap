// The map is single player. Treat the public call slot as a synchronous mailbox.
// No chapter state, player inventory, or enemy scores are read from this script.
;(function () {
  var ResourceLocation = Java.loadClass('net.minecraft.resources.ResourceLocation')
  var callId = new ResourceLocation('gosh_protocol', 'call')
  var active = 'execute if data storage gosh_protocol:catalog current.status[{id:"gosh_radio",state:"active"}]'
  var read = 'execute as @a[limit=1] at @s run function gosh_radio:api/poll'
  var clear = 'execute if data storage gosh_protocol:call result{radio:1b} run data remove storage gosh_protocol:call result'
  var tick = 0
  var last = ''
  var sentAt = 0
  var warned = false

  function stop(player) {
    if (last) player.sendData('gosh_radio', { music: 0 })
    last = ''
  }

  ServerEvents.tick(function (event) {
    if (++tick % 4 !== 0) return
    var server = event.server
    var players = server.getPlayerList().getPlayers()
    if (players.isEmpty()) {
      last = ''
      return
    }
    var player = players.get(0)
    try {
      if (server.runCommandSilent(active) <= 0) {
        stop(player)
        return
      }
      var storage = server.getCommandStorage()
      var slot = storage.get(callId)
      if (slot.contains('packet')) return
      // Live debug jumps can leave a result for inspection. Preserve it across
      // the synchronous poll instead of starving the radio or erasing the result.
      var saved = slot.contains('result') ? slot.copy() : null
      try {
        if (server.runCommandSilent(read) <= 0) return
        var out = storage.get(callId).getCompound('result')
        if (!out.getBoolean('radio')) return
        var music = Number(out.getInt('music'))
        if (!music) {
          stop(player)
          return
        }
        var key = out.getCompound('key')
        var identity = [key.getInt('run_id'), key.getInt('visit'), key.getInt('stage'), music].join('/')
        // Send edges immediately, then a quiet heartbeat for reconnects / client reloads.
        if (last !== identity || !out.getList('lines', 10).isEmpty() || tick - sentAt >= 40) {
          player.sendData('gosh_radio', out.copy())
          sentAt = tick
          last = identity
        }
        warned = false
      } finally {
        if (saved !== null) storage.set(callId, saved)
        else server.runCommandSilent(clear)
      }
    } catch (error) {
      if (!warned) console.error('[gosh_radio] Radio bridge: ' + error)
      warned = true
    }
  })
})()
