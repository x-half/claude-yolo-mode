#!/bin/bash
# Toggle YOLO mode for a specific session
# Usage: bash yolo-toggle.sh [session_id] [on|off|status|toggle]

SESSION_ID="${1:-default}"
ACTION="${2:-toggle}"
FLAG_FILE="$HOME/.claude/.yolo-$SESSION_ID"

case "$ACTION" in
  status)
    if [ -f "$FLAG_FILE" ]; then echo "YOLO: ON"; else echo "YOLO: OFF"; fi
    ;;
  on)
    touch "$FLAG_FILE"; echo "YOLO: ON"
    ;;
  off)
    rm -f "$FLAG_FILE"; echo "YOLO: OFF"
    ;;
  toggle)
    if [ -f "$FLAG_FILE" ]; then rm "$FLAG_FILE"; echo "YOLO: OFF"
    else touch "$FLAG_FILE"; echo "YOLO: ON"
    fi
    ;;
  *)
    echo "Usage: yolo-toggle.sh [session_id] [on|off|status|toggle]"; exit 1
    ;;
esac
