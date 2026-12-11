# config/ — 需要随仓库分发的配置

只放**必须多人一致**的配置文件，例如：

- `config/playerrevive-common.toml` —— 倒地时间改成 30~45 秒
- `config/tacz-server.toml` —— 弹药/伤害相关（如改动）
- `config/kubejs/` —— 若 KubeJS 有需要同步的配置

规则：
- 改完立刻 `git add config/` 提交，队友拉取后重启游戏生效。
- **不要**放 `options.txt`、`sodium-options.json` 这类纯客户端设置。
- 每个文件在提交信息里写清「为什么改」，三个月后你会感谢自己。
