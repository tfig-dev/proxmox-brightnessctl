#!/bin/sh
set -eu

PREFIX="${PREFIX:-/usr/local}"
SRC_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

if [ "$(id -u)" -ne 0 ]; then
    echo "This installer must be run as root." >&2
    exit 1
fi

install -d "$PREFIX/bin"
install -m 0755 "$SRC_DIR/pveb" "$PREFIX/bin/pveb"
install -m 0755 "$SRC_DIR/pve-brightness" "$PREFIX/bin/pve-brightness"

echo "Installed $PREFIX/bin/pveb"
echo "Installed compatibility wrapper $PREFIX/bin/pve-brightness"
echo "Try: pveb status"
