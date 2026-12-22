// 只给有函数权限的玩家提供快捷命令。目标函数均为固定白名单。
ServerEvents.commandRegistry(function (event) {
  var commands = event.commands
  function call(path) {
    return function (ctx) {
      var player = ctx.source.player
      if (!player) return 0
      var username = String(player.username)
      if (!/^[A-Za-z0-9_]{1,16}$/.test(username)) return 0
      return ctx.source.getServer().runCommandSilent(
        'execute as ' + username + ' at @s run function ' + path
      )
    }
  }
  var panel = call('gosh_chapter:api/panel')
  var root = commands.literal('goshchapter').requires(function (source) {
    return source.hasPermission(2)
  }).executes(panel)
  var jump = commands.literal('goto')
  ;[0, 10, 15, 20, 30, 40, 50].forEach(function (stage) {
    jump.then(commands.literal(String(stage)).executes(call('gosh_chapter:api/live/goto_' + stage)))
  })
  root.then(jump)
  root.then(commands.literal('status').executes(panel))
  root.then(commands.literal('retry').executes(call('gosh_chapter:api/live/retry')))
  root.then(commands.literal('restart').executes(call('gosh_spawn:api/restart')))
  event.register(root)
})
