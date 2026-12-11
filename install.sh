#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
SOURCE_DIR="$SCRIPT_DIR/src"
TARGET_DIR="${1:-$HOME}"

ZSH="$TARGET_DIR/.oh-my-zsh"
ZSH_CUSTOM="$ZSH/custom"

# Oh My Zsh
if [[ ! -d $ZSH ]]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
fi

# Powerlevel10k
if [[ ! -d $ZSH_CUSTOM/themes/powerlevel10k ]]; then
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
fi

# Zsh autosuggestions
if [[ ! -d $ZSH_CUSTOM/plugins/zsh-autosuggestions ]]; then
  git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions.git "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

# Zsh syntax highlighting
if [[ ! -d $ZSH_CUSTOM/plugins/zsh-syntax-highlighting ]]; then
  git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

for file in .zshrc .p10k.zsh .tmux.conf; do
  source="$SOURCE_DIR/$file"
  target="$TARGET_DIR/$file"

  if [[ ! -L $target ]]; then
    ln --verbose --symbolic --backup --suffix=".save" "$source" "$target"
    continue
  fi

  if [[ ! $(readlink -f -- "$target") == "$source" ]]; then
    ln --verbose --symbolic --force "$source" "$target"
  fi
done
