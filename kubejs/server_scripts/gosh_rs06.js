// KubeJS 6, Forge 1.20.1. The billboard has one guard. Keep combat AI under Enemy's control.
// Use vanilla selectors so a NoAI NPC can patrol even if movement_speed is zero.
const rs06Area = '@e[type=tacznpcs:npc,x=0,y=-4,z=-385,dx=22,dy=29,dz=22,limit=1,tag='
const rs06Real = rs06Area + 'gosh.en.spider,tag=gosh.en.owned]'
// Stay behind the thin east-west rail, at the same depth while patrolling and aiming.
const rs06Lane = ' 14 -374.9'
let rs06Track = null
let rs06Sleep = 0
// Keep the previous radius while the shared call channel is in use.
let rs06Radius = 128

// TacZ uses NearestAttackableTargetGoal<LivingEntity>, whose vertical search
// expands the mob box only by 4. Keep the actual aiming/firing in TacZ.
function rs06Acquire(server, who, clearOnly) {
  var level = server.overworld()
  var guard = null
  level.getEntitiesWithin(AABB.of(0, -4, -385, 23, 25, -363)).forEach(function(entity) {
    if (entity.getTags().contains('gosh.en.spider') && entity.getTags().contains('gosh.en.owned') && entity.isAlive()) guard = entity
  })
  if (!guard) return 'missing'
  var best = null
  var reason = 'out-of-range'
  if (!clearOnly) {
    if (server.runCommandSilent('execute unless data storage gosh_protocol:call packet unless data storage gosh_protocol:call result run function gosh_enemy:api/route_sight') > 0) {
      try {
        var radius = server.runCommandSilent('data get storage gosh_protocol:call result.billboard')
        if (radius > 0) rs06Radius = radius
      } finally {
        server.runCommandSilent('data remove storage gosh_protocol:call result')
      }
    }
    var limit = rs06Radius * rs06Radius
    level.getPlayers().forEach(function(player) {
      if (!player.isAlive() || player.isCreative() || player.isSpectator()) return
      var d = guard.distanceToSqr(player)
      if (d > limit) return
      if (!guard.hasLineOfSight(player)) {
        reason = 'blocked'
        return
      }
      best = player
      limit = d
    })
  }
  if (guard.getTarget() != best) guard.setTarget(best)
  return best ? 'visible' : reason
}

function rs06Tick(server) {
  if (rs06Sleep > 0) { rs06Sleep--; return }
  var run = command => server.runCommandSilent(command)
  var who = rs06Real
  if (!run('execute if entity ' + who)) {
    rs06Track = null
    rs06Sleep = 9
    return
  }
  var readX = () => run('data get entity ' + who + ' Pos[0] 100')
  var member = run('scoreboard players get ' + who + ' gosh.en.member')
  if (!rs06Track || member !== rs06Track.member) {
    var x = Math.max(650, Math.min(1450, readX()))
    rs06Track = {member:member, x:x, dir:x >= 1050 ? -1 : 1, pause:0, ticks:0, blocked:false}
    console.info('[RS06] acquired x=' + x/100)
  }
  var s = rs06Track
  var patrol = run('execute if data entity ' + who + ' {NoAI:1b}') > 0
  if (!patrol) {
    // Stay on the solid deck, close enough to aim over the one-block rail.
    var lane = s.x/100 + rs06Lane
    run('execute as ' + who + ' positioned ' + lane + ' unless entity @s[distance=..0.18] if block ~ ~-1 ~ #gosh_enemy:patrol_floor if block ~ ~ ~ #gosh_enemy:patrol_clear if block ~ ~1 ~ #gosh_enemy:patrol_clear run tp @s ~ ~ ~')
    s.combat = (s.combat || 0) + 1
    if (s.combat === 1 || s.combat % 4 === 0) s.sight = rs06Acquire(server, who, false)
    if (s.combat === 1 || s.combat === 20 || s.combat % 60 === 0) {
      var target = run('execute as ' + who + ' on target if entity @s[type=minecraft:player]')
      var ammo = run('data get entity ' + who + ' HandItems[0].tag.GunCurrentAmmoCount')
      var chamber = run('data get entity ' + who + ' HandItems[0].tag.HasBulletInBarrel')
      var height = run('data get entity ' + who + ' Pos[1] 100')
      console.info('[RS06] combat tick=' + s.combat + ' y=' + height/100 + ' sight=' + s.sight + ' target=' + target + ' ammo=' + ammo + ' chamber=' + chamber)
    }
    return
  }
  if (s.combat) rs06Acquire(server, who, true)
  s.combat = 0
  var walk = patrol && s.pause === 0
  var next = walk ? Math.max(650, Math.min(1450, s.x + 10*s.dir)) : s.x
  // Strafe facing the station (-Z) in both directions, including pauses.
  var dest = next/100 + rs06Lane
  // Check support and both clearance blocks before every step. Never chase over the rail.
  var moved = run('execute as ' + who + ' positioned ' + dest +
    ' if block ~ ~-1 ~ #gosh_enemy:patrol_floor if block ~ ~ ~ #gosh_enemy:patrol_clear if block ~ ~1 ~ #gosh_enemy:patrol_clear run tp @s ~ ~ ~ 180 0')
  if (!moved) {
    if (!s.blocked) console.warn('[RS06] unsafe or unavailable destination ' + dest)
    s.blocked = true
    s.dir *= -1
    s.pause = 10
    return
  }
  s.blocked = false
  s.x = next
  if (walk && (next === 650 || next === 1450)) {
    s.dir *= -1
    s.pause = next === 650 ? 40 : 60
  } else if (patrol && s.pause > 0) s.pause--
  if (++s.ticks === 20 || s.ticks === 80 || s.ticks % 600 === 0) {
    console.info('[RS06] patrol=' + patrol + ' actualX=' + readX()/100 + ' targetX=' + next/100)
  }
}

ServerEvents.tick(event => rs06Tick(event.server))
