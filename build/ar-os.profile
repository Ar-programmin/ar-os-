profile="AR-OS v0.4.1.1 x86_64"
arch="x86_64"
kernel_cmdline="quiet nomodeset"

packages="\
  alpine-base \
  alpine-conf \
  linux-lts \
  e2fsprogs \
  dosfstools \
  partx \
  sfdisk \
  util-linux \
  xorg-server \
  xinit \
  openbox \
  tint2 \
  pcmanfm \
  xterm \
  xmessage \
  dialog \
  procps \
"

services="networking acpid"
