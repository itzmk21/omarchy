if [[ -n ${OMARCHY_ONLINE_INSTALL:-} ]]; then
  sudo pacman -S --needed --noconfirm base-devel

  sudo cp -f ~/.local/share/omarchy/default/pacman.conf /etc/pacman.conf
  sudo cp -f ~/.local/share/omarchy/default/mirrorlist /etc/pacman.d/mirrorlist

  sudo pacman -Syyu --noconfirm

  # Install build tools
  sudo pacman -S --needed --noconfirm base-devel
fi
