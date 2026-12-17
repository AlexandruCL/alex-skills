#!/usr/bin/env bash
# Installs every plugin of the alex-skills marketplace into the current project.
# Usage, from the project root: curl -fsSL https://raw.githubusercontent.com/AlexandruCL/alex-skills/main/install.sh | bash
# Pass a scope to change where the plugins are enabled: ... | bash -s local   (or user)
set -euo pipefail

readonly REPO="AlexandruCL/alex-skills"
readonly MARKETPLACE="alex-skills"
readonly SCOPE="${1:-project}"

list_plugin_names() {
  curl -fsSL "https://raw.githubusercontent.com/$REPO/main/.claude-plugin/marketplace.json" |
    python3 -c 'import json, sys; print("\n".join(p["name"] for p in json.load(sys.stdin)["plugins"]))'
}

claude plugin marketplace add "$REPO" --scope "$SCOPE"
for plugin in $(list_plugin_names); do
  claude plugin install "$plugin@$MARKETPLACE" --scope "$SCOPE"
done
echo "Installed every $MARKETPLACE plugin with scope '$SCOPE' in $(pwd). Restart Claude Code to load them."
