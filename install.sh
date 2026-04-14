#!/bin/bash

# Install oh-my-zsh (non-interactive)
wget https://github.com/ohmyzsh/ohmyzsh/raw/master/tools/install.sh -O - | \
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes zsh || true

# Plugins
zsh -c 'git clone https://github.com/zsh-users/zsh-autosuggestions \
    ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions'

zsh -c 'git clone https://github.com/zsh-users/zsh-syntax-highlighting \
    ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting'

zsh -c 'git clone https://github.com/MichaelAquilina/zsh-you-should-use \
    ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/you-should-use'

# Powerlevel10k theme
zsh -c 'git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
    ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/themes/powerlevel10k'

# Copy your custom .zshrc into place
cp ./.zshrc ~/
cp ./.p10k.zsh ~/
