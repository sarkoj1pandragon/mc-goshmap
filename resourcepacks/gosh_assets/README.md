# resourcepacks/gosh_assets

第一章的贴图/音效/字幕资源。`pack_format` = **15**（对应 1.20 / 1.20.1）。

```
assets/
  gosh/
    textures/
      item/
        keycard_warehouse.png   16×16, 青色门禁卡
        c4_charge.png           16×16, 灰色炸药包 + 红色指示灯
        medkit_field.png        16×16, 白底红十字
        intel_briefcase.png     16×16, 棕色公文包
      entity/                   皮肤若走资源包覆盖，放这里
    sounds/
      radio_beep.ogg            ≤0.5s 无线电提示音
      alarm_klaxon.ogg          ≤2s 警报循环
    sounds.json                 sound 事件注册（已建，radio_beep 一条）
```

规则：
- **零光影依赖**：所有贴图按原版 16×16 密度画，不做 32×32 以上的高清材质。
- 音效统一 **mono / 44.1kHz / .ogg**，响度控制在与原版枪声相近。
- 新增 sound 事件后，必须同步 `assets/gosh/sounds.json`，否则游戏报 missing sound。
- 这个目录用 junction 链到实例的 `resourcepacks/`，游戏内「选项 → 资源包」启用一次即可。
