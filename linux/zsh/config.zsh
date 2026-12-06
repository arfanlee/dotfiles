# Themes/Plugins
eval "$(starship init zsh)"

source ~/.config/zsh/functions/aliases.zsh
source ~/.config/zsh/functions/completion.zsh
source ~/.config/zsh/functions/keybindings.zsh
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh/plugins/zsh-abbr/zsh-abbr.zsh

export ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# Add new path
export PATH=$PATH:~/.local/bin

# Set up fzf key bindings
export FZF_DEFAULT_OPTS="--no-scrollbar --border --layout=reverse
						--preview-window 'up,55%'
						--color=prompt:#98BB6C,pointer:#2D4F67,current-bg:#54536D,current-fg:#DCD7BA,gutter:#282828
						--prompt='❯ '
						--bind 'ctrl-/:toggle-preview'
						--bind 'ctrl-u:preview-page-up'
						--bind 'ctrl-d:preview-page-down'"

export FZF_DEFAULT_COMMAND="fd --strip-cwd-prefix --hidden --exclude .git"
export FZF_CTRL_T_OPTS="--header='Find directory/files' --preview '~/.config/lf/cleaner; ~/.config/lf/previewer {}'"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_OPTS="--header='Jump to directory' --preview 'eza --no-quotes --icons --color always {}'"
export FZF_ALT_C_COMMAND="fd --type=d --strip-cwd-prefix --hidden --exclude .git"

# Zoxide custom options
export _ZO_FZF_OPTS="$FZF_DEFAULT_OPTS --header='Jump to directory' --preview='eza -la --no-quotes --icons --color always {2}'"

source <(fzf --zsh)             # Only available in fzf >= 0.48.0
source <(zoxide init zsh)

# To avoid ranger from using default configurations
export RANGER_LOAD_DEFAULT_RC=false

# Setting default apps
export ALTERNATE_EDITOR=""
export EDITOR="emacsclient --create-frame --no-window-system"
export VISUAL="nvim"
export PAGER="bat -p"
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
