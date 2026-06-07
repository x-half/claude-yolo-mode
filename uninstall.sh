#!/bin/bash
# YOLO Mode Plugin Uninstaller

set -e

CLAUDE_SETTINGS="$HOME/.claude/settings.json"

echo "Removing YOLO Mode..."

# Remove scripts
rm -f "$HOME/.claude/scripts/yolo-hook.sh"
rm -f "$HOME/.claude/scripts/yolo-guard.sh"
rm -f "$HOME/.claude/scripts/yolo-toggle.sh"
rm -f "$HOME/.claude/scripts/yolo-reset.sh"
rm -f "$HOME/.claude/statusline-command.sh"
rm -f "$HOME/.claude/.yolo-mode"
rm -rf "$HOME/.claude/skills/yolo"
echo "✅ Scripts removed"

# Remove hooks and statusLine from settings.json
if [ -f "$CLAUDE_SETTINGS" ]; then
  node -e "
    const fs = require('fs');
    const settings = JSON.parse(fs.readFileSync('$CLAUDE_SETTINGS', 'utf8'));

    delete settings.statusLine;

    if (settings.hooks) {
      delete settings.hooks.SessionStart;
      delete settings.hooks.UserPromptSubmit;
      delete settings.hooks.PreToolUse;
      if (Object.keys(settings.hooks).length === 0) delete settings.hooks;
    }

    fs.writeFileSync('$CLAUDE_SETTINGS', JSON.stringify(settings, null, 2));
    console.log('✅ settings.json cleaned');
  "
fi

echo "🎉 YOLO Mode uninstalled. Restart Claude Code."
