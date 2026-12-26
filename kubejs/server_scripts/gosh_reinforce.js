// Server-side only. Enemy grants this tag after checking the current zone, round and post.
// No entity references or alarm coordinates persist between updates.
const goshWaveCheck = 'execute if entity @e[type=tacznpcs:npc,tag=gosh.en.owned,tag=gosh.en.wave,tag=gosh.en.pursue,limit=1]'
let goshWaveTicks = 0
let goshWaveWarned = false

function goshWaveFollow(npc, players) {
  // Read the actual spawn attribute so role overrides and /tune/follow are respected.
  var radius = npc.getAttributeBaseValue('minecraft:generic.follow_range')
  var distance = radius * radius
  var best = null
  players.forEach(function(player) {
    if (!player.isAlive() || player.isCreative() || player.isSpectator()) return
    var d = npc.distanceToSqr(player)
    if (d <= distance) {
      distance = d
      best = player
    }
  })

  var target = npc.getTarget()
  var navigation = npc.getNavigation()
  var visible = best !== null && npc.hasLineOfSight(best)
  if (visible) {
    if (target != best) npc.setTarget(best)
    // Leave close-range movement, aiming and reload avoidance to TacZ.
    if (distance <= 24 * 24) return
  } else if (target && target.isPlayer()) {
    npc.setTarget(null)
  }

  if (!best) {
    if (!navigation.isDone()) navigation.stop()
    return
  }
  // Seek the player's current position even behind cover. PathNavigation handles
  // obstacles and reuses an unfinished path when its destination hasn't changed.
  navigation.moveTo(best.getX(), best.getY(), best.getZ(), 1.0)
}

ServerEvents.tick(function(event) {
  if (++goshWaveTicks < 5) return
  goshWaveTicks = 0
  var server = event.server
  if (server.runCommandSilent(goshWaveCheck) <= 0) return
  var level = server.overworld()
  var players = level.getPlayers()
  level.getAllEntities().forEach(function(npc) {
    var tags = npc.getTags()
    if (!tags.contains('gosh.en.pursue') || !tags.contains('gosh.en.wave') ||
        !tags.contains('gosh.en.owned') || tags.contains('gosh.en.hold') || !npc.isAlive()) return
    try {
      if (!npc.isNoAi()) goshWaveFollow(npc, players)
    } catch (err) {
      if (!goshWaveWarned) console.error('[GOSH] Reinforcement navigation failed: ' + err)
      goshWaveWarned = true
    }
  })
})
