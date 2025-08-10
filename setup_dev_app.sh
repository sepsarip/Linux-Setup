#!/bin/bash

echo "Starting FULL Developer & Daily Driver Setup"
echo "Install dev tools, browsers, notes, gaming, and more."

# Update system
sudo apt update && sudo apt upgrade -y

# Basic tools
sudo apt install -y git curl wget unzip zsh htop neofetch tree net-tools jq httpie python3 python3-pip python3-venv

# Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
chsh -s $(which zsh)

# Zsh plugins
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
curl -fsSL https://raw.githubusercontent.com/agkozak/zsh-z/master/zsh-z.plugin.zsh -o ~/.oh-my-zsh/custom/plugins/z/z.plugin.zsh

# Set theme & plugins
sed -i 's/ZSH_THEME=".*"/ZSH_THEME="bureau"/' ~/.zshrc
sed -i 's/plugins=(\(.*\))/plugins=(git z zsh-syntax-highlighting zsh-autosuggestions \1)/' ~/.zshrc

# VS Code
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor | sudo tee /usr/share/keyrings/vscode.gpg > /dev/null
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/vscode.gpg] https://packages.microsoft.com/repos/code stable main" | sudo tee /etc/apt/sources.list.d/vscode.list
sudo apt update
sudo apt install -y code

# Docker
sudo apt install -y ca-certificates curl gnupg
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo usermod -aG docker $USER
sudo systemctl enable docker

# Node.js via nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
source ~/.zshrc
nvm install --lts
nvm use --lts
nvm alias default lts/*


# Python
pip3 install --upgrade pip

# === Additional Apps ===
echo "Installing daily apps..."

# Brave Browser
curl -fsSLo /tmp/brave-browser-archive-keyring.gpg https://brave.com/static-assets/public/brave-browser-archive-keyring.gpg
sudo install -m 644 /tmp/brave-browser-archive-keyring.gpg /usr/share/keyrings/
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/brave-browser-archive-keyring.gpg] https://brave.com/static-assets/public/browser/apt stable main" | sudo tee /etc/apt/sources.list.d/brave-browser-release.list
sudo apt update
sudo apt install -y brave-browser

# Discord
echo "Installing Discord ..."
wget -O /tmp/discord.deb "https://discord.com/api/download?platform=linux&format=deb"
sudo apt install -y /tmp/discord.deb

# Zoom
echo "Installing zoom ..."
wget -O /tmp/zoom.deb https://zoom.us/client/latest/zoom_amd64.deb
sudo apt install -y /tmp/zoom.deb || (sudo dpkg -i /tmp/zoom.deb && sudo apt install -f -y)

# Install Obsidian via Snap
echo "Installing Obsidian..."
sudo snap install obsidian --classic

# Steam
echo "Installing steam ..."
sudo apt install -y steam

# Spotify
echo "Installing spotify..."
sudo snap install spotify

# OBS Studio
echo "Installing OBS Studio..."
sudo add-apt-repository ppa:obsproject/obs-studio
sudo apt update
sudo apt install obs-studio


# Git config
echo "Setting up Git..."
read -p "Enter your Git name: " git_name
read -p "Enter your Git email: " git_email
git config --global user.name "$git_name"
git config --global user.email "$git_email"
git config --global init.defaultBranch main
git config --global color.ui auto

# Cleanup
sudo apt autoremove -y
sudo apt autoclean

# Done
# === Show versions ===
echo ""
echo "Installed Versions:"
echo "========================"

echo "Zsh:           $(zsh --version)"
echo "Node.js:       $(node --version)"
echo "npm:           $(npm --version)"
echo "Docker:        $(docker --version | head -n1)"
echo "Docker Compose: $(docker compose version | head -n1)"
echo "Python:        $(python3 --version)"
echo "pip:           $(pip3 --version)"
echo "VS Code:       $(code --version 2>/dev/null | head -n1)"
echo "Brave Browser: $(brave-browser --version 2>&1 | head -n1)"
echo "Obsidian:      $(snap list obsidian 2>/dev/null | grep obsidian | awk '{print $2}')"
echo "Zoom:          $(/usr/bin/zoom --version 2>&1 | head -n1 || echo 'installed (version info not available)')"
echo "OBS Studio:    $(obs-studio --version 2>&1 | head -n1 || echo 'installed')"
echo "Steam:         $(snap list steam 2>/dev/null | grep steam | awk '{print $2}')"
echo "Spotify:       $(snap list spotify 2>/dev/null | grep spotify | awk '{print $2}')"
echo "Discord:       $(snap list discord 2>/dev/null | grep discord | awk '{print $2}')"

echo ""
echo "FULL Setup Complete! Reboot to apply Docker group and Zsh as default shell."
echo "Run 'reboot' to finish setup."
