// Forge 1.20.1, KubeJS 6. The loan belongs to the lookout, the mark to the NPC.
;(function () {
  var BlockGetter = Java.loadClass('net.minecraft.world.level.BlockGetter')
  var scope = 'minecraft:spyglass'
  var loan = Item.of(scope, '{gosh_lookout:1b}').weakNBT()
  var range = 160
  var hints = {}
  var focus = {}
  var samples = {}
  var trailTicks = 5
  var maxTrail = 0.5
  var ticks = 0
  var holdTicks = 20
  var bar = '||||||||||||||||||||'
  var progress = []
  for (var i = 0; i < holdTicks; i++) {
    var filled = Math.floor(i * bar.length / holdTicks)
    progress.push(Text.join(Text.white('标记中  '), Text.aqua(bar.slice(0, filled)),
      Text.darkGray(bar.slice(filled)), Text.white('  ' + Math.floor(i * 100 / holdTicks) + '%')))
  }
  var complete = Text.join(Text.gold('已标记敌人  '), Text.green(bar), Text.green('  100%'))

  function interrupt(player) {
    var id = String(player.uuid)
    if (!focus[id]) return
    delete focus[id]
    player.displayClientMessage(Text.empty(), true)
  }

  PlayerEvents.loggedOut(function (event) {
    var id = String(event.player.uuid)
    delete hints[id]
    delete focus[id]
    delete samples[id]
  })

  // Use the player's feet. Include the parapets and a jump, exclude the ladder and road.
  function lookout(player) {
    if (!player.isAlive() || player.isSpectator()) return null
    var x = player.getX(), y = player.getY(), z = player.getZ()
    if (x >= 2 && x < 19 && y >= 14 && y < 17 && z >= -376 && z < -368) return '1a'
    if (x >= 352 && x < 368 && y >= 5 && y < 8 && z >= 21 && z < 27) return '2a'
    return null
  }

  function hint(player, key, text) {
    var id = String(player.uuid)
    if (hints[id] === key) return
    hints[id] = key
    player.displayClientMessage(Text.aqua(text), true)
  }

  function equip(player, zone) {
    var inv = player.inventory
    if (inv.find(scope) < 0 && player.getMouseItem().id !== scope) {
      if (inv.getFreeSlot() < 0) {
        hint(player, 'full', '背包已满，腾出一格就能领取侦察望远镜')
        return
      }
      player.give(Item.of(scope, '{gosh_lookout:1b}').withName(Text.aqua('侦察望远镜')))
    }
    hint(player, zone, '俯瞰点 · 手持望远镜按住右键，对准同一名敌人 1 秒即可标记')
  }

  function withdraw(player) {
    interrupt(player)
    delete hints[String(player.uuid)]
    delete samples[String(player.uuid)]
    if (player.inventory.find(loan) >= 0) player.inventory.clear(loan)
    if (loan.test(player.getMouseItem())) player.setMouseItem(Item.empty)
  }

  ItemEvents.dropped(scope, function (event) {
    if (loan.test(event.item)) event.cancel()
  })

  // Walk crossed blocks only up to the first NPC hit. Test actual collision shapes
  // so aiming over a slab or through a gap in the billboard rail still works.
  function unobstructed(level, eye, hit) {
    return BlockGetter.traverseBlocks(eye, hit, level, function (world, pos) {
      var state = world.getBlockState(pos)
      if (state.isAir()) return null
      var block = world.getBlock(pos)
      if (block.hasTag('forge:glass') || block.hasTag('forge:glass_panes')) return null
      return state.getCollisionShape(world, pos).clip(eye, hit, pos)
    }, function () { return null }) == null
  }

  // Patrol moves NPCs by teleport, so their velocity may be zero. Measure the
  // actual step and allow a small lag only along the path they just walked.
  function trackingBox(box, center, previous, following) {
    var pad = following ? 0.24 : 0.08
    var result = box.inflate(pad, following ? 0.16 : 0.08, pad)
    if (!previous) return result
    var back = previous.subtract(center)
    var step = Math.sqrt(back.lengthSqr())
    if (step < 0.001 || step > maxTrail) return result
    return result.expandTowards(back.scale(Math.min(trailTicks, maxTrail / step)))
  }

  function mark(player, run) {
    var id = String(player.uuid), lock = focus[id]
    var last = samples[id]
    var prior = last && last.tick === ticks - 1 ? last.centers : {}
    var centers = {}
    samples[id] = {tick: ticks, centers: centers}
    var level = player.level
    var eye = player.getEyePosition()
    var look = player.getLookAngle()
    var ray = look.scale(range)
    var end = eye.add(ray)
    var bounds = player.getBoundingBox().expandTowards(ray).inflate(1)
    var target = null, nearest = range * range
    var assist = null, bestOffset = Infinity
    level.getEntitiesWithin(bounds).forEach(function (npc) {
      var tags = npc.getTags()
      if (!tags.contains('gosh.en.owned') || !tags.contains('gosh.enemy') || !npc.isAlive()) return
      var key = String(npc.uuid), box = npc.getBoundingBox()
      var center = box.getCenter()
      centers[key] = center
      var point = box.clip(eye, end)
      if (point.isPresent()) {
        var distance = eye.distanceToSqr(point.get())
        if (distance < nearest && unobstructed(level, eye, point.get())) {
          nearest = distance
          target = npc
        }
        return
      }
      if (target) return
      var following = lock && lock.enemy === key
      if (!trackingBox(box, center, prior[key], following).clip(eye, end).isPresent()) return
      var depth = center.subtract(eye).dot(look)
      if (depth <= 0 || depth > range) return
      var aim = eye.add(look.scale(depth))
      var edge = box.clip(aim, center)
      if (!edge.isPresent() || eye.distanceToSqr(edge.get()) > range * range) return
      var offset = aim.distanceToSqr(edge.get())
      // Check the crosshair and the real body separately at a window frame.
      if ((!assist || (following && !assist.following) ||
          (!!following === assist.following && offset < bestOffset)) &&
          unobstructed(level, eye, aim) && unobstructed(level, eye, edge.get())) {
        assist = {npc: npc, following: !!following}
        bestOffset = offset
      }
    })
    // Only a visible direct hit can override tracking.
    if (!target && assist) target = assist.npc
    // Even a previously marked guard blocks a second mark directly behind it.
    if (!target || target.potionEffects.isActive('minecraft:glowing')) {
      return interrupt(player)
    }
    // Count elapsed game ticks from first contact with the same UUID.
    var enemy = String(target.uuid)
    if (!lock || lock.enemy !== enemy) {
      lock = {enemy: enemy, start: ticks}
      focus[id] = lock
    }
    var elapsed = ticks - lock.start
    if (elapsed < holdTicks) {
      player.displayClientMessage(progress[elapsed], true)
      return
    }
    var context = 'data get storage gosh_protocol:call result.context.'
    var scores = 'gosh.en.scene=3,gosh.en.member=1..,gosh.en.round=' + run(context + 'round') +
      ',gosh.en.epoch=' + run(context + 'clear_epoch') + ',gosh.en.zone=' + run(context + 'zone_epoch')
    // Apply an effect without interrupting the NPC's weapon reload.
    if (run('execute as ' + target.uuid + ' if entity @s[type=tacznpcs:npc,scores={' + scores +
        '}] run effect give @s minecraft:glowing infinite 0 true')) {
      delete focus[id]
      player.displayClientMessage(complete, true)
    } else interrupt(player)
  }

  function update(server, player) {
    var zone = lookout(player)
    if (!zone) return withdraw(player)
    function run(cmd) { return server.runCommandSilent(cmd) }
    // Observe the committed field without starting a wave or disturbing another caller.
    if (run('execute if data storage gosh_protocol:call packet') ||
        run('execute if data storage gosh_protocol:call result')) return interrupt(player)
    try {
      if (!run('execute if data storage gosh_protocol:catalog current.status[{id:"gosh_spawn",state:"active"}]' +
          ' as ' + player.uuid + ' at @s run function gosh_spawn:api/observe_zone') ||
          !run('execute if data storage gosh_protocol:call result{ok:1b,inside:1b,context:{zone:"' + zone + '"}}')) {
        return withdraw(player)
      }
      equip(player, zone)
      if (player.isScoping()) mark(player, run)
    } finally {
      run('data remove storage gosh_protocol:call result')
    }
  }

  ServerEvents.tick(function (event) {
    ticks++
    event.server.getPlayerList().getPlayers().forEach(function (player) {
      if (player.isScoping()) return update(event.server, player)
      delete samples[String(player.uuid)]
      interrupt(player)
      if (ticks % 4 === 0) update(event.server, player)
    })
  })
})()
