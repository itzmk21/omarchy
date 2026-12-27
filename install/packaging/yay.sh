mkdir -p ~/.cache
cd ~/.cache
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si
yay -Syyu

mapfile -t packages < <(grep -v '^#' "$OMARCHY_INSTALL/yay.packages" | grep -v '^$')
yay -S --needed --noconfirm "${packages[@]}"
