# Configuration for zsh history behavior (adds NO_APPEND_HISTORY and HIST_FCNTL_LOCK, the rest are the default options)
set_opts=(
  HIST_FCNTL_LOCK HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY
  NO_APPEND_HISTORY NO_EXTENDED_HISTORY NO_HIST_EXPIRE_DUPS_FIRST
  NO_HIST_FIND_NO_DUPS NO_HIST_IGNORE_ALL_DUPS NO_HIST_SAVE_NO_DUPS
)
for opt in "${set_opts[@]}"; do
  setopt "$opt"
done
unset opt set_opts
		
alias -- ff=fastfetch
alias -- mz-browser-peripherals='while true; do sudo chmod a+rw /dev/hidraw*; done'
alias -- mz-delete-unused='pacman -Qtdq | xargs sudo pacman -Rns --noconfirm'
alias -- mz-news='cd ~/mz-dotfiles && home-manager news --flake .#mz && cd'
alias -- mz-switch='~/mz-dotfiles/scripts/mz-switch.sh'
alias -- mz-update='~/mz-dotfiles/scripts/mz-update.sh'

ZSH_THEME=mz

ZSH_COMPDUMP="$XDG_STATE_HOME/zsh/.zcompdump-${HOST}-${ZSH_VERSION}"
HISTFILE="$XDG_STATE_HOME/zsh/.zsh_history"
mkdir -p "$(dirname "$HISTFILE")"

plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main)
ZSH_AUTOSUGGEST_STRATEGY=(history)

if [[ $TERM == "xterm-kitty" ]]
then
	fastfetch
fi