# startup_scripts/ — 启动期注册

Phase 3 在这里注册 4 个自定义物品（16×16 贴图放到 `kubejs/assets/gosh/textures/item/`）：

```js
StartupEvents.registry('item', event => {
  event.create('keycard_warehouse').displayName('货仓门禁卡')
  event.create('c4_charge').displayName('C4 炸药包')
  event.create('medkit_field').displayName('战地急救包')
  event.create('intel_briefcase').displayName('加密账本')
})
```

注意：注册后**必须重启游戏**才生效；改贴图只需重进资源包。
