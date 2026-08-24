#!/usr/bin/env fish

cd (dirname (status --current-filename))
source pkg.fish

install_pacman \
    fish \
    stow \
    git \
    base-devel \
    networkmanager \
    power-profiles-daemon \
    dosfstools \
    nfs-utils \
    unrar

enable_service \
    NetworkManager \
    power-profiles-daemon

# Set fish as default shell
set fish_path (command -v fish)
if test -n "$fish_path" -a "$fish_path" != "$SHELL"
    chsh -s "$fish_path" --
end

echo
