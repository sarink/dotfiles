# User-level Codex instructions

## Git worktrees

- Whenever creating a Git worktree, always place it at `<repo folder>/.codex/worktrees/<worktree-name>`.
- `<repo folder>` means the repository's primary checkout root. When already inside a linked worktree, resolve the primary checkout first so new worktrees are not nested inside existing worktrees.
- Create the `.codex/worktrees` directory as needed, and ensure `/.codex/worktrees/` is ignored by Git in the primary checkout; use the repository's local Git exclude file if it is not already ignored.

## Where things live

- Everything a project needs lives inside that project's folder: code, config, docs, keys and secrets. Never put a project's files in the home folder, `~/.config`, `~/.ssh` or anywhere else outside it.
- Commit secrets unless they're too sensitive. Too-sensitive ones go in the project's git-ignored `secrets/` folder in the main checkout (backed up by Arq, never committed); add `/secrets/` to `.gitignore` if it isn't there.
- The one exception is a third-party tool's own default location for its own files: `~/.aws` for the AWS CLI, `~/.ssh` for the SSH keys that sign in to GitHub and servers (not a project's keys).
- No per-machine setup for a project: no global or per-clone git config, shell config, keychain search lists or files outside the project. The project finds its own files itself; from a worktree, find the main checkout's `secrets/` through `git rev-parse --path-format=absolute --git-common-dir`.
