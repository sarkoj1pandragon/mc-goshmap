// TaCZ posts ammoHitBlock from the event constructor, before Forge destroys the block.
// Keep the trial isolated from the other worlds in this Minecraft instance.
var goshGlassWorld = 'Gosh_RS06'
var goshGlassKey = 'gosh_glass_v1'
var goshGlassPending = {}
var goshGlassDirty = false

function goshGlassEnabled(server) {
  return String(server.getWorldData().getLevelName()) === goshGlassWorld
}

function goshGlassData(server) {
  return server.persistentData.getCompound(goshGlassKey)
}

function goshGlassKeys(data) {
  var keys = []
  data.getAllKeys().forEach(function(key) { keys.push(String(key)) })
  return keys
}

TimelessGunEvents.ammoHitBlock(function(event) {
  var level = event.getLevel()
  var pos = event.getHitResult().getBlockPos()
  var block = level.getBlock(pos)
  var id = String(block.getId())
  if (!block.hasTag('forge:glass') && !block.hasTag('forge:glass_panes')) return
  if (!goshGlassEnabled(level.getServer())) return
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
  var count = 0
  Object.keys(goshGlassPending).forEach(function(key) {
    var state = goshGlassPending[key]
    var check = goshGlassLocation(key)+'if block ~ ~ ~ '+goshGlassEmpty(state)
    if (server.runCommandSilent(check) > 0) {
      data.putString(key,state)
      count++
    }
  })
  if (count) {
    server.persistentData.put(goshGlassKey,data)
    console.info('[GOSH glass] recorded '+count)
  }
  goshGlassPending = {}
  goshGlassDirty = false
}

ServerEvents.tick(function(event) {
  if (goshGlassDirty) goshGlassFlush(event.server)
})
ServerEvents.unloaded(function() {
  goshGlassPending = {}
  goshGlassDirty = false
})

function goshGlassCommand(ctx,action) {
  var source = ctx.source
  var server = source.getServer()
  function reply(msg) {
    source.sendSystemMessage(Text.of('[玻璃] '+msg))
  }
  if (!goshGlassEnabled(server)) {
    reply('仅在 '+goshGlassWorld+' 测试存档启用。')
    return 0
  }
  goshGlassFlush(server)
  var data = goshGlassData(server)
  var keys = goshGlassKeys(data)
  if (action === 'status') {
    reply('待恢复 '+keys.length+' 处。')
  } else if (action === 'clear') {
    server.persistentData.remove(goshGlassKey)
    reply('已清除 '+keys.length+' 条记录，地图保持原状。')
  } else {
    var restored = 0, occupied = 0, pending = 0
    keys.forEach(function(key) {
      var state = String(data.getString(key))
      var at = goshGlassLocation(key)
      if (server.runCommandSilent(at+'if loaded ~ ~ ~') <= 0) {
        pending++
        return
      }
      var empty = 'if block ~ ~ ~ '+goshGlassEmpty(state)
      if (server.runCommandSilent(at+empty+' run setblock ~ ~ ~ '+state) > 0) {
        restored++
      } else if (server.runCommandSilent(at+empty) <= 0) {
        // Retire edits so a later restore cannot undo a builder's change.
        occupied++
      } else {
        pending++
        console.warn('[GOSH glass] failed '+key+' '+state)
        return
      }
      data.remove(key)
    })
    server.persistentData.put(goshGlassKey,data)
    reply('已恢复 '+restored+' 处，跳过已占用 '+occupied+' 处，待重试 '+pending+' 处。')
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
