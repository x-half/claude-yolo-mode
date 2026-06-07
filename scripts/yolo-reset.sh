#!/bin/bash
# SessionStart hook - clean up stale session flag files older than 24h
# Compatible with Linux and macOS
find "$HOME/.claude" -maxdepth 1 -name ".yolo-*" -mmin +1440 -exec rm -f {} + 2>/dev/null
