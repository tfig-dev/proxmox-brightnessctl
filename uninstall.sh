#!/bin/sh
set -eu

PREFIX="${PREFIX:-/usr/local}"

if [ "$(id -u)" -ne 0 ]; then
    echo "This uninstaller must be run as root." >&2
    exit 1
fi

rm -f "$PREFIX/bin/pveb" "$PREFIX/bin/pve-brightness"
echo "Removed $PREFIX/bin/pveb"
echo "Removed $PREFIX/bin/pve-brightness"
