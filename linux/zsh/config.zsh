# Themes/Plugins
eval "$(starship init zsh)"

source ~/.config/zsh/functions/aliases.zsh
source ~/.config/zsh/functions/colors.zsh
source ~/.config/zsh/functions/completion.zsh
source ~/.config/zsh/functions/keybindings.zsh
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh/plugins/zsh-abbr/zsh-abbr.zsh

# Add new path
export PATH=$PATH:~/.local/bin:/usr/bin/emacsclient

# Set up fzf key bindings
export FZF_DEFAULT_COMMAND="fd --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --strip-cwd-prefix --exclude .git"

export FZF_DEFAULT_OPTS="--no-scrollbar --border --layout=reverse --preview-window 'up,65%' --color=pointer:#2D4F67,current-bg:#54536D,current-fg:#DCD7BA,gutter:#1F1F28"

export FZF_CTRL_T_OPTS="--header='Find directory/files' --preview '~/.config/lf/cleaner; ~/.config/lf/previewer {}' --preview-window 'up,65%'"
export FZF_ALT_C_OPTS="--header='Find directory' --preview 'eza --no-quotes --icons --color always {}'"

source <(fzf --zsh)             # Only available in fzf >= 0.48.0

# To avoid ranger from using default configurations
export RANGER_LOAD_DEFAULT_RC=false

# Setting default apps
export ALTERNATE_EDITOR=""
export EDITOR="emacsclient --no-window-system"
export VISUAL="emacsclient --create-frame --alternate-editor 'emacs'"
export BROWSER="brave"
export STARSHIP_CONFIG=~/.config/starship/starship.toml

# To change directory using lf
export LFCD=~/.config/zsh/functions/lfcd.sh
if [ -f "$LFCD" ]; then
    source "$LFCD"
fi

export YZCD=~/.config/zsh/functions/yzcd.sh
if [ -f "$YZCD" ]; then
	source "$YZCD"
fi

source <(zoxide init zsh)
