// Scene 1 fixed routes. Spider remains in gosh_rs06.js (road gate and preview).
// id, spawn feet, signed horizontal displacement. One actor per slot.
var goshRoutes = [
  ["s1a_smoke_w",-27.5,0,-404.5,9,0],
  ["s1a_smoke_e",26.5,0,-405.5,-7,0],
  ["s1a_coyote",0.5,0,-417.5,0,-7],
  ["s1a_rye",-22.5,0,-435.5,0,-9],
  ["s1a_double",18.5,1,-433.5,0,-3],
  ["s1a_static_w",-17.5,7,-428.5,12,0],
  ["s1a_static_e",18.5,7,-428.5,-12,0],
  ["s1a_yard2_w",-35.5,0,-471.5,0,-10],
  ["s1a_yard2_high",32.5,6,-471.5,0,-4],
  ["s1a_yard2_gate",0.5,0,-498.5,-8,0],
  ["s1b_cellar",7.5,-8,-502.5,-4,0],
  ["s1b_sort_floor",10.5,-11,-467.5,-9,0],
  ["s1b_sort_catwalk",-12.5,-8,-474.5,0,8],
  ["trade_white",12.5,-12,-443.5,-4,0],
  ["trade_cuff",-11.5,-12,-443.5,4,0]
]
var goshRouteState = {}
var goshRouteClock = 0
var goshRouteErrors = {}
// Compatibility defaults for worlds with the older Enemy pack. Share a single
// synchronous query across routes and leave other callers' packets untouched.
var goshRouteSight = {patrol:8, radio:32, next:0}
function goshRefreshRouteSight(server) {
  if (goshRouteClock < goshRouteSight.next) return
  goshRouteSight.next = goshRouteClock + 4
  if (!(server.runCommandSilent('execute unless data storage gosh_protocol:call packet unless data storage gosh_protocol:call result run function gosh_enemy:api/route_sight') > 0)) return
  try {
    var patrol = server.runCommandSilent('data get storage gosh_protocol:call result.patrol')
    var radio = server.runCommandSilent('data get storage gosh_protocol:call result.radio')
    if (patrol > 0 && radio > 0) {
      goshRouteSight.patrol = patrol
      goshRouteSight.radio = radio
    }
  } finally {
    server.runCommandSilent('data remove storage gosh_protocol:call result')
  }
}

// Loop around both shelf aisles. Keep the original spawn as the last corner.
var goshShopLoop = [[18.5,-433.5],[18.5,-436.5],[-17.5,-436.5],[-17.5,-429.5],[19.5,-429.5],[19.5,-433.5]]

function goshShopSegment(i) {
  var a = goshShopLoop[i], b = goshShopLoop[(i+1)%goshShopLoop.length]
  return ['s1a_double',a[0],1,a[1],b[0]-a[0],b[1]-a[1]]
}

function goshShopResume(server,who) {
  var x = server.runCommandSilent('data get entity '+who+' Pos[0] 100')/100
  var z = server.runCommandSilent('data get entity '+who+' Pos[2] 100')/100
  var nearest = Infinity, segment = 0
  for (var i=0; i<goshShopLoop.length; i++) {
    var r = goshShopSegment(i)
    var t = Math.max(0,Math.min(1, r[4] ? (x-r[1])/r[4] : (z-r[3])/r[5]))
    var dx = x-r[1]-t*r[4], dz = z-r[3]-t*r[5]
    if (dx*dx+dz*dz < nearest) { nearest=dx*dx+dz*dz; segment=i }
  }
  return segment
}

