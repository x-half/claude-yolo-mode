#!/bin/bash
input=$(cat)
SESSION_ID=$(echo "$input" | node -e "const d=JSON.parse(require('fs').readFileSync(0,'utf8'));console.log(d.session_id||'')" 2>/dev/null)

if [ -n "$SESSION_ID" ] && [ -f "$HOME/.claude/.yolo-$SESSION_ID" ]; then
  printf "\033[32m🔥 YOLO: ON\033[0m"
else
  printf "\033[33m💡 /yolo 自动放行\033[0m"
fi
