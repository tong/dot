autoload -U up-line-or-beginning-search
autoload -U down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

# Start typing + [Up]/[Down] - search history for lines starting with the typed prefix.
# terminfo gives the application-mode sequence (^[OA), but zsh leaves the terminal
# in normal mode, where it sends ^[[A. Bind both.
for km in emacs viins vicmd; do
    for seq in "${terminfo[kcuu1]}" '^[[A'; do
        [[ -n "$seq" ]] && bindkey -M $km "$seq" up-line-or-beginning-search
    done
    for seq in "${terminfo[kcud1]}" '^[[B'; do
        [[ -n "$seq" ]] && bindkey -M $km "$seq" down-line-or-beginning-search
    done
done
unset km seq

# [Home] - Go to beginning of line
if [[ -n "${terminfo[khome]}" ]]; then
    bindkey "${terminfo[khome]}" beginning-of-line  
    bindkey -M viins "${terminfo[khome]}" beginning-of-line
    bindkey -M vicmd "${terminfo[khome]}" beginning-of-line
fi
# [End] - Go to end of line
if [[ -n "${terminfo[kend]}" ]]; then
    bindkey "${terminfo[kend]}" end-of-line   
    bindkey -M viins "${terminfo[kend]}"  end-of-line
    bindkey -M vicmd "${terminfo[kend]}"  end-of-line
fi

# [Shift-Tab] - move through the completion menu backwards
if [[ -n "${terminfo[kcbt]}" ]]; then
    bindkey "${terminfo[kcbt]}" reverse-menu-complete  
    bindkey -M viins "${terminfo[kcbt]}" reverse-menu-complete
    bindkey -M vicmd "${terminfo[kcbt]}" reverse-menu-complete
fi

# Edit the current command line in $EDITOR
autoload -U edit-command-line
zle -N edit-command-line
bindkey '^g' edit-command-line

# Exit zsh if command line is empty, otherwise clear it
exit_zsh() {
  if [[ -z "$LBUFFER" ]]; then
    exit
  else
   zle .send-break
  fi
} 
zle -N exit_zsh
bindkey '^D' exit_zsh

bindkey -M viins '^A' beginning-of-line
bindkey -M viins '^E' end-of-line

## Open lfcd
bindkey -s '^o' 'lfcd\n'