function goshRouteStep(server, r, index, npc) {
  var id = r[0]
  var key = 'gosh.path.' + id
  var who = '@e[type=tacznpcs:npc,tag=gosh.en.owned,tag=' + key + ',limit=1]'
  var st = goshRouteState[id]
  var fresh = !st || st.last !== goshRouteClock - 1
  var loop = id === 's1a_double'
  var segment = loop ? (fresh ? goshShopResume(server,who) : st.segment) : 0
  if (loop) r = goshShopSegment(segment)
  var len = Math.abs(r[4] || r[5]) * 10
  // A point owns one member. Drop the old state after a despawn or chunk unload.
  if (fresh) {
    // Resume at the nearest step on reload, not always the spawn point.
    var axis = r[4] ? 0 : 2
    var coord = server.runCommandSilent('data get entity '+who+' Pos['+axis+'] 100') / 100
    var along = (coord-r[axis+1]) * ((r[4] || r[5]) > 0 ? 1 : -1)
    var start = Math.max(0, Math.min(len, Math.round(along*10)))
    st = {step:start, dir:start===len ? -1 : 1, wait:index*3%23, fighting:false}
    st.segment = segment
    if (loop && start===len) {
      st.segment=(segment+1)%goshShopLoop.length
      st.step=0
      st.dir=1
      r=goshShopSegment(st.segment)
      len=Math.abs(r[4] || r[5])*10
    }
    goshRouteState[id] = st
  }
  st.last = goshRouteClock
  var elevated = id.indexOf('s1a_static_') === 0 || id === 's1a_yard2_high' || id === 's1b_sort_catwalk'
  var tags = npc.getTags()
  var fighting = !tags.contains('gosh.en.walk')
  if (!st.checked || fighting !== st.fighting || (goshRouteClock+index) % 4 === 0) {
    // Enemy opens the AI gate for sight, retaliation or alert. Handle height gaps here.
    var best = null
    goshRefreshRouteSight(server)
    var radius = tags.contains('gosh.en.static') ? goshRouteSight.radio : goshRouteSight.patrol
    var limit = radius * radius
    server.overworld().getPlayers().forEach(function(player) {
      if (!player.isAlive() || player.isCreative() || player.isSpectator()) return
      var dist = npc.distanceToSqr(player)
      if (dist <= limit && npc.hasLineOfSight(player)) { best=player; limit=dist }
    })
    // Native collision shapes distinguish a roof slab from a full block.
    var seen = best !== null
    if (seen !== tags.contains('gosh.en.visible')) {
      server.runCommandSilent('tag '+who+(seen ? ' add ' : ' remove ')+'gosh.en.visible')
    }
    st.checked = true
    if (fighting && best && npc.getTarget() != best) npc.setTarget(best)
    if (fighting && (!st.fighting || !st.logged || goshRouteClock-st.logged>=100)) {
      st.logged = goshRouteClock
      var ammo = server.runCommandSilent('data get entity '+who+' HandItems[0].tag.GunCurrentAmmoCount')
      var detail = ''
      try {
        var goal = npc.fireAtNearestTargetGoal
        if (goal) detail=' state='+goal.gunState+' result='+goal.lastResult+' delay='+goal.attackDelay+' sight='+goal.seeTime+' bolt='+npc.getSynIsBolting()
      } catch (e) { detail=' gunInfo='+e }
      console.info('[GOSH] '+id+' visible='+seen+' target='+(npc.getTarget()!=null)+' ammo='+ammo+detail)
    }
  }
  if (!fighting && st.fighting && npc.getTarget()) npc.setTarget(null)
  st.fighting = fighting
  if (fighting && !elevated) return
  var moving = !fighting && st.wait === 0
  var step = st.step + (moving ? st.dir : 0)
  var x = Math.round((r[1]+r[4]*step/len)*10)/10
  var z = Math.round((r[3]+r[5]*step/len)*10)/10
  var y = r[2] + (id.indexOf('trade_') === 0 ? 0.0625 : 0)
  var yaw = moving ? (r[4] ? (r[4]*st.dir>0 ? -90 : 90) : (r[5]*st.dir>0 ? 0 : 180)) : 0
  // "positioned" centers integer X/Z on the block. Keep the decimal even at
  // whole coordinates so a 0.1-block step never jumps ahead by half a block.
  var pos = x.toFixed(1)+' '+y+' '+z.toFixed(1)
  var ok = server.runCommandSilent('execute as '+who+' positioned '+pos+
    (fighting ? ' unless entity @s[distance=..0.2]' : '')+
    ' if block ~ ~-1 ~ #gosh_enemy:patrol_floor unless block ~ ~-1 ~ minecraft:iron_trapdoor[open=true]'+
    ' if block ~ ~ ~ #gosh_enemy:patrol_clear if block ~ ~1 ~ #gosh_enemy:patrol_clear run tp @s ~ ~ ~'+
    (fighting ? '' : ' '+yaw+' 0'))
  if (fighting) return
  if (!ok) {
    if (!st.blocked) console.warn('[GOSH] blocked '+id+' at '+pos)
    st.blocked=true
    if (moving && st.step>0 && st.step<len) st.dir *= -1
    st.wait = st.wait>0 ? st.wait-1 : 20
    return
  }
  st.blocked=false
  st.step=step
  if (moving && (step===0 || step===len)) {
    st.dir *= -1
    st.wait = 25 + (index*7 + (step===0 ? 11 : 0))%30
    if (loop && step===len) {
      st.segment=(segment+1)%goshShopLoop.length
      st.step=0
      st.dir=1
      st.wait=6
    }
    if (!st.reported) {
      console.info('[GOSH] '+id+' reached '+pos)
      st.reported=true
    }
  } else if (st.wait>0) st.wait--
}

ServerEvents.tick(function(event) {
  goshRouteClock++
  var server = event.server
  var nearby = server.overworld().getEntitiesWithin(AABB.of(-73,-16,-531,74,30,-354))
  nearby.forEach(function(npc) {
    var tags = npc.getTags()
    if (!tags.contains('gosh.en.patrol') || !tags.contains('gosh.en.owned') || tags.contains('gosh.en.spider') || !npc.isAlive()) return
    for (var i=0; i<goshRoutes.length; i++) {
      if (tags.contains('gosh.path.' + goshRoutes[i][0])) {
        var route = goshRoutes[i]
        try {
          goshRouteStep(server,route,i,npc)
        } catch (err) {
          if (!goshRouteErrors[route[0]]) console.error('[GOSH] '+route[0]+' '+err)
          goshRouteErrors[route[0]] = true
        }
        return
      }
    }
  })
})
