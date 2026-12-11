# ~/.zprofile — runs once for login shells, before .zshrc.
# Self-contained: safe to drop straight into ~ .

# Homebrew: sets PATH/MANPATH/INFOPATH and brew env vars. Probe the usual
# prefixes (Apple Silicon, Intel, user-local install) so this works on any Mac.
for _brew in /opt/homebrew/bin/brew /usr/local/bin/brew "$HOME/homebrew/bin/brew"; do
  if [ -x "$_brew" ]; then
    eval "$("$_brew" shellenv)"
    break
  fi
done
unset _brew

# mise shims back in front. /etc/zprofile's path_helper and brew shellenv above
# both put /opt/homebrew/bin ahead of the shims .zshenv added, so a Homebrew
# node (pulled in as a formula dependency) beat mise's per-project version in
# login shells that never run .zshrc, such as Claude Code agent sessions.
if [ -d "$HOME/.local/share/mise/shims" ]; then
  export PATH="$HOME/.local/share/mise/shims:$PATH"
fi
