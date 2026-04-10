#!/bin/bash

# Отримуємо абсолютний шлях до папки зі скриптом, де б ми не знаходились
DOTFILES_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

echo "Встановлюю базові інструменти..."
sudo pacman -S --needed base-devel git -y

# 1. Встановлення yay (якщо ще немає)
if ! command -v yay &> /dev/null; then
    echo "Yay не знайдено. Починаю встановлення..."
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    cd /tmp/yay
    makepkg -si --noconfirm
    cd "$DOTFILES_DIR" # Повертаємось назад
fi

echo "Встановлюю niri та софт..."
# Встановлюємо все через yay (він підтримує і AUR, і офіційні репозиторії)
yay -S --needed niri noctalia-shell alacritty fuzzel swaybg firefox \
ttf-jetbrains-mono-nerd xwayland-satellite -y

# 2. Створення папки для конфігів
mkdir -p ~/.config

# 3. Прив'язка конфігів (Symlinks)
echo "Налаштовую символьні посилання..."

# Створюємо лінк на папку niri
ln -sf "$DOTFILES_DIR/niri" ~/.config/niri

# Створюємо лінк на файл .zshrc (переконайся, що він є в папці dotfiles)
if [ -f "$DOTFILES_DIR/.zshrc" ]; then
    ln -sf "$DOTFILES_DIR/.zshrc" ~/.zshrc
    echo "Лінк для .zshrc створено."
else
    echo "Попередження: файл .zshrc не знайдено в $DOTFILES_DIR"
fi

echo "Готово! Тепер можна запускати niri."
