#!/usr/bin/env bash
set -euo pipefail

# Basic UFW firewall setup for Arch-based systems (Arch, Manjaro)

# Make sure the script is run as root (or via sudo)
if [[ "$EUID" -ne 0 ]]; then
  echo "Please run this script as root (e.g. sudo ./setup_firewall.sh)" >&2
  exit 1
fi

# Check if ufw is installed; if not, install it with pacman
if ! command -v ufw >/dev/null 2>&1; then
  echo "[*] ufw is not installed. Installing ufw with pacman..."
  pacman -S --noconfirm --needed ufw
fi

# Enable and start the ufw systemd service
echo "[*] Enabling and starting ufw.service..."
systemctl enable --now ufw.service

# Reset ufw to a clean state (removes old rules)
echo "[*] Resetting ufw rules to a clean state..."
ufw --force reset

# Set default policies: deny all incoming, allow all outgoing
echo "[*] Setting default policies: deny incoming, allow outgoing..."
ufw default deny incoming
ufw default allow outgoing

# Allow SSH so you don't lock yourself out of a remote machine
echo "[*] Allowing SSH (port 22) so remote access keeps working..."
ufw allow OpenSSH || ufw allow 22/tcp


# Enable the firewall (activate rules)
echo "[*] Enabling ufw..."
ufw --force enable

# Show the final firewall status
echo "[*] Current ufw status:"
ufw status verbose

echo "[*] Firewall setup complete."
