FROM debian:latest

WORKDIR /workspace

COPY ./sources.list /etc/apt
COPY ./openwrt-sdk-23.05.0-ramips-mt7620_gcc-12.3.0_musl.Linux-x86_64.tar.xz /tmp/openwrt_sdk.tar.xz
COPY ./ncurses-6.4.tar.gz /tmp/ncurses.tar.gz

RUN mkdir -p /var/cache/apt/archives/partial \
    || [ -d /etc/apt/sources.list.d ] && rm /etc/apt/sources.list.d/* \
    && apt-get update \
    && apt-get install --allow-unauthenticated -y curl aria2 net-tools xz-utils wget rsync perl patch gawk unzip bzip2 git \
    make gcc-mipsel-linux-gnu g++-mipsel-linux-gnu binutils-mipsel-linux-gnu cmake gcc-12 g++-12 \
    libncurses5-dev python3 file python3-distutils-extra libpython3-stdlib pkg-config build-essential \
    ncurses-dev gcc-mips-linux-gnu g++-mips-linux-gnu autoconf gettext libtool-bin \
    && apt clean \
    # && [ -f /tmp/openwrt_sdk.tar.xz ] || aria2c -x16 -j16 -c -d /tmp -o /openwrt_sdk.tar.xz https://downloads.openwrt.org/releases/23.05.0/targets/ramips/mt7620/openwrt-sdk-23.05.0-ramips-mt7620_gcc-12.3.0_musl.Linux-x86_64.tar.xz \
    && tar xf /tmp/openwrt_sdk.tar.xz --strip-components=1 \
    && tar xf /tmp/ncurses.tar.gz -C /tmp && cd /tmp/ncurses-6.4 \
    && ./configure \
      --host=mips-linux-gnu \
      --prefix=/workspace/ncurses-mips-out \
      --with-shared \
      --with-normal \
      --enable-widec \
      --without-debug \
      --without-ada \
      --disable-stripping \
    && make -j32 && make install \
    && ln -s /workspace/ncurses-mips-out/lib/* /workspace/staging_dir/toolchain-mipsel_24kc_gcc-12.3.0_musl/lib \
    && ln -s /usr/include/ncurses.h /workspace/staging_dir/toolchain-mipsel_24kc_gcc-12.3.0_musl/include \
    && ln -s /usr/include/ncurses_dll.h /workspace/staging_dir/toolchain-mipsel_24kc_gcc-12.3.0_musl/include \
    && ln -s /usr/include/curses.h /workspace/staging_dir/toolchain-mipsel_24kc_gcc-12.3.0_musl/include \
    && mkdir -p /workspace/host/bin
    # && aria2c -d /workspace -x16 -j16 -c https://downloads.openwrt.org/releases/23.05.0/targets/ramips/mt7620/openwrt-sdk-23.05.0-ramips-mt7620_gcc-12.3.0_musl.Linux-x86_64.tar.xz

ENV SDK_ROOT=/workspace
ENV STAGING_DIR=$SDK_ROOT/staging_dir
ENV PATH=$PATH:$STAGING_DIR/toolchain-mipsel_24kc_gcc-12.3.0_musl/bin
# ENV CC=mipsel-openwrt-linux-musl-gcc
# ENV CFLAGS="-Os -pipe -mno-branch-likely -mips32r2 -mtune=24kc -msoft-float"

USER root
CMD ["/bin/bash"]
