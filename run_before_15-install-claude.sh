#!/bin/sh

# Install the Claude Code CLI when it is missing; it updates itself afterwards.
# The agent skills and claude-obsidian scripts need it.
set -eu

PATH="$HOME/.local/bin:$PATH"

if command -v claude >/dev/null 2>&1; then
  exit 0
fi

echo "Installing the Claude Code CLI"
if ! installer=$(curl -fsSL https://claude.ai/install.sh) || ! printf '%s\n' "$installer" | bash; then
  echo "Claude Code CLI install failed; it is retried on the next chezmoi apply" >&2
fi
