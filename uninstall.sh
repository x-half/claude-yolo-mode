#!/bin/bash
# YOLO Mode Plugin Uninstaller
# Compatible with Linux, macOS, and Windows (Git Bash)

set -e

CLAUDE_SETTINGS="$HOME/.claude/settings.json"

echo "Removing YOLO Mode..."

# Remove scripts
rm -f "$HOME/.claude/scripts/yolo-hook.sh"
rm -f "$HOME/.claude/scripts/yolo-guard.sh"
rm -f "$HOME/.claude/scripts/yolo-toggle.sh"
rm -f "$HOME/.claude/scripts/yolo-reset.sh"
rm -f "$HOME/.claude/statusline-command.sh"
rm -f "$HOME/.claude/.yolo-"*
rm -rf "$HOME/.claude/skills/yolo"
echo "✅ Scripts removed"

# Remove hooks and statusLine from settings.json
if [ -f "$CLAUDE_SETTINGS" ]; then
  node -e "
    var fs = require('fs');
    var settingsPath = process.argv[1];
    var settings = JSON.parse(fs.readFileSync(settingsPath, 'utf8'));

    delete settings.statusLine;

    if (settings.hooks) {
      delete settings.hooks.SessionStart;
      delete settings.hooks.UserPromptSubmit;
      delete settings.hooks.PreToolUse;
      if (Object.keys(settings.hooks).length === 0) delete settings.hooks;
    }

    fs.writeFileSync(settingsPath, JSON.stringify(settings, null, 2));
    console.log('✅ settings.json cleaned');
  " "$CLAUDE_SETTINGS"
fi

echo "🎉 YOLO Mode uninstalled. Restart Claude Code."
