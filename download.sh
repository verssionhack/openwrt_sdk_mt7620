#!/bin/sh


DOWNLOADER="wget -c"

which aria2c && DOWNLOADER="aria2c -x16 -j16 -c"

[ ! -e "./ncurses-6.4.tar.gz" ] && $DOWNLOADER https://ftp.gnu.org/pub/gnu/ncurses/ncurses-6.4.tar.gz
[ ! -e "./openwrt-sdk-23.05.0-ramips-mt7620_gcc-12.3.0_musl.Linux-x86_64.tar.xz" ] && DOWNLOADER https://downloads.openwrt.org/releases/23.05.0/targets/ramips/mt7620/openwrt-sdk-23.05.0-ramips-mt7620_gcc-12.3.0_musl.Linux-x86_64.tar.xz
