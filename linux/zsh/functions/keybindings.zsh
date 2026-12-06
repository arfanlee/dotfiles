#!/usr/bin/env zsh
# Zsh keybindings configuration
# References:
# - http://zsh.sourceforge.net/Doc/Release/Zsh-Line-Editor.html
# - http://zsh.sourceforge.net/Doc/Release/Zsh-Line-Editor.html#Zle-Builtins
# - http://zsh.sourceforge.net/Doc/Release/Zsh-Line-Editor.html#Standard-Widgets

# Enable application mode for proper special key handling (arrows, Home, End, etc.)
if (( ${+terminfo[smkx]} && ${+terminfo[rmkx]} )); then
  function zle-line-init() {
    echoti smkx
  }
  function zle-line-finish() {
    echoti rmkx
  }
  zle -N zle-line-init
  zle -N zle-line-finish
fi

# Use emacs key bindings (use `bindkey -v` for vi mode)
bindkey -e

# Define keymaps for consistent bindings across all modes
local -a kmaps=(emacs viins vicmd)

# [PageUp] - go up one line in history
if [[ -n "${terminfo[kpp]}" ]]; then
  for km in $kmaps; do
    bindkey -M $km "${terminfo[kpp]}" up-line-or-history
  done
fi

# [PageDown] - go down one line in history
if [[ -n "${terminfo[knp]}" ]]; then
  for km in $kmaps; do
    bindkey -M $km "${terminfo[knp]}" down-line-or-history
  done
fi

# [Up Arrow] - fuzzy search history backward (with prefix matching)
if [[ -n "${terminfo[kcuu1]}" ]]; then
  autoload -U up-line-or-beginning-search
  zle -N up-line-or-beginning-search

  for km in $kmaps; do
    bindkey -M $km "${terminfo[kcuu1]}" up-line-or-beginning-search
  done
  bindkey '^P' up-line-or-beginning-search
fi

# [Down Arrow] - fuzzy search history forward (with prefix matching)
if [[ -n "${terminfo[kcud1]}" ]]; then
  autoload -U down-line-or-beginning-search
  zle -N down-line-or-beginning-search

  for km in $kmaps; do
    bindkey -M $km "${terminfo[kcud1]}" down-line-or-beginning-search
  done
  bindkey '^N' down-line-or-beginning-search
fi

# [Home] - go to beginning of line
if [[ -n "${terminfo[khome]}" ]]; then
  for km in $kmaps; do
    bindkey -M $km "${terminfo[khome]}" beginning-of-line
  done
fi

# [End] - go to end of line
if [[ -n "${terminfo[kend]}" ]]; then
  for km in $kmaps; do
    bindkey -M $km "${terminfo[kend]}" end-of-line
  done
fi

# [Ctrl-A] - go to beginning of line
bindkey '^A' beginning-of-line

# [Ctrl-E] - go to end of line
bindkey '^E' end-of-line

# [Ctrl-Right Arrow] - move forward one word
for km in $kmaps; do
  bindkey -M $km '^[[1;5C' forward-word
done

# [Ctrl-Left Arrow] - move backward one word
for km in $kmaps; do
  bindkey -M $km '^[[1;5D' backward-word
done

# [Shift-Tab] - move through completion menu backwards
if [[ -n "${terminfo[kcbt]}" ]]; then
  for km in $kmaps; do
    bindkey -M $km "${terminfo[kcbt]}" reverse-menu-complete
  done
fi

# [Backspace] - delete character backward
for km in $kmaps; do
  bindkey -M $km '^?' backward-delete-char
done

# [Delete] - delete character forward
if [[ -n "${terminfo[kdch1]}" ]]; then
  for km in $kmaps; do
    bindkey -M $km "${terminfo[kdch1]}" delete-char
  done
else
  # Fallback for terminals without terminfo entry
  for km in $kmaps; do
    bindkey -M $km '^[[3~' delete-char
  done
fi

# [Ctrl-Backspace] - delete word backward
for km in $kmaps; do
  bindkey -M $km '^H' backward-kill-word
done

# [Ctrl-Delete] - delete word forward
for km in $kmaps; do
  bindkey -M $km '^[[3;5~' kill-word
done

# Edit Command Line in $EDITOR
autoload -U edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

## Custom Widgets

# File Manager Integration (lf/yazi)
function lfcd-widget() {
  lfcd; zle reset-prompt
}

function yzcd-widget() {
  yazicd; zle reset-prompt
}

zle -N lfcd-widget
zle -N yzcd-widget

# [Ctrl-O] - open file manager (lf for kitty/ghostty, yazi otherwise)
if [[ "$TERM" == "xterm-kitty" || "$TERM" == "xterm-ghostty" || "$TERM" == "tmux-256color" || "$TERM" == "xterm-256color" ]]; then
  bindkey '^O' lfcd-widget
else
  bindkey '^O' yzcd-widget
fi

# Prepend doas to previous command
function prepend-doas() {
  if [[ $BUFFER != "doas "* ]]; then
    local last_cmd="${history[$((HISTCMD-1))]}"
    BUFFER="doas $last_cmd"
    CURSOR=$#BUFFER
  fi
}

zle -N prepend-doas
# [Alt-S] - prepend doas to last command
bindkey '\es' prepend-doas
