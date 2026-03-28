#!/usr/bin/env bash
set -euo pipefail

# JDD Post-Compaction Recovery Hook
# Detects active changes and injects recovery instructions

PLUGIN_ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
INPUT=$(cat)
CWD=$(echo "$INPUT" | jq -r '.cwd // empty' 2>/dev/null || echo "")

MSG="## JDD — Post-Compaction Recovery\n\n"

# Re-inject orchestrator protocol
PROTOCOL=$(cat "$PLUGIN_ROOT/protocol/orchestrator.md" 2>/dev/null || echo "")
if [ -n "$PROTOCOL" ]; then
  MSG="${MSG}${PROTOCOL}\n\n"
fi

# Check for active changes with state
if [ -n "$CWD" ] && [ -d "$CWD/jdd/changes" ]; then
  RECOVERY_INFO=""
  for dir in "$CWD/jdd/changes"/*/; do
    [ -d "$dir" ] || continue
    name=$(basename "$dir")
    [ "$name" = "archive" ] && continue
    if [ -f "$dir/state.yaml" ]; then
      state=$(cat "$dir/state.yaml" 2>/dev/null || echo "")
      RECOVERY_INFO="${RECOVERY_INFO}\n### Change: ${name}\n\`\`\`yaml\n${state}\n\`\`\`\n"
    fi
  done

  if [ -n "$RECOVERY_INFO" ]; then
    MSG="${MSG}### Active Changes Detected\n\nRecover state from these changes:${RECOVERY_INFO}\n"
    MSG="${MSG}Read the state.yaml files above to determine which phase to resume. Use \`/jdd-continue\` to proceed.\n"
  fi
fi

jq -n --arg msg "$(echo -e "$MSG")" '{"systemMessage": $msg}'
