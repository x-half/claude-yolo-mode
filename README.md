# YOLO Mode Plugin for Claude Code

一键切换 Claude Code 的自动执行模式。输入 `/yolo` 即可切换，无需确认权限。

## 功能

- **YOLO ON** — 所有工具自动执行，不弹权限确认。仅拦截 `rm -rf /` 等毁灭性命令
- **YOLO OFF** — 正常 Claude 行为，该问权限就问
- **单会话隔离** — 每个会话独立状态，互不影响
- 每次新会话自动重置为 OFF，需手动开启
- 状态栏实时显示当前会话的模式

## 安装

```bash
git clone https://github.com/yourname/claude-yolo-mode.git
cd claude-yolo-mode
bash install.sh
```

重启 Claude Code 生效。

## 使用

在 Claude Code 中输入：

```
/yolo
```

- 首次输入 → 开启当前会话的 YOLO 模式（🟢 YOLO ON）
- 再次输入 → 关闭（🔴 YOLO OFF）

## 工作原理

| 组件 | 作用 |
|---|---|
| `yolo-hook.sh` | UserPromptSubmit hook，拦截 `/yolo` 并切换会话状态 |
| `yolo-guard.sh` | PreToolUse hook，YOLO ON 时自动放行所有工具 |
| `yolo-reset.sh` | SessionStart hook，清理过期 flag 文件 |
| `yolo-toggle.sh` | 命令行切换工具（支持 session_id 参数） |
| `statusline.sh` | 状态栏显示，从 stdin JSON 读取 session_id |

### 状态隔离

每个会话通过 `session_id` 维护独立的 flag 文件（`~/.claude/.yolo-{session_id}`）。状态栏从 Claude Code 注入的 stdin JSON 中读取当前会话的 `session_id`，实现每会话独立显示。

## 卸载

```bash
cd claude-yolo-mode
bash uninstall.sh
```

## 安全说明

YOLO 模式下仍会拦截以下命令：
- `rm -rf /`
- `mkfs`
- `dd if=/dev/zero` / `dd if=/dev/random`
- Fork bomb (`:(){ :|:& };:`)

## License

MIT
