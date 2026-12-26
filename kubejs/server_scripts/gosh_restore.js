// TaCZ posts ammoHitBlock from the event constructor, before Forge destroys the block.
// Persistent data belongs to the current save. Dimension and position identify a hit.
var goshGlassKey = 'gosh_glass_v1'
// Only coordinates explicitly requested by a restore survive a temporarily unloaded chunk.
// Fresh hits in the next fight stay in the ordinary damage journal.
var goshGlassRetryKey = 'gosh_glass_restore_v1'
var goshGlassWait = 1
var goshGlassInterval = 1
var goshGlassPending = {}
var goshGlassDirty = false

function goshGlassData(server) {
  return server.persistentData.getCompound(goshGlassKey)
}

function goshGlassKeys(data) {
  var keys = []
  data.getAllKeys().forEach(function(key) { keys.push(String(key)) })
  return keys
}

// A painting is a hanging entity, not a block. Cancel only its direct TaCZ bullet hit
// before the game removes it. Manual removal and item frames keep their own behavior.
TimelessGunEvents.entityHurtByGunPre(function(event) {
  var hit = event.getHurtEntity()
  if (hit && String(hit.type) === 'minecraft:painting') event.cancel()
})

TimelessGunEvents.ammoHitBlock(function(event) {
  var level = event.getLevel()
  var pos = event.getHitResult().getBlockPos()
  var block = level.getBlock(pos)
  var id = String(block.getId())
  if (!block.hasTag('forge:glass') && !block.hasTag('forge:glass_panes')) return
  var key = String(block.getDimension())+' '+block.getX()+' '+block.getY()+' '+block.getZ()
  if (goshGlassPending[key]) return
  var props = []
  block.getProperties().forEach(function(name,value) { props.push(name+'='+value) })
  goshGlassPending[key] = id + (props.length ? '['+props.join(',')+']' : '')
  goshGlassDirty = true
})

function goshGlassLocation(key) {
  var split = key.indexOf(' ')
  return 'execute in '+key.slice(0,split)+' positioned '+key.slice(split+1)+' '
}

function goshGlassEmpty(state) {
  return state.indexOf('waterlogged=true') >= 0 ? 'minecraft:water[level=0]' : 'minecraft:air'
}

// A hit can be cancelled or fail the hardness check. Never record a mere impact.
function goshGlassFlush(server) {
  if (!goshGlassDirty) return
  var data = goshGlassData(server)
  var waiting = server.persistentData.getCompound(goshGlassRetryKey)
  var count = 0
  Object.keys(goshGlassPending).forEach(function(key) {
    var state = goshGlassPending[key]
    var check = goshGlassLocation(key)+'if block ~ ~ ~ '+goshGlassEmpty(state)
    if (server.runCommandSilent(check) > 0) {
      // A builder may have replaced an old pane before this new hit.
      waiting.remove(key)
      data.putString(key,state)
      count++
    }
  })
  if (count) {
    server.persistentData.put(goshGlassKey,data)
    if (waiting.isEmpty()) server.persistentData.remove(goshGlassRetryKey)
    else server.persistentData.put(goshGlassRetryKey,waiting)
    console.info('[GOSH glass] recorded '+count)
  }
  goshGlassPending = {}
  goshGlassDirty = false
}

function goshGlassRestore(server, deferred) {
  var data = goshGlassData(server)
  var waiting = server.persistentData.getCompound(goshGlassRetryKey)
  var keys = goshGlassKeys(deferred ? waiting : data)
  var restored = 0, occupied = 0, pending = 0, failed = 0
  keys.forEach(function(key) {
    var state = String(data.getString(key))
    if (!state) {
      waiting.remove(key)
      return
    }
    var at = goshGlassLocation(key)
    if (server.runCommandSilent(at+'if loaded ~ ~ ~') <= 0) {
      if (!deferred) waiting.putBoolean(key,true)
      pending++
      return
    }
    waiting.remove(key)
    var empty = 'if block ~ ~ ~ '+goshGlassEmpty(state)
    if (server.runCommandSilent(at+empty+' run setblock ~ ~ ~ '+state) > 0) {
      restored++
    } else if (server.runCommandSilent(at+empty) <= 0) {
      // Never replace a builder's edit.
      occupied++
    } else {
      // Keep a failed placement for the next explicit request. Avoid a hot error loop.
      failed++
      console.warn('[GOSH glass] failed '+key+' '+state)
      return
    }
    data.remove(key)
  })
  if (restored || occupied) server.persistentData.put(goshGlassKey,data)
  if (pending) server.persistentData.put(goshGlassRetryKey,waiting)
  else server.persistentData.remove(goshGlassRetryKey)
  // Try promptly on respawn, then back off to once per second for distant chunks.
  goshGlassInterval = deferred ? Math.min(20,goshGlassInterval*2) : 1
  goshGlassWait = pending ? goshGlassInterval : 0
  if (keys.length && (!deferred || restored || occupied || failed)) {
    console.info('[GOSH glass] '+(deferred ? 'deferred' : 'restore')+
      ' restored='+restored+' occupied='+occupied+' waiting='+pending+' failed='+failed)
  }
  return '已恢复 '+restored+' 处，跳过已占用 '+occupied+' 处，等待区块加载 '+pending+' 处。'+
    (failed ? '另有 '+failed+' 处放置失败，记录已保留。' : '')
}

ServerEvents.tick(function(event) {
  if (goshGlassDirty) goshGlassFlush(event.server)
  if (goshGlassWait > 0 && --goshGlassWait === 0) goshGlassRestore(event.server,true)
})
ServerEvents.unloaded(function() {
  goshGlassPending = {}
  goshGlassDirty = false
  goshGlassWait = 1
  goshGlassInterval = 1
})

function goshGlassCommand(ctx,action) {
  var source = ctx.source
  var server = source.getServer()
  function reply(msg) {
    source.sendSystemMessage(Text.of('[玻璃] '+msg))
  }
  goshGlassFlush(server)
  if (action === 'restore') {
    reply(goshGlassRestore(server,false))
    return 1
  }
  var keys = goshGlassKeys(goshGlassData(server))
  if (action === 'status') {
    reply('待恢复 '+keys.length+' 处。')
  } else if (action === 'clear') {
    server.persistentData.remove(goshGlassKey)
    server.persistentData.remove(goshGlassRetryKey)
    goshGlassWait = 0
    reply('已清除 '+keys.length+' 条记录，地图保持原状。')
  }
  return 1
}

ServerEvents.commandRegistry(function(event) {
  var commands = event.commands
  var root = commands.literal('goshrestore').requires(function(source) { return source.hasPermission(2) })
  var actions = ['status','restore','clear']
  actions.forEach(function(action) {
    root.then(commands.literal(action).executes(function(ctx) {
      return goshGlassCommand(ctx,action)
    }))
  })
  event.register(root)
})
