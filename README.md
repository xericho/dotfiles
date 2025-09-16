# Dotfiles Setup

Easy dotfiles setup for multiple platforms with automated installation scripts.

## Quick Start

Clone this repository and run the appropriate command for your platform:

```bash
git clone https://github.com/xericho/dotfiles.git
cd dotfiles
make help  # Show all available options
```

### Platform Installation

```bash
# Ubuntu/Debian
make ubuntu

# Amazon Linux/RHEL/CentOS  
make amazon-linux

# macOS (installs apps via Homebrew)
make macos
```

### Individual Components

Install specific components independently:

```bash
make all    # Install all components (zsh, vim, tmux)
make zsh    # Setup ZSH with Oh My Zsh and plugins
make vim    # Setup VIM with awesome configuration
make tmux   # Setup TMUX with enhanced configuration
```

## Backup Your Current Settings

Before installation, backup your existing dotfiles:

```bash
make backup        # Backup all current dotfiles
make backup-zsh    # Backup only .zshrc  
make backup-vim    # Backup only VIM config
make backup-tmux   # Backup only TMUX config
```

## What's Included

- **ZSH**: Oh My Zsh with syntax highlighting, autosuggestions, and Powerlevel10k theme
- **VIM**: Awesome VIM configuration with plugins and custom settings  
- **TMUX**: Enhanced TMUX setup with custom key bindings
- **Fonts**: Powerline fonts for terminal enhancement

## System Requirements

### Ubuntu/Debian
- `sudo` access for package installation
- Internet connection for downloading packages

### Amazon Linux/RHEL/CentOS  
- `sudo` access for package installation
- `pip3.8` available for Python packages
- Internet connection for downloads

### macOS
- [Homebrew](https://brew.sh/) (will be installed automatically)
- Internet connection for downloads

## Maintenance

```bash
make clean    # Remove all installed components (use with caution!)
make test     # Test the installation
make help     # Show all available commands
```


## Post-Installation

After installation, you may want to:

1. **Change default shell to ZSH**:
   ```bash
   chsh -s $(which zsh)
   ```

2. **Restart your terminal** or source the new configuration:
   ```bash
   source ~/.zshrc
   ```

3. **Configure Powerlevel10k theme** (if not already done):
   ```bash
   p10k configure
   ```

## Sources and Credits
1. https://github.com/ohmyzsh/ohmyzsh/wiki/Installing-ZSH#how-to-install-zsh-in-many-platforms
2. https://github.com/ohmyzsh/ohmyzsh
3. https://github.com/powerline/fonts
4. https://github.com/zsh-users/zsh-autosuggestions/blob/master/INSTALL.md
5. https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/INSTALL.md
6. https://github.com/romkatv/powerlevel10k#manual
7. https://github.com/gokcehan/lf/wiki/Tutorial
8. https://github.com/amix/vimrc

    ```
    sudo apt install -y clang python3-dev cmake
    ~/.vim/bundle/YouCompleteMe/install.py --clangd-completer
    ```
9. https://github.com/gpakosz/.tmux
10. https://keypirinha.com/download.html
11. https://www.autohotkey.com/
