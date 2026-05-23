#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HERMES_HOME="${HERMES_HOME:-$HOME/.hermes}"
SKILL_DIR="$HERMES_HOME/skills/financial-analysis/chopping-block-channel"

mkdir -p "$SKILL_DIR"
cp "$REPO_DIR/skills/chopping-block-channel/SKILL.md" "$SKILL_DIR/SKILL.md"

echo "Installed Chopping Block skill to: $SKILL_DIR"
echo ""
echo "Next steps:"
echo "1. Restart Hermes, or type /reload-skills inside Hermes."
echo "2. Make sure web/search tools are enabled: hermes tools"
echo "3. In your connected channel, type: Perform Chopping Block on VICR"
