#!/bin/sh

# Install the skill repos from https://github.com/stars/niebag/lists/skills
# for Claude Code at user level. Reruns when this list changes.

set -eu

if ! command -v npx >/dev/null 2>&1; then
  echo "npx not on PATH; skipping agent skills" >&2
  exit 0
fi

for repo in \
  GoogleChrome/modern-web-guidance \
  mattpocock/skills \
  emilkowalski/skills \
  vercel-labs/agent-browser \
  Leonxlnx/cook \
  Leonxlnx/taste-skill
do
  npx -y skills add "$repo" --skill '*' --agent claude-code --global --yes
done
