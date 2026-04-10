#!/bin/bash

# 1. Оновлення системи та встановлення niri + залежностей
echo "Встановлюю niri та необхідні пакети..."

sudo pacman -S --needed base-devel git
git clone https://aur.archlinux.org/yay.git /tmp/yay
cd /tmp/yay
makepkg -si --noconfirm
cd ~

yay -S niri noctalia-shell

sudo pacman -S alacritty fuzzel swaybg firefox ttf-jetbrains-mono-nerd xwayland-satellite

# 2. Створення папки для конфігів, якщо її немає
mkdir -p ~/.config

# 3. Прив'язка конфігів (Symlinks)
# Використовуємо повний шлях до папки, де ви склонували репо
DOTFILES_DIR=$(pwd)

echo "Налаштовую символьні посилання..."
ln -sf "$DOTFILES_DIR/niri" ~/.config/niri
ln -sf "$DOTFILES_DIR" ~/.zshrc

# Додайте сюди інші конфіги за потреби, наприклад:
# ln -sf "$DOTFILES_DIR/waybar" ~/.config/waybar

echo "Готово! Тепер можна запускати niri."








