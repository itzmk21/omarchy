#!/usr/bin/env bash

set -u

# Package file locations
PACKAGE_FILE="$OMARCHY_INSTALL/yay.packages"
FAILED_FILE="$OMARCHY_INSTALL/failed-packages.txt"

# Check package list
if [[ ! -f "$PACKAGE_FILE" ]]; then
  echo "ERROR: Package list not found: $PACKAGE_FILE"
  exit 1
fi

# Authenticate sudo once
sudo -v || exit 1

# Install yay
mkdir -p ~/.cache
cd ~/.cache

if ! command -v yay >/dev/null 2>&1; then
  if [[ ! -d yay ]]; then
    git clone https://aur.archlinux.org/yay.git
  fi

  cd yay
  makepkg -si --noconfirm
  cd ..
else
  echo "yay is already installed."
fi

# Update system
yay -Syyu --noconfirm

# Read packages
mapfile -t yaypackages < <(
  grep -v '^#' "$PACKAGE_FILE" | grep -v '^$'
)

# Reset failed packages file
: >"$FAILED_FILE"

total=${#yaypackages[@]}
count=0

echo "Starting installation of $total packages..."

# Install packages individually
for package in "${yaypackages[@]}"; do
  ((count += 1))

  echo
  echo "[$count/$total] Installing $package"

  if yay -S --needed --noconfirm --answerdiff=None --answerclean=None --answeredit=None --answerupgrade=None --noremovemake "$package"; then
    echo "SUCCESS: $package"
  else
    echo "FAILED: $package"
    echo "$package" >>"$FAILED_FILE"
  fi
done

echo
echo "======================================"
echo "Package installation complete!"
echo "Total: $total"
echo "Failed: $(wc -l <"$FAILED_FILE")"
echo "Failed packages: $FAILED_FILE"
echo "======================================"
