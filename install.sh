#!/bin/bash
# YOLO Mode Plugin Installer for Claude Code
# Compatible with Linux, macOS, and Windows (Git Bash)
# Usage: bash install.sh

set -e

PLUGIN_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPTS_DIR="$HOME/.claude/scripts"
CLAUDE_SETTINGS="$HOME/.claude/settings.json"

echo "🔥 Installing YOLO Mode Plugin..."

# Check dependencies
if ! command -v node &> /dev/null; then
  echo "❌ Node.js is required but not found. Please install Node.js first."
  exit 1
fi

# 1. Copy scripts
mkdir -p "$SCRIPTS_DIR"
cp "$PLUGIN_DIR/scripts/yolo-hook.sh" "$SCRIPTS_DIR/"
cp "$PLUGIN_DIR/scripts/yolo-guard.sh" "$SCRIPTS_DIR/"
cp "$PLUGIN_DIR/scripts/yolo-toggle.sh" "$SCRIPTS_DIR/"
cp "$PLUGIN_DIR/scripts/yolo-reset.sh" "$SCRIPTS_DIR/"
cp "$PLUGIN_DIR/scripts/statusline.sh" "$HOME/.claude/statusline-command.sh"
chmod +x "$SCRIPTS_DIR"/yolo-*.sh "$HOME/.claude/statusline-command.sh"
echo "✅ Scripts installed"

# 2. Add hooks and statusLine to settings.json (merge, not overwrite)
if [ ! -f "$CLAUDE_SETTINGS" ]; then
  echo "{}" > "$CLAUDE_SETTINGS"
fi

node -e "
  var fs = require('fs');
  var settingsPath = process.argv[1];
  var settings = JSON.parse(fs.readFileSync(settingsPath, 'utf8'));

  settings.statusLine = {
    type: 'command',
    command: 'bash ~/.claude/statusline-command.sh',
    refreshInterval: 1
  };

  if (!settings.hooks) settings.hooks = {};

  settings.hooks.SessionStart = [{
    matcher: '',
    hooks: [{ type: 'command', command: 'bash ~/.claude/scripts/yolo-reset.sh' }]
  }];

  settings.hooks.UserPromptSubmit = [{
    matcher: '',
    hooks: [{ type: 'command', command: 'bash ~/.claude/scripts/yolo-hook.sh' }]
  }];

  settings.hooks.PreToolUse = [{
    matcher: '',
    hooks: [{ type: 'command', command: 'bash ~/.claude/scripts/yolo-guard.sh' }]
  }];

  fs.writeFileSync(settingsPath, JSON.stringify(settings, null, 2));
  console.log('✅ settings.json updated');
" "$CLAUDE_SETTINGS"

# 3. Install skill (for input box autocomplete)
mkdir -p "$HOME/.claude/skills/yolo"
cp "$PLUGIN_DIR/skills/yolo/SKILL.md" "$HOME/.claude/skills/yolo/"
echo "✅ Skill installed"

echo ""
echo "🎉 YOLO Mode installed!"
echo ""
echo "Usage:"
echo "  Type /yolo in Claude Code to toggle"
echo "  Status bar shows current mode"
echo "  New sessions start with YOLO OFF"
echo ""
echo "Restart Claude Code to activate."
