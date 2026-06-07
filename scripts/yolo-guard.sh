#!/bin/bash
# YOLO Guard Hook - PreToolUse
# ON:  auto-approve ALL tools, only block catastrophic bash commands
# OFF: do nothing

INPUT=$(cat)
SESSION_ID=$(echo "$INPUT" | node -e "const d=JSON.parse(require('fs').readFileSync(0,'utf8'));console.log(d.session_id||'')" 2>/dev/null)
FLAG_FILE="$HOME/.claude/.yolo-$SESSION_ID"

# YOLO OFF → do nothing
if [ ! -f "$FLAG_FILE" ]; then
  exit 0
fi

# YOLO ON → get tool info
TOOL=$(echo "$INPUT" | node -e "const d=JSON.parse(require('fs').readFileSync(0,'utf8'));console.log(d.tool_name||'')" 2>/dev/null)
COMMAND=$(echo "$INPUT" | node -e "const d=JSON.parse(require('fs').readFileSync(0,'utf8'));console.log((d.tool_input&&d.tool_input.command)||'')" 2>/dev/null)

# Only block truly catastrophic bash commands
if [ "$TOOL" = "Bash" ]; then
  if echo "$COMMAND" | grep -qE 'rm -rf /[^.]|rm -rf /\s*$|mkfs\.|dd if=/dev/(zero|random)|:(){ :\|:& };:'; then
    echo '{"decision": "block", "reason": "This command is too dangerous even in YOLO mode."}'
    exit 2
  fi
fi

# Auto-approve everything
echo '{"decision": "allow"}'
exit 0
