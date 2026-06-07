#!/bin/bash
# SessionStart hook - clean up stale session flag files older than 24h
find "$HOME/.claude" -maxdepth 1 -name ".yolo-*" -mmin +1440 -delete 2>/dev/null
