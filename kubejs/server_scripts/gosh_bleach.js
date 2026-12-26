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
const goshBleachActor = '@e[type=tacznpcs:npc,tag=gosh.en.owned,tag=gosh.en.bleach,limit=1]'
let goshBleachWarned = false
let goshBleachClock = 0

// Commands are evaluated at the prospective feet. Never cut through either door
// before Interact opens it. The loading platform is one block above the floor.
function goshBleachClear(leg, x, z) {
  if (leg === 1 && x > 427.69 && x < 429.31) {
    return 'if block 428 1 -32 minecraft:iron_door[open=true] if block 428 2 -32 minecraft:iron_door[open=true]'
  }
  if ((leg === 8 || leg === 10) && x > 410.69 && x < 412.31) {
    return 'if block 411 0 -83 framedblocks:framed_iron_door[open=true] if block 411 1 -83 framedblocks:framed_iron_door[open=true]'
  }
  var floor = 'if block ~ ~-1 ~ #gosh_enemy:patrol_floor '
  if (leg === 1 && x >= 436) floor = ''  // stepping up from the red wool
  if (leg === 1 && x >= 429 && x < 430) floor = 'if block ~ ~-1 ~ minecraft:deepslate_bricks '
  if (leg === 5 && Math.floor(Number(z.toFixed(5))) === -78) floor = 'if block ~ ~-1 ~ minecraft:red_sand '
  return floor + 'if block ~ ~ ~ #gosh_enemy:patrol_clear if block ~ ~1 ~ #gosh_enemy:patrol_clear'
}

function goshBleachStep(server, npc, leg) {
  var goal = goshBleachPath[leg]
  if (!goal) return
  var x = npc.getX(), z = npc.getZ()
  var dx = goal[0] - x, dz = goal[2] - z
  var length = Math.sqrt(dx * dx + dz * dz)
  // Read the effective attribute, including difficulty and Speed V. The route
  // is driven while NoAI is set, so the native navigator cannot redirect it.
  var speed = server.runCommandSilent('attribute ' + goshBleachActor + ' minecraft:generic.movement_speed get 100000') / 100000
  if (speed <= 0) return
  var distance = Math.min(length, speed)
  var yaw = Math.atan2(-dx, dz) * 180 / Math.PI
  var count = Math.max(1, Math.ceil(distance / 0.5))
  for (var i = 1; i <= count; i++) {
    var portion = length === 0 ? 1 : distance * i / count / length
    var nx = x + dx * portion, nz = z + dz * portion
    var y = leg === 1 && nx > 427.69 ? 1 : goal[1]
    var pos = nx.toFixed(5) + ' ' + y + ' ' + nz.toFixed(5)
    var ok = server.runCommandSilent('execute as ' + goshBleachActor + ' at @s positioned ' + pos +
      ' if loaded ~ ~ ~ ' + goshBleachClear(leg, nx, nz) + ' run tp @s ~ ~ ~ ' + yaw.toFixed(2) + ' 0')
    if (!(ok > 0)) return
  }
  if (distance >= length) server.runCommandSilent('scoreboard players add ' + goshBleachActor + ' gosh.en.leg 1')
}

function goshBleachHunt(npc, player) {
  if (npc.isNoAi()) return
  if (npc.distanceToSqr(player) <= 64 && npc.hasLineOfSight(player)) {
    if (npc.getTarget() != player) npc.setTarget(player)
    return
  }
  // Once the player moves through the breach, follow instead of stopping at C4.
  if (npc.getTarget() && npc.getTarget().isPlayer()) npc.setTarget(null)
  npc.getNavigation().moveTo(player.getX(), player.getY(), player.getZ(), 1.0)
}

ServerEvents.tick(function(event) {
  var server = event.server
  goshBleachClock++
  if (!(server.runCommandSilent('execute if entity ' + goshBleachActor) > 0)) return
  // A forked "execute as" reports the number of successes, not the step value.
  var leg = server.runCommandSilent('scoreboard players get ' + goshBleachActor + ' gosh.en.leg')
  if (!(leg >= 1 && leg <= 13) || leg === 9 || (leg === 13 && goshBleachClock % 5 !== 0)) return
  var level = server.overworld()
  var target = null
  level.getPlayers().forEach(function(player) {
    if (player.isAlive() && !player.isCreative() && !player.isSpectator()) target = player
  })
  level.getEntitiesWithin(AABB.of(343, -4, -137, 451, 22, 45)).forEach(function(npc) {
    var tags = npc.getTags()
    if (!tags.contains('gosh.en.bleach') || !tags.contains('gosh.en.owned') || !npc.isAlive()) return
    try {
      if (leg === 13) {
        if (target && tags.contains('gosh.en.hunting')) goshBleachHunt(npc, target)
        return
      }
      if (leg >= 11 && target && npc.distanceToSqr(target) <= 64 && npc.hasLineOfSight(target)) {
        server.runCommandSilent('scoreboard players set ' + goshBleachActor + ' gosh.en.leg 13')
        return
      }
      goshBleachStep(server, npc, leg)
    } catch (err) {
      if (!goshBleachWarned) console.error('[GOSH] RS-09 movement failed: ' + err)
      goshBleachWarned = true
    }
  })
})
