#!/bin/sh
set -e

# Fetch the latest Xray-core version using GitHub API
LATEST_VERSION=$(curl -s https://api.github.com/repos/XTLS/Xray-core/releases/latest | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/')

if [ -z "$LATEST_VERSION" ]; then
    echo "[g2ray] Failed to fetch latest version, falling back to v26.3.27"
    LATEST_VERSION="v26.3.27"
fi

RELEASE="https://github.com/XTLS/Xray-core/releases/download/${LATEST_VERSION}/Xray-linux-64.zip"
TMPDIR="$(mktemp -d)"

echo "[g2ray] Downloading Xray ${LATEST_VERSION}..."
curl -sL "$RELEASE" -o "$TMPDIR/xray.zip"
unzip -q "$TMPDIR/xray.zip" -d "$TMPDIR"
install -m 755 "$TMPDIR/xray" /usr/local/bin/xray

echo "[g2ray] Downloading GeoIP and GeoSite..."
curl -sL "https://github.com/v2fly/geoip/releases/latest/download/geoip.dat" -o /usr/local/bin/geoip.dat
curl -sL "https://github.com/v2fly/domain-list-community/releases/latest/download/dlc.dat" -o /usr/local/bin/geosite.dat

rm -rf "$TMPDIR"
echo "[g2ray] Done."
