 #!/usr/bin/env bash

set -euo pipefail

echo "======================================"
echo " DOH Office Linux Mint Deployment "
echo " XFCE + Optimized Plasma (4GB Ready) "
echo "======================================"

log() {
echo ""
echo ">>> $1"
}

# --------------------------------------------------

# 1️⃣ System Update

# --------------------------------------------------

log "[1/10] Updating system..."

sudo apt update
sudo apt upgrade -y

# --------------------------------------------------

# 2️⃣ Base System Packages

# --------------------------------------------------

log "[2/10] Installing core packages..."

sudo apt install -y 
curl 
wget 
openssh-server 
xrdp 
cups 
cups-browsed 
printer-driver-all 
bluez 
blueman 
flatpak 
snapd

# Enable essential services

sudo systemctl enable ssh
sudo systemctl enable xrdp
sudo systemctl enable cups
sudo systemctl enable bluetooth

sudo systemctl start ssh
sudo systemctl start xrdp
sudo systemctl start cups
sudo systemctl start bluetooth

# Add user to printer admin group

sudo usermod -aG lpadmin $USER

# --------------------------------------------------

# 3️⃣ Install KDE Plasma (Lightweight Profile)

# --------------------------------------------------

log "[3/10] Installing KDE Plasma (optimized)..."

sudo apt install -y 
kde-standard 
kde-plasma-desktop 
plasma-widgets-addons

# Disable heavy indexing (saves RAM)

if command -v balooctl >/dev/null 2>&1; then
balooctl disable || true
fi

# --------------------------------------------------

# 4️⃣ Flatpak Setup

# --------------------------------------------------

log "[4/10] Configuring Flatpak..."

flatpak remote-add --if-not-exists flathub 
https://flathub.org/repo/flathub.flatpakrepo

# --------------------------------------------------

# 5️⃣ Install Applications

# --------------------------------------------------

log "[5/10] Installing Brave, OnlyOffice, Bottles..."

flatpak install -y flathub 
com.brave.Browser 
org.onlyoffice.desktopeditors 
com.usebottles.bottles

# --------------------------------------------------

# 6️⃣ Install Remmina (Remote Desktop Client)

# --------------------------------------------------

log "[6/10] Installing Remmina..."

sudo snap install remmina

# --------------------------------------------------

# 7️⃣ Install Syncthing

# --------------------------------------------------

log "[7/10] Installing Syncthing..."

sudo apt install -y syncthing

# Enable user service (safe mode)

systemctl --user daemon-reload || true
systemctl --user enable syncthing || true

# --------------------------------------------------

# 8️⃣ Install CasaOS (Optional Server Feature)

# --------------------------------------------------

log "[8/10] Installing CasaOS..."

curl -fsSL https://get.casaos.io | sudo bash

# --------------------------------------------------

# 9️⃣ Performance Optimization for 4GB PCs

# --------------------------------------------------

log "[9/10] Applying light optimizations..."

# Reduce swappiness (better for low RAM)

echo "vm.swappiness=10" | sudo tee /etc/sysctl.d/99-swappiness.conf
sudo sysctl -p /etc/sysctl.d/99-swappiness.conf

# Clean package cache

sudo apt autoremove -y
sudo apt clean

# --------------------------------------------------

# 🔟 Final Message

# --------------------------------------------------

echo ""
echo "======================================"
echo " ✅ Deployment Complete!"
echo ""
echo " Services Enabled:"
echo " - SSH"
echo " - XRDP"
echo " - CUPS (Printing)"
echo " - Bluetooth"
echo " - Syncthing"
echo ""
echo " Plasma optimized for 4GB RAM."
echo " Reboot recommended."
echo "======================================"

