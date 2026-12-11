#!/bin/sh
# Beach Brawl Server auf dem Raspberry Pi einrichten (Raspberry Pi OS 64 Bit).
#   curl -fsSL https://raw.githubusercontent.com/PhilippHaumacher/beach-brawl-server/main/install.sh | sh
set -e
REPO=https://raw.githubusercontent.com/PhilippHaumacher/beach-brawl-server/main
if [ "$(dpkg --print-architecture)" != "arm64" ]; then
	echo "Das Paket gibt es nur für 64-Bit (arm64). Bitte Raspberry Pi OS (64-bit) installieren." >&2
	exit 1
fi
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL "$REPO/beach-brawl.gpg" | sudo tee /etc/apt/keyrings/beach-brawl.gpg >/dev/null
echo "deb [arch=arm64 signed-by=/etc/apt/keyrings/beach-brawl.gpg] $REPO stable main" | sudo tee /etc/apt/sources.list.d/beach-brawl.list >/dev/null
sudo apt-get update
sudo apt-get install -y beach-brawl-server
echo
echo "Fertig. Der Server läuft jetzt im Hintergrund und startet mit dem Pi."
echo "Stand ansehen:  beach-brawl-status"
