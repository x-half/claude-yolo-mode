#!/bin/bash
# UserPromptSubmit hook - intercepts /yolo, toggles per-session, blocks Claude

INPUT=$(cat)
PROMPT=$(echo "$INPUT" | node -e "const d=JSON.parse(require('fs').readFileSync(0,'utf8'));console.log((d.prompt||'').trim())" 2>/dev/null)
SESSION_ID=$(echo "$INPUT" | node -e "const d=JSON.parse(require('fs').readFileSync(0,'utf8'));console.log(d.session_id||'')" 2>/dev/null)

if [ "$PROMPT" != "/yolo" ]; then
  exit 0
fi

FLAG_FILE="$HOME/.claude/.yolo-$SESSION_ID"
if [ -f "$FLAG_FILE" ]; then
  rm "$FLAG_FILE"
  echo "🔴 YOLO OFF" >&2
else
  touch "$FLAG_FILE"
  echo "🟢 YOLO ON" >&2
fi

exit 2
