#!/bin/sh

# Clone the plugins listed in ~/.tmux.conf that are missing. Does not use the tpm
# installer, because its clone URLs store an empty GitHub login in the keychain.
set -eu

PLUGINS="$HOME/.tmux/plugins"

command -v git >/dev/null 2>&1 || { echo "git not on PATH; skipping tmux plugins" >&2; exit 0; }

# Prints "<owner>/<repo> [<tag or branch>]" per plugin.
sed -nE "s|^set -g @plugin '([^#']+)#?([^']*)'.*|\1 \2|p" "$HOME/.tmux.conf" |
while read -r repo ref; do
  dir="$PLUGINS/${repo##*/}"
  [ ! -d "$dir" ] || continue
  echo "Installing tmux plugin $repo"
  GIT_TERMINAL_PROMPT=0 git -c credential.helper= -c advice.detachedHead=false \
    clone -q --recursive ${ref:+--branch "$ref"} "https://github.com/$repo" "$dir" </dev/null ||
    echo "$repo failed; it is retried on the next chezmoi apply" >&2
done
