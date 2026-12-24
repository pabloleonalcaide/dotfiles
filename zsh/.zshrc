# Real directory of this file, even when ~/.zshrc is a symlink to it.
DOTFILES_ZSH="${${(%):-%x}:A:h}"

source "$DOTFILES_ZSH/exports.zsh"

eval "$(/opt/homebrew/bin/brew shellenv)"
# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder
ZSH_DISABLE_COMPFIX="true"
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
plugins=(git zsh-autosuggestions)

# Docker CLI completions: must be in fpath before oh-my-zsh runs compinit
fpath=("$HOME/.docker/completions" $fpath)

source $ZSH/oh-my-zsh.sh

# User configuration
# nvm without `nvm use` on startup (that resolution costs ~0.5s per shell).
# The default version is put on PATH directly, so node/npm/npx work instantly.
export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
if [ -s "$NVM_DIR/nvm.sh" ]; then
  \. "$NVM_DIR/nvm.sh" --no-use
  if [ -r "$NVM_DIR/alias/default" ]; then
    NVM_DEFAULT_BIN="$NVM_DIR/versions/node/v${$(<"$NVM_DIR/alias/default")#v}/bin"
    [ -d "$NVM_DEFAULT_BIN" ] && export PATH="$NVM_DEFAULT_BIN:$PATH"
    unset NVM_DEFAULT_BIN
  fi
fi
# export MANPATH="/usr/local/man:$MANPATH"
export PATH=~/.yarn/bin:$PATH
export PATH="$PATH:$HOME/Library/Python/3.9/bin"  # awslocal y otros pip; detrás de brew (aws v2 manda)

source "$DOTFILES_ZSH/aliases.zsh"
source "$DOTFILES_ZSH/functions.zsh"

if [ -e "$HOME/.nix-profile/etc/profile.d/nix.sh" ]; then . "$HOME/.nix-profile/etc/profile.d/nix.sh"; fi # added by Nix installer

export PATH="$HOME/.local/bin:$PATH"

# AWS CLI v2 priority
export PATH="$PATH:/usr/local/bin"  # Homebrew Intel (residual, pendiente de retirar)
export PATH="/Applications/Warp.app/Contents/Resources/bin:$PATH"
# export ANTHROPIC_API_KEY="$(security find-generic-password -a "$USER" -s ANTHROPIC_API_KEY -w 2>/dev/null)"

. "$HOME/.cargo/env"
