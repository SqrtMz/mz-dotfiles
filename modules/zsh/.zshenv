export QT_QPA_PLATFORMTHEME="qt6ct"
export ELECTRON_OZONE_PLATFORM_HINT="auto"
export MANGOHUD="1"
export ROCM_PATH="/opt/rocm"
export HSA_OVERRIDE_GFX_VERSION="10.3.0"
export VCPKG_ROOT="/home/$USER/.local/share/vcpkg"
export SSH="kitty +kitten ssh"
export EDITOR=nvim
export GTK_USE_PORTAL=1

export XDG_CONFIG_HOME="/home/$USER/.config"
export XDG_DATA_HOME="/home/$USER/.local/share"
export XDG_BIN_HOME="/home/$USER/.local/bin"
export XDG_CACHE_HOME="/home/$USER/.cache"
export XDG_STATE_HOME="/home/$USER/.local/state"

export XCURSOR_SIZE="20"
export XCURSOR_THEME="Bibata-Original-Classic"

export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
export ZSH="/home/$USER/mz-dotfiles/modules/zsh/ohmyzsh"
export ZSH_CACHE_DIR="$XDG_CACHE_HOME/oh-my-zsh"
export ZSH_CUSTOM="/home/$USER/mz-dotfiles/modules/zsh"
		
# Make system functions available to zsh
() {
  setopt LOCAL_OPTIONS CASE_GLOB EXTENDED_GLOB

  local system_fpaths=(
      # Package default
      /usr/share/zsh/site-functions(/-N)

      # Debian
      /usr/share/zsh/functions/**/*(/-N)
      /usr/share/zsh/vendor-completions/(/-N)
      /usr/share/zsh/vendor-functions/(/-N)
  )
  fpath=(${fpath} ${system_fpaths})
}