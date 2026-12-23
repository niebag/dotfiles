#!/bin/sh

# Create the LLM wiki vault once with the claude-obsidian plugin. Never touches
# a folder that already has content.
set -eu

# A fresh install is not on PATH until the next shell.
PATH="$HOME/.local/bin:$PATH"

VAULT="$HOME/Obsidian/LLM-Wiki"

mkdir -p "$VAULT"

if [ -e "$VAULT/.claude-obsidian.json" ]; then
  exit 0
fi

if [ -n "$(find "$VAULT" -mindepth 1 -maxdepth 1 ! -name .DS_Store)" ]; then
  echo "$VAULT has content but is not a claude-obsidian vault; skipping setup" >&2
  exit 0
fi

if ! command -v claude >/dev/null 2>&1; then
  echo "claude not on PATH; skipping claude-obsidian setup" >&2
  exit 0
fi

echo "Setting up the claude-obsidian vault in $VAULT"
claude -p "/claude-obsidian:wiki Initialize a new vault in $VAULT with the deterministic init command. This runs unattended: I approve the baseline plan, so do the dry run and then apply it. Do not use --force and do not add anything beyond the baseline." \
  --allowedTools "Bash(python3:*)" </dev/null || true

if [ ! -e "$VAULT/.claude-obsidian.json" ]; then
  echo "claude-obsidian setup did not finish; it is retried on the next chezmoi apply" >&2
fi
