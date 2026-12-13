// Forge 1.20.1 / KubeJS Rhino uses Mojang member names.
// Use function-local var for the repeatedly invoked Rhino event callback.
;(function () {
  var skyRenderer = Java.loadClass('net.minecraft.client.renderer.GameRenderer')
  var skyMinecraft = Java.loadClass('net.minecraft.client.Minecraft')
  var skyConnected = false
  var skyFailed = false

  ClientEvents.tick(function () {
    if (skyFailed) return
    try {
      var skyWorld = skyMinecraft.getInstance().level
      if (!skyWorld) return
      var skyProgram = skyRenderer.getPositionShader()
      if (!skyProgram) return
      var skyDayUniform = skyProgram.getUniform('GoshDay')
      if (!skyDayUniform) return
      var skyDay = Number(skyWorld.getDayTime())
      var skyPhase = ((skyDay % 24000) + 24000) % 24000
      skyDayUniform.set(skyPhase)
      if (!skyConnected) {
        skyConnected = true
        console.info('[gosh_sky] DayTime connected: ' + skyPhase)
      }
    } catch (error) {
      skyFailed = true
      console.warn('[gosh_sky] Falling back to sky brightness. ' + error)
    }
  })
})()
