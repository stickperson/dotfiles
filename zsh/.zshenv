[[ -f "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

# Locale
export LC_CTYPE=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

# PATH. Built once per top-level shell; nested shells (tmux panes, nvim's
# :terminal, `zsh -c`) inherit it instead, so directories added later, such
# as nvm's node or an activated virtualenv, stay ahead of /opt/homebrew/bin.
# Comes before the editor check so `hash nvim` can find Homebrew's nvim.
[[ -z $DOTFILES_PATH_SET ]] && source ~/.zsh/path

# Editors
if hash nvim 2>/dev/null; then
  export EDITOR=nvim
  export MANPAGER='nvim +Man!'
else
  export EDITOR=vim
fi

export RIPGREP_CONFIG_PATH=~/.ripgreprc
export NVM_DIR="$HOME/.nvm"
