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

# NetworkManager must be the only network manager (KDE's network applet needs it).
# archinstall's "Copy ISO network configuration" option enables systemd-networkd,
# which then runs a second DHCP client on the same interfaces (duplicate IPs/routes).
# Only disable here (no --now) so the network stays up for the remaining steps.
if systemctl is-enabled systemd-networkd.service >/dev/null 2>&1
    disable_service \
        systemd-networkd.service \
        systemd-networkd.socket \
        systemd-networkd-varlink.socket \
        systemd-networkd-resolve-hook.socket \
        systemd-networkd-wait-online.service
    echo "systemd-networkd disabled. Reboot after the install so only NetworkManager manages the network."
end

# Set fish as default shell
set fish_path (command -v fish)
if test -n "$fish_path" -a "$fish_path" != "$SHELL"
    chsh -s "$fish_path" --
end

echo
