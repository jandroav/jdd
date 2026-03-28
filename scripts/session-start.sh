#!/usr/bin/env bash
set -euo pipefail

# JDD Session Start Hook
# Injects orchestrator protocol and detects active JDD projects

PLUGIN_ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
INPUT=$(cat)
CWD=$(echo "$INPUT" | jq -r '.cwd // empty' 2>/dev/null || echo "")

# Detect if jdd/ exists in the current project
JDD_STATUS=""
if [ -n "$CWD" ] && [ -d "$CWD/jdd" ]; then
  JDD_STATUS="JDD is initialized in this project."
  # Check for active changes
  ACTIVE_CHANGES=""
  if [ -d "$CWD/jdd/changes" ]; then
    for dir in "$CWD/jdd/changes"/*/; do
      [ -d "$dir" ] || continue
      name=$(basename "$dir")
      [ "$name" = "archive" ] && continue
      if [ -f "$dir/state.yaml" ]; then
        phase=$(grep '^phase:' "$dir/state.yaml" 2>/dev/null | head -1 | sed 's/phase: *//')
        ACTIVE_CHANGES="${ACTIVE_CHANGES}\n  - ${name} (last phase: ${phase:-unknown})"
      else
        ACTIVE_CHANGES="${ACTIVE_CHANGES}\n  - ${name} (no state tracked)"
      fi
    done
  fi
  if [ -n "$ACTIVE_CHANGES" ]; then
    JDD_STATUS="${JDD_STATUS}\nActive changes:${ACTIVE_CHANGES}"
  fi
fi

# Read orchestrator protocol
PROTOCOL=$(cat "$PLUGIN_ROOT/protocol/orchestrator.md" 2>/dev/null || echo "")

# Build system message
MSG="## JDD Plugin — Active\n\n"

if [ -n "$PROTOCOL" ]; then
  MSG="${MSG}${PROTOCOL}\n\n"
fi

if [ -n "$JDD_STATUS" ]; then
  MSG="${MSG}### Project Status\n${JDD_STATUS}\n"
fi

# Output JSON
jq -n --arg msg "$(echo -e "$MSG")" '{"systemMessage": $msg}'
