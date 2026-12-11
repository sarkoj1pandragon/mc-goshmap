// gosh_core.js — 第一章逻辑入口（Phase 1 仅验证脚本能加载）
// 说明：本目录通过 junction 链接到实例的 kubejs/，改完在游戏内 /reload 即可生效。
ServerEvents.loaded(event => {
  console.info('[gosh] KubeJS scripts loaded')
})
