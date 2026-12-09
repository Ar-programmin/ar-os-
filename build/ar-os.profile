# AR-OS v0.5 build profile
profile="AR-OS v0.5 x86_64"
arch="x86_64"
kernel_cmdline="quiet"

packages="\
  alpine-base \
  alpine-conf \
  linux-lts \
  openbox \
  tint2 \
  pcmanfm \
  feh \
  conky \
  yad \
  xorg-server \
  xinit \
  xterm \
  dialog \
  procps \
"

services="networking acpid"
