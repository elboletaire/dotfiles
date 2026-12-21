#
# Executes commands at the start of an interactive session.
#
# Authors:
#   Sorin Ionescu <sorin.ionescu@gmail.com>
#

# Source Prezto.
if [[ -s "${ZDOTDIR:-$HOME}/.zprezto/init.zsh" ]]; then
  source "${ZDOTDIR:-$HOME}/.zprezto/init.zsh"
fi

# Prezto's make wrapper only adds colormake (not installed), and its autoload
# stub breaks in agent shell snapshots that lack Prezto's fpath.
(( $+functions[make] )) && unfunction make

# Prezto's safe-ops makes rm ask every time; cp, mv and ln keep asking.
alias rm='nocorrect rm'
alias sudo='sudo -E'
alias jprobe='ffprobe -v error -print_format json -show_format -show_streams'
alias ytdl='yt-dlp -f "bestvideo[vcodec^=avc1]+bestaudio[ext=m4a]/best[vcodec^=avc1][ext=mp4]" --merge-output-format mp4'
alias icat='kitten icat'
export GPG_TTY=$(tty)

export MAKEFLAGS="-j10"

export LS_COLORS="$(vivid generate molokai)"

if [ -d /usr/local/go/bin ]; then
    PATH="$PATH:/usr/local/go/bin"
    PATH="$PATH:${HOME}/go/bin"
fi

if [ -d ${HOME}/go/bin ]; then
  PATH="$PATH:${HOME}/go/bin"
fi

if [ -d ${HOME}/.cargo/bin ]; then
  PATH="$PATH:${HOME}/.cargo/bin"
fi

# Define completions
fpath=(~/.dotfiles/completion $fpath)
# Load completions
autoload -Uz compinit && compinit -i

export NVM_DIR="$HOME/.nvm"
# nvm's alias parser strips comments with `${line%%#*}`, which zsh rejects as
# "bad pattern: #*" when extended_glob (set by Prezto) is on. That silently
# breaks the `default` alias, so nvm activates no version at all and node is
# missing. Sourcing under `emulate -c` gives nvm's functions a sticky emulation
# with extended_glob off, so they keep working whatever the shell sets later.
[ -s "$NVM_DIR/nvm.sh" ] && emulate -R zsh -o noextendedglob -c '. "$NVM_DIR/nvm.sh"'  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && emulate -R zsh -o noextendedglob -c '. "$NVM_DIR/bash_completion"'  # This loads nvm bash_completion

autoload -U add-zsh-hook

load-nvmrc() {
  local nvmrc_path
  nvmrc_path="$(nvm_find_nvmrc)"

  if [ -n "$nvmrc_path" ]; then
    local nvmrc_node_version
    nvmrc_node_version=$(nvm version "$(cat "${nvmrc_path}")")

    if [ "$nvmrc_node_version" = "N/A" ]; then
      nvm install
      npm i -g pnpm yarn
    elif [ "$nvmrc_node_version" != "$(nvm version)" ]; then
      nvm use
    fi
  elif [ -n "$(PWD=$OLDPWD nvm_find_nvmrc)" ] && [ "$(nvm version)" != "$(nvm version default)" ]; then
    echo "Reverting to nvm default version"
    nvm use default
  fi
}

add-zsh-hook chpwd load-nvmrc
load-nvmrc

if [ -d "$HOME/.local/bin" ]; then
  export PATH="$HOME/.local/bin:$PATH"
  if [ -f "$HOME/.local/bin/env" ]; then
    . "$HOME/.local/bin/env"
  fi
fi

# pnpm
if [[ "$OSTYPE" == darwin* ]]; then
  export PNPM_HOME="$HOME/Library/pnpm"
else
  export PNPM_HOME="$HOME/.local/share/pnpm"
fi
# pnpm 10 puts global bins in $PNPM_HOME itself, newer versions in $PNPM_HOME/bin
for dir in "$PNPM_HOME" "$PNPM_HOME/bin"; do
  case ":$PATH:" in
    *":$dir:"*) ;;
    *) export PATH="$dir:$PATH" ;;
  esac
done
unset dir
# pnpm end

# opencode
if [ -d "$HOME/.opencode/bin" ]; then
    export PATH="$PATH:$HOME/.opencode/bin"
fi

# herdr-core CLI: the Mac app bundle, or herdr-core on PATH (Linux)
if [[ -x "$HOME/.local/share/herdr-core/Herdr Core.app/Contents/MacOS/herdr-core" ]]; then
  alias hc='"$HOME/.local/share/herdr-core/Herdr Core.app/Contents/MacOS/herdr-core"'
elif (( $+commands[herdr-core] )); then
  alias hc=herdr-core
fi

# Local overrides and secrets (not tracked in git)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

