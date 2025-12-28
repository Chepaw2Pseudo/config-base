#!/bin/bash

# Quitter en cas d'erreur
set -e

# Variables
GITHUB_REPO="https://github.com/Chepaw2Pseudo/config-vimrc.git"
VIMRC_DIR="$HOME/.vim"

echo "Mise à jour des paquets..."
sudo apt update && sudo apt upgrade -y

echo "Installation de vim, git, gcc et python3..."
sudo apt install -y vim git gcc python3 python3-pip

echo "Configuration de la touche Caps Lock en Escape..."
# Vérifie si setxkbmap est installé
if ! command -v setxkbmap &> /dev/null
then
    echo "Installation de setxkbmap..."
    sudo apt install -y x11-xkb-utils
fi
# Transformation temporaire Caps Lock -> Escape
setxkbmap -option caps:escape

# Pour rendre cela permanent
XKB_FILE="$HOME/.Xmodmap"
echo "clear Lock" > $XKB_FILE
echo "keysym Caps_Lock = Escape" >> $XKB_FILE
echo "xmodmap $XKB_FILE" >> $HOME/.profile

echo "Clonage du vimrc depuis GitHub..."
# Supprime l'ancien répertoire si existant
[ -d "$VIMRC_DIR" ] && rm -rf "$VIMRC_DIR"
git clone "$GITHUB_REPO" "$VIMRC_DIR"

echo "Installation terminée. Votre environnement est prêt pour coder !"

