# AR-OS v0.5.1 Alpine ISO package profile
profile="AR-OS v0.5.1 x86_64"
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
  galculator \
  xorg-server \
  xinit \
  xterm \
  dialog \
  procps \
"

services="networking acpid"
