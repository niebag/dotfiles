---
name: update-dotfiles
description: Apply a dotfiles change to all three of the user's chezmoi dotfiles repos (dotfiles, dotfiles-resolph, dotfiles-notive), then commit and push each one. Use whenever the user wants to change, sync, or push their dotfiles, such as the Brewfile, zshrc, tmux config, Claude settings, CLAUDE.md, or agent skills, even if they mention only one repo or say "chezmoi" instead of "dotfiles".
---

# Update dotfiles

The user keeps one chezmoi repo per context. They share most files, but some differences are deliberate.

| Repo | Context | Visibility |
|---|---|---|
| `niebag/dotfiles` | Personal | Public |
| `niebag/dotfiles-resolph` | Resolph | Private |
| `niebag/dotfiles-notive` | Notive | Private |

Invoking this skill is the user's approval to commit and push to `main` in all three.

## 1. Locate the repos

The current repo is the chezmoi source on this machine. Its remote tells you which of the three it is:

```sh
git -C "$(chezmoi source-path)" remote get-url origin
```

The other two live in `~/Projects/niebag/<repo>`. Clone the ones that are missing from `git@github.com:niebag/<repo>.git`.

In all three, run `git status --short` and `git pull --ff-only`. If a pull fails, or a repo has uncommitted changes that are not part of this request, stop and ask what to do with them.

## 2. Update the current repo

Make the requested change. If the user named no change, sync what is already there: the uncommitted changes in the current repo, or else its recent commits that the other two lack.

## 3. Update the other two

Compare each file with its counterpart before you edit it, and port only this change. Copying a whole file would erase the deliberate differences.

Port a change without asking only when it clearly applies everywhere, such as a fix in a shared script. When you are not sure, ask first and do not assume. Collect the doubts into one question that names each item and repo, and ask it before you commit anything. Typical doubts:

- A brew, cask, or tap that may serve only one context.
- A file or setting that the other repo lacks or has set differently.
- Work-specific content. `dotfiles` is public, so never put client names, internal URLs, or secrets there.

## 4. Check, commit, push

Review `git diff` in each repo, and syntax-check changed shell scripts. Commit only the files of this change, with the same Conventional Commit message in every repo, and push.

Do not run `chezmoi apply` unless the user asks, because it changes their home directory.

## 5. Report

Keep it short, in the user's language: which repos were pushed, and what was skipped and why.

> Updated and pushed: `dotfiles-resolph`, `dotfiles`, `dotfiles-notive`. Left `osmium-tool` out of the last two, as you said.
