# Install

```bash
sudo apt install i3 i3blocks picom vim maim scrot nnn cmus qutebrowser hsetroot i3lock brightnessctl alsa-utils diodon rclone imagemagick build-essential libx11-dev libfontconfig1-dev libfreetype6-dev x11proto-dev xorg-dev libxft-dev git fish lm-sensors
```

```bash
cd ~/dots-backup
cp -r .config/* ~/.config/
cp .Xresources ~/.Xresources
cp .vimrc ~/.vimrc
cp .wallpaper/wallpaper.png ~/.wallpaper.png
cp .wallpaper/lock.png ~/.lock.png
```

```bash
cd ~/dots-backup/st
sudo make clean install
```

```bash
xrdb ~/.Xresources
i3-msg reload
```
