#===============================================================================
# Dotfiles Makefile - Easy dotfiles setup for multiple platforms
#===============================================================================

# Default target shows help
.DEFAULT_GOAL := help

#===============================================================================
# Configuration Variables
#===============================================================================

# Directory of this Makefile
ROOT_DIR = $(shell dirname $(realpath $(firstword $(MAKEFILE_LIST))))

# Required system packages
PKGS = zsh tmux curl clang cmake

# ZSH configuration paths
ZSH_OMZ = $(HOME)/.oh-my-zsh
ZSH_SH = $(ZSH_OMZ)/custom/plugins/zsh-syntax-highlighting
ZSH_AS = $(ZSH_OMZ)/custom/plugins/zsh-autosuggestions
ZSH_PL = $(ZSH_OMZ)/themes/powerlevel10k

# VIM configuration paths
VIM_DIR = $(HOME)/.vim_runtime
VIM_VUN = $(HOME)/.vim/bundle/Vundle.vim
VIM_AC = $(HOME)/.vim/bundle/YouCompleteMe/install.py
VIM_CONFIG = $(HOME)/.vim_runtime/my_configs.vim

# TMUX configuration paths
TMUX_DIR = $(HOME)/.tmux

#===============================================================================
# Platform Installation Targets
#===============================================================================

.PHONY: ubuntu amazon-linux macos
ubuntu: init-ubuntu tmux zsh  ## Install dotfiles on Ubuntu
	@echo -e '\n✅ Ubuntu installation complete!'

amazon-linux: init-amazon-linux tmux zsh  ## Install dotfiles on Amazon Linux
	@echo -e '\n✅ Amazon Linux installation complete!'

macos:  ## Install dotfiles on macOS (runs brew.sh script)
	@echo "🍺 Setting up macOS environment..."
	@chmod +x $(ROOT_DIR)/brew.sh
	@$(ROOT_DIR)/brew.sh
	@echo -e '\n✅ macOS setup complete!'

#===============================================================================
# System Package Installation
#===============================================================================

.PHONY: init-ubuntu init-amazon-linux
init-ubuntu:  ## Install system packages on Ubuntu
	@echo "📦 Updating Ubuntu packages..."
	@sudo apt update -y
	@sudo apt upgrade -y
	@sudo apt install $(PKGS) -y
	@sudo apt install powerline fonts-powerline -y
	@echo -e '\n✅ Done updating Ubuntu packages!'

init-amazon-linux:  ## Install system packages on Amazon Linux
	@echo "📦 Updating Amazon Linux packages..."
	@sudo yum update -y
	@sudo yum upgrade -y
	@sudo yum install $(PKGS) -y
	@echo "🐍 Installing powerline..."
	@pip3.8 install powerline-status
	@echo "🔤 Installing powerline fonts..."
	@git clone https://github.com/powerline/fonts.git fonts-powerline --depth=1
	@./fonts-powerline/install.sh
	@rm -rf fonts-powerline
	@echo -e '\n✅ Done updating Amazon Linux packages!'

#===============================================================================
# Individual Component Installation
#===============================================================================

.PHONY: zsh vim tmux all clean
all: zsh vim tmux  ## Install all components (zsh, vim, tmux)

zsh: | oh-my-zsh $(ZSH_SH) $(ZSH_AS) $(ZSH_PL)  ## Install and configure ZSH with Oh My Zsh
	@echo "🐚 Configuring ZSH..."
	@cp $(ROOT_DIR)/.zshrc $(HOME)
	@cp $(ROOT_DIR)/.p10k.zsh $(HOME)
	@echo -e '\n✅ Done setting up ZSH!'

vim: | $(VIM_DIR) $(VIM_VUN) $(VIM_AC)  ## Install and configure VIM with plugins
	@echo "⚡ Configuring VIM..."
	@cp $(ROOT_DIR)/vim/onedark.vim $(VIM_DIR)/sources_non_forked/lightline.vim/autoload/lightline/colorscheme
	@cp $(ROOT_DIR)/vim/my_configs.vim $(VIM_DIR)
	@cp $(ROOT_DIR)/vim/htmldjango.snippets $(VIM_DIR)/sources_non_forked/vim-snippets/snippets/
	@echo -e '\n✅ Done setting up VIM!'

tmux: | $(TMUX_DIR)  ## Install and configure TMUX
	@echo "📺 Configuring TMUX..."
	@cp $(ROOT_DIR)/.tmux.conf.local $(HOME)
	@echo -e '\n✅ Done setting up TMUX!'

