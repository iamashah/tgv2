#!/bin/bash
CONFIG="/etc/xray/g2ray.json"
UUID=$(grep -o '"id": *"[^"]*"' "$CONFIG" | head -1 | grep -o '"[^"]*"$' | tr -d '"')
if [ -z "$UUID" ]; then echo "[g2ray] UUID پیدا نشد."; exit 1; fi

# Use CODESPACE_NAME to construct the SNI and host
if [ -z "$CODESPACE_NAME" ]; then
    SNI="localhost"
else
    SNI="${CODESPACE_NAME}-443.app.github.dev"
fi

# The address in the link should also be the SNI for GitHub Codespaces
LINK="vless://${UUID}@${SNI}:443?encryption=none&security=tls&sni=${SNI}&host=${SNI}&fp=chrome&allowInsecure=1&type=xhttp&mode=packet-up&path=%2F#quiet-net"

echo ""
echo "================================================"
echo "  $LINK"
echo "================================================"
echo ""
