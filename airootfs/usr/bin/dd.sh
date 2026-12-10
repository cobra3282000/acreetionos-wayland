# Scoped to desktop/background only: everything else in org/cinnamon is
# baked in as a dconf system default (see /etc/dconf/db/local.d) so it's
# already correct when the panel first starts, instead of being live-reloaded
# here and racing the running panel/applets. Ported from acreetionos-xlibre PR #2.
dconf load /org/cinnamon/desktop/background/ < /cinnamon.dconf
dconf load /org/gnome/terminal/ < /terminal-settings

# cinnamon-wayland's background renderer (backgroundManager.js) reads
# org.gnome.desktop.background, not org.cinnamon.desktop.background, so the
# wallpaper above must be mirrored here or it never shows under Wayland.
gsettings set org.gnome.desktop.background picture-uri 'file:///usr/share/backgrounds/acreetion.png'
gsettings set org.gnome.desktop.background picture-uri-dark 'file:///usr/share/backgrounds/acreetion.png'
gsettings set org.gnome.desktop.background picture-options 'zoom'

cp /usr/bin/pacman2 /usr/bin/pacman

rm $HOME/.config/autostart/dd.desktop
cp /cinnamon-configs/.bashrc /root

