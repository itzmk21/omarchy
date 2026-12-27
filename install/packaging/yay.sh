cd ~/.cache
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si

mapfile -t yaypackages < <(grep -v '^#' "$OMARCHY_INSTALL/yay.packages" | grep -v '^$')
yay -S --needed "${yaypackages[@]}"
