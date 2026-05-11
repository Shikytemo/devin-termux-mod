#!/data/data/com.termux/files/usr/bin/bash

# Devin CLI Termux Mod Installer
# Automatically installs Devin and fixes CA certificates issues for Termux

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}Starting Devin CLI Termux Mod Installation...${NC}"

# Install proot for termux-chroot
echo -e "${YELLOW}Checking for proot (termux-chroot)...${NC}"
if ! command -v termux-chroot &> /dev/null; then
    echo -e "${YELLOW}Installing proot...${NC}"
    pkg install proot -y
else
    echo -e "${GREEN}proot is already installed.${NC}"
fi

# Install original devin
echo -e "${YELLOW}Downloading and installing official Devin CLI...${NC}"
curl -fsSL https://cli.devin.ai/install.sh | bash

# Fix SSL certificates for Rust/reqwest
echo -e "${YELLOW}Applying Termux CA certificate fixes...${NC}"
mkdir -p /data/data/com.termux/files/usr/etc/ssl/certs
ln -sf /data/data/com.termux/files/usr/etc/tls/cert.pem /data/data/com.termux/files/usr/etc/ssl/certs/ca-certificates.crt
ln -sf /data/data/com.termux/files/usr/etc/tls/cert.pem /data/data/com.termux/files/usr/etc/ssl/cert.pem

# Add aliases and PATH to shell configs
echo -e "${YELLOW}Setting up environment variables and aliases...${NC}"

setup_shell() {
    local shell_rc="$1"
    if [ -f "$shell_rc" ]; then
        if ! grep -q 'alias devin="termux-chroot devin"' "$shell_rc"; then
            echo -e '\n# Mod for Devin CLI in Termux' >> "$shell_rc"
            echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$shell_rc"
            echo 'alias devin="termux-chroot devin"' >> "$shell_rc"
            echo -e "${GREEN}Added to $shell_rc${NC}"
        else
            echo -e "${GREEN}Already configured in $shell_rc${NC}"
        fi
    fi
}

setup_shell "$HOME/.bashrc"
setup_shell "$HOME/.zshrc"

echo -e "\n${GREEN}Installation complete!${NC}"
echo -e "Please reload your shell by running:"
echo -e "  ${YELLOW}source ~/.zshrc${NC}  (or source ~/.bashrc)"
echo -e "Then run:"
echo -e "  ${YELLOW}devin login${NC}"