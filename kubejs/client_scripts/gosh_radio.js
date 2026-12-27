// Forge 1.20.1 / KubeJS 2001.6.5. All coordinates are GUI pixels before scaling.
;(function () {
  var MC = Java.loadClass('net.minecraft.client.Minecraft')
  var Id = Java.loadClass('net.minecraft.resources.ResourceLocation')
  var Sound = Java.loadClass('net.minecraft.sounds.SoundEvent')
  var Source = Java.loadClass('net.minecraft.sounds.SoundSource')
  var Simple = Java.loadClass('net.minecraft.client.resources.sounds.SimpleSoundInstance')
  var names = ['线人', '响尾蛇', '南方联合', '铁锈环']
  var colors = [0xffbd58, 0xff7466, 0xc3a2ff, 0x74ceff]
  // A local TV in room 204, separate from the four radio frequencies.
  var tvBadge = [6,1,2,2,8,3,2,2,10,5,3,2,13,3,2,2,15,1,2,2,
    1,7,22,2,1,9,2,10,21,9,2,10,1,19,22,2,5,21,3,2,16,21,3,2,
    16,9,1,10,18,11,2,2,18,15,2,2,5,11,5,1,5,12,1,3]
  // The four 24x24 prototype badges, each stored as solid x,y,width,height runs.
  var badges = [
    [18,0,2,2,5,1,2,9,20,1,1,3,14,2,2,2,19,2,1,1,21,2,1,7,16,3,1,4,15,4,1,1,17,4,1,3,22,4,1,5,4,6,1,17,7,6,1,4,11,6,3,4,3,8,1,14,8,8,3,2,14,8,2,14,1,10,1,4,7,11,4,2,5,14,9,2,5,16,1,7,13,16,1,7,6,17,7,2,6,20,7,3,14,22,1,1],
    [8,2,8,6,5,3,3,3,16,3,3,3,2,4,3,6,19,4,3,6,7,6,1,1,16,6,1,1,10,8,4,4,5,9,2,4,17,9,2,4,4,10,1,3,7,10,2,5,15,10,2,5,19,10,1,3,9,11,1,8,14,11,1,8,11,12,2,4,6,13,1,2,17,13,1,2,10,14,1,5,13,14,1,5,8,15,1,2,15,15,1,2,11,18,2,5,10,21,1,3,13,21,1,3,9,22,1,2,14,22,1,2],
    [5,2,14,2,3,4,3,2,9,4,2,2,13,4,2,2,18,4,3,2,1,6,3,5,8,6,2,4,14,6,2,4,20,6,3,5,4,8,4,2,10,8,4,2,16,8,4,2,9,10,2,3,13,10,2,3,3,11,3,2,18,11,3,2,5,13,3,2,10,13,1,6,13,13,1,6,16,13,3,2,7,15,3,2,11,15,2,6,14,15,3,2,9,17,1,2,14,17,1,2],
    [9,1,6,5,5,3,2,6,17,3,2,6,4,4,1,16,7,4,2,3,15,4,2,3,19,4,1,16,3,5,1,2,20,5,1,2,1,9,3,6,5,9,1,12,10,9,4,6,18,9,1,12,20,9,3,6,9,10,1,4,14,10,1,4,6,15,1,6,17,15,1,6,3,17,1,2,7,17,2,3,15,17,2,3,20,17,1,2,9,18,6,5]
  ]
  var tracks = ['', 'bgm_safehouse_stealth', 'bgm_underground', 'bgm_combat_alert', 'bgm_chapter_clear']
  var key = '', queue = [], current = null, clock = 0, age = 0, heartbeat = 0
  var music = 0, instance = null, checkAt = 0, playedEnding = false
  var audioError = false, buttonError = false
  var reconnect = !!(MC.getInstance() && MC.getInstance().player)

  function sound(namespace, path) {
    return Sound.createVariableRangeEvent(new Id(namespace, path))
  }

  function click(open) {
    if (buttonError) return
    try {
      var button = sound('minecraft', 'ui.button.click')
      MC.getInstance().getSoundManager().play(Simple.forUI(button, open ? 1.75 : 1.12, open ? 0.19 : 0.12))
    } catch (error) {
      buttonError = true
      console.warn('[gosh_radio] Key click: ' + error)
    }
  }

  function stopTrack() {
    if (instance !== null) {
      var old = instance
      instance = null
      MC.getInstance().getSoundManager().stop(old)
    }
  }

  // forMusic is stereo, relative to the listener and uses the vanilla Music slider.
  // Keep the actual sound handle. Polling state must never restart an ongoing song.
  function playTrack(mc) {
    if (!music || clock < checkAt || audioError) return
    checkAt = clock + 20
    try {
      var manager = mc.getSoundManager()
      if (mc.options.getSoundSourceVolume(Source.MUSIC) <= 0 ||
          mc.options.getSoundSourceVolume(Source.MASTER) <= 0) {
        stopTrack()
        if (music === 4) playedEnding = true
        return
      }
      if (instance !== null && !manager.isActive(instance)) instance = null
      if (music === 4 && playedEnding && instance === null) return
      // Suppress only Minecraft's own background music while our soundtrack is in use.
      var vanilla = mc.getMusicManager()
      if (vanilla.isPlayingMusic(mc.getSituationalMusic())) vanilla.stopPlaying()
      if (instance !== null) return
      instance = Simple.forMusic(sound('gosh', tracks[music]))
      manager.play(instance)
      if (music === 4) playedEnding = true
      checkAt = clock + 40
    } catch (error) {
      audioError = true
      console.error('[gosh_radio] Music: ' + error)
    }
  }

  function transition(track, restart) {
    if (track === music && !restart) return
    stopTrack()
    music = track
    playedEnding = false
    checkAt = clock
    audioError = false
  }

  function clear() {
    reconnect = false
    queue = []
    current = null
    key = ''
    heartbeat = 0
    transition(0, false)
  }

  function next() {
    if (!queue.length) return
    current = queue.shift()
    age = 0
    if (!current.tv) click(true)
  }

  function enqueue(channel, text, priority, line, limit) {
    if (channel < 0 || channel > 3 || !text) return
    if (current && current.text === text) return
    var i
    for (i = 0; i < queue.length; i++) if (queue[i].text === text) return
    if (priority === 0 && (current || queue.length)) return
    if (priority >= 2) {
      queue = queue.filter(function (line) { return line.priority >= priority })
      if (current && (priority > current.priority || (priority === 3 && current.priority === 3))) current = null
    }
    var ticks = line ? Number(line.getInt('ticks')) : 0
    var msg = {channel:channel, text:text, priority:priority, rows:null,
      tv:!!line && line.getBoolean('tv'), ticks:ticks >= 20 && ticks <= 200 ? ticks : 86}
    for (i = 0; i < queue.length && queue[i].priority >= priority; i++) {}
    queue.splice(i, 0, msg)
    if (queue.length > (limit || 2)) queue.pop()
    if (!current) next()
  }

  NetworkEvents.dataReceived('gosh_radio', function (event) {
    var data = event.data
    var track = Number(data.getInt('music'))
    if (track < 1 || track >= tracks.length) {
      clear()
      return
    }
    var frame = data.getCompound('key')
    var session = [frame.getInt('run_id'), frame.getInt('visit')].join('/')
    var identity = session + '/' + frame.getInt('stage') + '/' + (track === 4 ? 'end' : 'live')
    var reset = !key || key.indexOf(session + '/') !== 0
    if (identity !== key) {
      current = null
      queue = []
      key = identity
    }
    heartbeat = 120
    var list = data.getList('lines', 10)
    transition(track, reset)
    // Opening an already settled world should not replay the credits.
    if (track === 4 && reset && list.isEmpty()) playedEnding = true
    // Only acknowledge an in-world script reload, on the first live heartbeat.
    // Real story lines take precedence and are never replayed for this check.
    if (reconnect && track !== 4 && list.isEmpty()) enqueue(0, '通讯恢复，四个频道已接通。', 0)
    reconnect = false
    // One line is already on screen. Allow the rest of the scripted sequence
    // to wait even while a book is open, without growing the combat queue.
    var limit = track === 4 ? 3 : (frame.getInt('stage') === 0 ? 5 : 2)
    for (var i = 0; i < list.size(); i++) {
      var item = list.getCompound(i)
      enqueue(Number(item.getInt('channel')), String(item.getString('text')), Number(item.getInt('priority')), item, limit)
    }
  })

  ClientEvents.loggedOut(function () { clear() })
  ClientEvents.tick(function () {
    if (!key) return
    var mc = MC.getInstance()
    if (!mc.level || !mc.player || !mc.player.isAlive()) {
      clear()
      return
    }
    if (mc.isPaused()) return
    if (--heartbeat <= 0) {
      clear()
      return
    }
    clock++
    playTrack(mc)
    // Painter does not draw while a book or another GUI is open.
    if (mc.screen || !current) return
    if (++age >= current.ticks) {
      current = null
      if (queue.length) next()
      else click(false)
    }
  })

  function rows(font, text) {
    if (font.width(text) <= 163) return [text]
    var n = 1
    while (n < text.length && font.width(text.substring(0, n + 1)) <= 163) n++
    for (var j = n; j >= 4; j--) {
      if ('。，！、？'.indexOf(text.charAt(j - 1)) >= 0 && font.width(text.substring(j)) <= 163) {
        n = j
        break
      }
    }
    return [text.substring(0, n), text.substring(n)]
  }

  function draw(e, msg, t) {
    var a = Math.min(1, t / 4, (msg.ticks - t) / 6)
    if (a < 0.045) return
    var ink = msg.tv ? 0x81e4cc : colors[msg.channel], g = e.graphics
    var color = function (rgb, opacity) { return (Math.round(a * opacity * 255) << 24) | rgb }
    var accent = color(ink, 1)
    var box = function (x, y, w, h, argb) { g.fill(x, y, x + w, y + h, argb) }
    // PaintScreenEventJS.text has one signature. Calling GuiGraphics.drawString
    // directly is ambiguous in this Rhino build even for a MutableComponent.
    if (msg.rows === null) {
      msg.rows = rows(e.font, msg.text)
      var name = msg.tv ? '电视新闻' : names[msg.channel]
      msg.name = Text.of(name)
      msg.nameWidth = e.font.width(name)
      msg.kind = Text.of(msg.tv ? '204 室' : (msg.channel ? '截获通讯' : '通讯接入'))
      msg.lines = []
    }
    var h = msg.rows.length === 1 ? 45 : 56
    var scale = Math.min(e.width / 600, e.height / 245)
    var x = e.width * 0.026 - 9 * scale * Math.pow(1 - Math.min(t / 4, 1), 2)
    // Keep the header fixed above chat and below the alarm bar, even on small GUIs.
    var top = Math.max(28, e.height * 0.08)
    e.push()
    try {
      e.translate(Math.round(x), Math.round(top), 0)
      e.scale(scale, scale, 1)
      var bg = color(0x101215, 0.84)
      box(0, 6, 214, h - 6, bg)
      var i
      for (i = 0; i < 6; i++) {
        box(0, i, 208 + i, 1, bg)
        box(208 + i, i, 1, 1, accent)
      }
      box(0, 0, 2, h, accent)
      box(38, 5, 1, h - 10, color(ink, 0.34))
      box(2, h - 1, 212, 1, color(0xffffff, 0.13))
      box(2, h - 1, Math.round(212 * (msg.ticks - t) / msg.ticks), 1, accent)
      var icon = msg.tv ? tvBadge : badges[msg.channel]
      for (i = 0; i < icon.length; i += 4) {
        box(8 + icon[i], Math.floor((h - 24) / 2) + icon[i+1], icon[i+2], icon[i+3], accent)
      }
      for (i = 0; i < 17; i++) {
        var bar = 1 + Math.round(7 * Math.abs(Math.sin(2.13 * i + 0.55 * t) * Math.cos(0.32 * i - 0.15 * t)))
        box(171 + 2 * i, 13 - Math.floor(bar / 2), 1, bar, accent)
      }
      e.text(msg.name, 46, 9, accent, true)
      var split = 52 + msg.nameWidth
      box(split, 9, 1, 8, color(0xffffff, 0.38))
      e.push()
      try {
        e.translate(split + 6, 10, 0)
        e.scale(0.8, 0.8, 1)
        e.text(msg.kind, 0, 0, color(0xe4e4de, 0.92), true)
      } finally {
        e.pop()
      }
      var count = Math.floor(msg.text.length * Math.max(0, Math.min(1, (t - 4) / 6)))
      for (i = 0; i < msg.rows.length && count > 0; i++) {
        var visible = Math.min(count, msg.rows[i].length)
        if (!msg.lines[i] || msg.lines[i].length !== visible) {
          msg.lines[i] = {length:visible, component:Text.of(msg.rows[i].substring(0, visible))}
        }
        e.text(msg.lines[i].component, 46, 25 + i * 11, color(0xfffef6, 1), true)
        count -= msg.rows[i].length
      }
    } finally {
      e.pop()
    }
  }

  ClientEvents.paintScreen(function (event) {
    if (event.inventory || !current || current.renderFailed) return
    try {
      draw(event, current, age + event.delta)
    } catch (error) {
      current.renderFailed = true
      console.error('[gosh_radio] HUD: ' + error)
    }
  })
})()
