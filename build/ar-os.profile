# AR-OS v0.6 Alpine ISO profile
profile="AR-OS v0.6 x86_64"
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
  librsvg \
  conky \
  yad \
  galculator \
  xorg-server \
  xinit \
  xterm \
  dialog \
  procps \
"

services="networking acpid"
