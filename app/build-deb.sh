#!/bin/bash
# Build the Gambas Playground's Debian package: gsh-app-playground_<version>_all.deb in this folder.
#
#   ./build-deb.sh [version]     the version: the argument, else the file VERSION
#
# The names every optional app of the gsh desktop follows: package gsh-app-<name>, command gsh_<name>, menu entry
# gsh-<name>.desktop, settings ~/.gshdesktop/config/gsh_<name>.conf.
#
#   bin/gsh_playground           -> /usr/bin
#   share/gsh-playground.desktop -> /usr/share/applications
#   share/gsh-playground.svg     -> /usr/share/icons/hicolor/scalable/apps
#
# Copyright (C) 2026 Brian G - GNU General Public License version 2 or later, see LICENSE
# SPDX-License-Identifier: GPL-2.0-or-later

set -e
cd "$(dirname "$0")"
VERSION="${1:-$(cat VERSION)}"
NAME=gsh-app-playground
DEB="${NAME}_${VERSION}_all.deb"
ROOT=$(mktemp -d "${TMPDIR:-/tmp}/$NAME-deb.XXXXXX")
trap 'rm -rf "$ROOT"' EXIT
chmod 755 "$ROOT"                                       # (mktemp makes it private; dpkg would copy that)
umask 022

install -d "$ROOT/DEBIAN" "$ROOT/usr/bin" "$ROOT/usr/share/applications" "$ROOT/usr/share/icons/hicolor/scalable/apps" \
    "$ROOT/usr/share/doc/$NAME"
sed "s#@VERSION@#$VERSION#" bin/gsh_playground > "$ROOT/usr/bin/gsh_playground"
chmod 755 "$ROOT/usr/bin/gsh_playground"
sed "s#@BINDIR@#/usr/bin#g" share/gsh-playground.desktop > "$ROOT/usr/share/applications/gsh-playground.desktop"
install -m 644 share/gsh-playground.svg "$ROOT/usr/share/icons/hicolor/scalable/apps/"
cat > "$ROOT/usr/share/doc/$NAME/copyright" <<EOF
Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/
Upstream-Name: gambas-playground-examples
Source: https://github.com/justlostintime/gambas-playground-examples

Files: *
Copyright: 2026 Brian G
License: GPL-2.0-or-later
 On Debian systems the full text of the GNU General Public License version 2 is in
 /usr/share/common-licenses/GPL-2.
EOF
cat > "$ROOT/DEBIAN/control" <<EOF
Package: $NAME
Version: $VERSION
Architecture: all
Maintainer: Brian G <https://github.com/justlostintime>
Section: devel
Priority: optional
Homepage: https://github.com/justlostintime/gambas-playground-examples
Installed-Size: $(du -sk "$ROOT/usr" | cut -f1)
Depends: $(grep -v '^#' DEPENDS | grep . | paste -sd, - | sed 's/,/, /g')
Description: Gambas Playground: browse, change and run small Gambas programs
 The 108 examples of the Gambas Playground, a website that is gone, most of them by Charlie Ogier: from A to Z or in
 a suggested learning order, the code beside its result. Each can be changed, run and set back to the original. The
 examples are fetched from the internet when they are opened, and kept.
EOF
for s in postinst postrm; do
    cat > "$ROOT/DEBIAN/$s" <<'END'
#!/bin/sh
set -e
if command -v gtk-update-icon-cache > /dev/null; then
    gtk-update-icon-cache -q -t /usr/share/icons/hicolor || true
fi
END
    chmod 755 "$ROOT/DEBIAN/$s"
done
fakeroot dpkg-deb --build -Zxz "$ROOT" "$DEB" > /dev/null
echo "built $DEB"
