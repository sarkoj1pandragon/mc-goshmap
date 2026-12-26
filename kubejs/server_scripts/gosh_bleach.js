// RS-09 is a single chapter actor. Enemy owns the visit, step and combat state.
// Step 9 is the closed room. Step 10 is granted only after a successful breach.
const goshBleachPath = [
  null,
  [427.5, 0, -31.5], [424.5, 0, -31.5], [424.5, 0, -74.5],
  [400.5, 0, -74.5], [400.5, 0, -80.5], [409.5, 0, -80.5],
  [409.5, 0, -82.5], [413.5, 0, -82.5],
  null,
  [409.5, 0, -82.5], [409.5, 0, -80.5], [402.5, 0, -80.5]
]
const goshBleachDoorId = 'framedblocks:framed_iron_door'
let goshBleachWarned = false
let goshBleachClock = 0
let goshBleachBlocked = 0
let goshBleachExit = null

// Change only the two existing states. Flag 18 sends the client update without
// neighbor shape propagation. Neither redstone nor DoorBlock's sound is needed.
function goshBleachDoor(level, player) {
  var tags = player.getTags()
  var open = tags.contains('gosh.it.secret_open')
  if (!open && !tags.contains('gosh.it.secret_shut')) return
  var lower = level.getBlock(411, 0, -83)
  if (!level.hasChunkAt(lower.getPos())) return
  var upper = level.getBlock(411, 1, -83)
  var floor = level.getBlock(411, -1, -83)
  if (String(lower.getId()) !== goshBleachDoorId || String(upper.getId()) !== goshBleachDoorId) return
  var bottom = lower.getProperties(), top = upper.getProperties()
  if (String(bottom.get('half')) !== 'lower' || String(top.get('half')) !== 'upper') return
  // Upgrade a door left powered by the previous pack, without a close/open pulse.
  if (String(floor.getId()) === 'minecraft:redstone_block') floor.set('minecraft:polished_deepslate', {}, 18)
  if (String(floor.getId()) !== 'minecraft:polished_deepslate') return
  function apply(half, props) {
    if (String(props.get('open')) === String(open) && String(props.get('powered')) === 'false') return
    props.put('powered', 'false')
    props.put('open', String(open))
    half.set(goshBleachDoorId, props, 18)
  }
  apply(lower, bottom)
  apply(upper, top)
  player.removeTag(open ? 'gosh.it.secret_open' : 'gosh.it.secret_shut')
}

function goshBleachOpen(block, id) {
  return String(block.getId()) === id && String(block.getProperties().get('open')) === 'true'
}

// Check the actual feet and head at every half-block step, including the two
// halves of each door. Never advance a waypoint through a closed door.
function goshBleachClear(level, leg, x, y, z) {
  var bx = Math.floor(x), bz = Math.floor(z)
  var feet = level.getBlock(bx, y, bz)
  if (!level.hasChunkAt(feet.getPos())) return false
  if (leg === 1 && x > 427.69 && x < 429.31) {
    return goshBleachOpen(level.getBlock(428, 1, -32), 'minecraft:iron_door') &&
      goshBleachOpen(level.getBlock(428, 2, -32), 'minecraft:iron_door')
  }
  if ((leg === 8 || leg === 10) && x > 410.69 && x < 412.31) {
    return goshBleachOpen(level.getBlock(411, 0, -83), goshBleachDoorId) &&
      goshBleachOpen(level.getBlock(411, 1, -83), goshBleachDoorId)
  }
  var floor = level.getBlock(bx, y - 1, bz)
  var valid = floor.hasTag('gosh_enemy:patrol_floor') ||
    (leg === 1 && (x >= 436 || (bx === 429 && String(floor.getId()) === 'minecraft:deepslate_bricks'))) ||
    (leg === 5 && bz === -78 && String(floor.getId()) === 'minecraft:red_sand')
  return valid && feet.hasTag('gosh_enemy:patrol_clear') &&
    level.getBlock(bx, y + 1, bz).hasTag('gosh_enemy:patrol_clear')
}