#===============================================================================
# Component Dependencies (Private Targets)
#===============================================================================

# Install Oh My Zsh
oh-my-zsh:
	@echo "📥 Installing Oh My Zsh..."
	@if [ ! -d $(ZSH_OMZ) ]; then \
		curl -Lo install.sh https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh; \
		sh ./install.sh --unattended; \
		rm ./install.sh; \
	else \
		echo "Oh My Zsh already installed"; \
	fi

# Install ZSH syntax highlighting plugin
$(ZSH_SH):
	@echo "🎨 Installing ZSH syntax highlighting..."
	@git clone https://github.com/zsh-users/zsh-syntax-highlighting.git $@

# Install ZSH autosuggestions plugin
$(ZSH_AS):
	@echo "💡 Installing ZSH autosuggestions..."
	@git clone https://github.com/zsh-users/zsh-autosuggestions $@

# Install Powerlevel10k theme
$(ZSH_PL):
	@echo "⚡ Installing Powerlevel10k theme..."
	@git clone https://github.com/romkatv/powerlevel10k.git $@

# Install VIM runtime
$(VIM_DIR):
	@echo "📥 Installing VIM runtime..."
	@git clone https://github.com/amix/vimrc.git $@ --depth=1
	@sh $@/install_awesome_vimrc.sh

# Install Vundle plugin manager
$(VIM_VUN):
	@echo "🔌 Installing Vundle plugin manager..."
	@git clone https://github.com/VundleVim/Vundle.vim.git $@

# Install VIM autocomplete (YouCompleteMe)
$(VIM_AC):
	@echo "🤖 Installing VIM autocomplete..."
	@vim +PluginInstall +qall
	@$@ --clangd-completer

# Install TMUX configuration
$(TMUX_DIR):
	@echo "📥 Installing TMUX configuration..."
	@(cd $(HOME) && git clone https://github.com/gpakosz/.tmux.git && ln -sf .tmux/.tmux.conf)


#===============================================================================
# Backup/Fetch Utilities
#===============================================================================

.PHONY: backup backup-zsh backup-vim backup-tmux
backup: backup-zsh backup-vim backup-tmux  ## Backup current dotfiles to this repository
	@echo -e '\n✅ Backed up all dotfiles!'

backup-zsh:  ## Backup current .zshrc to repository
	@echo "💾 Backing up ZSH configuration..."
	@cp $(HOME)/.zshrc $(ROOT_DIR)
	@echo 'Backed up .zshrc!'

backup-vim:  ## Backup current VIM configuration to repository
	@echo "💾 Backing up VIM configuration..."
	@cp $(VIM_CONFIG) $(ROOT_DIR)/vim/my_configs.vim
	@echo 'Backed up my_configs.vim!'

backup-tmux:  ## Backup current TMUX configuration to repository
	@echo "💾 Backing up TMUX configuration..."
	@cp $(HOME)/.tmux.conf.local $(ROOT_DIR)
	@echo 'Backed up .tmux.conf.local!'

#===============================================================================
# Maintenance and Utilities
#===============================================================================

.PHONY: clean test help
clean:  ## Remove installed components (use with caution!)
	@echo "🧹 Cleaning up installed components..."
	@read -p "Are you sure you want to remove Oh My Zsh, VIM runtime, and TMUX config? [y/N] " confirm && [ "$$confirm" = "y" ]
	@rm -rf $(ZSH_OMZ) $(VIM_DIR) $(TMUX_DIR)
	@echo "✅ Cleanup complete!"

test:  ## Test installation (shows ROOT_DIR)
	@echo "🔍 Testing installation..."
	@echo "Root directory: $(ROOT_DIR)"
	@echo "✅ Test complete!"

help:  ## Show this help message
	@echo "🔧 Dotfiles Setup - Available Commands:"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'
	@echo ""
	@echo "📚 Quick Start:"
	@echo "  make ubuntu        # Setup on Ubuntu"
	@echo "  make amazon-linux  # Setup on Amazon Linux"  
	@echo "  make macos         # Setup on macOS"
	@echo "  make all           # Install all components"
	@echo ""
	@echo "🔧 Individual Components:"
	@echo "  make zsh           # Setup ZSH only"
	@echo "  make vim           # Setup VIM only"
	@echo "  make tmux          # Setup TMUX only"
	@echo ""
