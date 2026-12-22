#!/bin/sh
# Compile Réaliste Crystal dans Docker (debian:bookworm), avec rgbds 1.0.3 (binaire Linux de https://github.com/gbdev/rgbds/releases).
# Depuis la racine du dépôt, l'archive rgbds posée dans realiste/rgbds-1.0.3.tar.xz (non suivie par git) :
#   docker run --rm --memory=2g -v "$PWD:/src" debian:bookworm sh /src/realiste/build_docker.sh
# Sous Git Bash (Windows), préfixer par MSYS_NO_PATHCONV=1.
set -e
apt-get update -qq && apt-get install -y -qq make gcc libpng-dev xz-utils python3 >/dev/null
mkdir -p /opt/rgbds && tar -xJf /src/realiste/rgbds-1.0.3.tar.xz -C /opt/rgbds
cd /src && PATH="$(dirname $(find /opt/rgbds -name rgbasm)):$PATH" make -j4 crystal 2>&1 | tail -15
ls -la *.gbc