function goshBleachStep(level, npc, score, leg, aiming) {
  var goal = goshBleachPath[leg]
  if (!goal) return
  var x = npc.getX(), z = npc.getZ()
  var dx = goal[0] - x, dz = goal[2] - z
  var length = Math.sqrt(dx * dx + dz * dz)
  // Speed V is for infiltration only. After the breach, AI can already move
  // the actor, so only cover the remaining distance for this tick.
  var speed = leg < 9 ? npc.getAttributeTotalValue('minecraft:generic.movement_speed') : 0
  if (!(speed > 0)) speed = npc.getAttributeBaseValue('minecraft:generic.movement_speed')
  if (!(speed > 0)) throw new Error('Missing movement speed at leg ' + leg)
  if (leg >= 10) {
    var last = goshBleachExit
    if (last && last.tick === goshBleachClock - 1 && last.id === String(npc.uuid) && last.leg === leg) {
      speed = Math.max(0, speed - Math.max(0, last.remaining - length))
    }
    goshBleachExit = {tick: goshBleachClock, id: String(npc.uuid), leg: leg, remaining: length}
    if (length > 0 && speed === 0) return
  }
  var distance = Math.min(length, speed)
  var yaw = Math.atan2(-dx, dz) * 180 / Math.PI
  var count = Math.max(1, Math.ceil(distance / 0.5))
  for (var i = 1; i <= count; i++) {
    var portion = length === 0 ? 1 : distance * i / count / length
    var nx = x + dx * portion, nz = z + dz * portion
    var y = leg === 1 && nx > 427.69 ? 1 : goal[1]
    if (!goshBleachClear(level, leg, nx, y, nz)) {
      if (++goshBleachBlocked === 40) console.warn('[GOSH] RS-09 blocked at leg ' + leg + ' near ' + nx + ' ' + y + ' ' + nz)
      return
    }
    // Move the entity that owns this score, without dispatching a second selector.
    if (aiming) npc.setPosition(nx, y, nz)
    else npc.setPositionAndRotation(nx, y, nz, yaw, 0)
    if (leg >= 10) goshBleachExit.remaining = length - distance * i / count
    goshBleachBlocked = 0
  }
  if (distance >= length) score.setScore(leg + 1)
}

function goshBleachTick(level, npc, player) {
  var board = level.getScoreboard()
  var objective = board.getObjective('gosh.en.leg')
  if (!objective) return
  // Non-player scores use the UUID string. TaCZ's AutoGunOperator exposes
  // uuid to this KubeJS build, but not getScoreboardName().
  var score = board.getOrCreatePlayerScore(String(npc.uuid), objective)
  var leg = Number(score.getScore())
  if (leg < 1 || leg > 13 || leg === 9) return
  if (leg < 9) {
    goshBleachStep(level, npc, score, leg, false)
    return
  }
  // Enemy restores AI on the breach. Allow return fire even before crossing
  // the threshold, but keep leg 10 (and its door request) until fully outside.
  if (npc.isNoAi() || !npc.getTags().contains('gosh.en.hunting')) return
  if (leg === 13 && goshBleachClock % 5 !== 0) return
  var seen = player && npc.distanceToSqr(player) <= 64 && npc.hasLineOfSight(player)
  if (seen) {
    if (npc.getTarget() != player) npc.setTarget(player)
    // If the player rushed inside, fight there instead of shutting them in.
    if (leg === 10 && player.getX() >= 411) return
    if (leg >= 11) {
      if (leg !== 13) score.setScore(13)
      return
    }
  } else if (npc.getTarget() && npc.getTarget().isPlayer()) {
    npc.setTarget(null)
  }
  if (leg === 13) {
    if (player) npc.getNavigation().moveTo(player.getX(), player.getY(), player.getZ(), 1.0)
    return
  }
  npc.getNavigation().stop()
  goshBleachStep(level, npc, score, leg, seen)
}

ServerEvents.tick(function(event) {
  var level = event.server.overworld()
  var target = null
  goshBleachClock++
  try {
    level.getPlayers().forEach(function(player) {
      // Closures still need to run after a kill, restart or scene change.
      goshBleachDoor(level, player)
      if (player.isAlive() && !player.isCreative() && !player.isSpectator()) target = player
    })
    level.getEntitiesWithin(AABB.of(343, -4, -137, 451, 22, 45)).forEach(function(npc) {
      var tags = npc.getTags()
      if (tags.contains('gosh.en.bleach') && tags.contains('gosh.en.owned') && npc.isAlive()) {
        goshBleachTick(level, npc, target)
      }
    })
  } catch (err) {
    if (!goshBleachWarned) console.error('[GOSH] RS-09 movement failed: ' + err)
    goshBleachWarned = true
  }
})
