#!/bin/bash
# g2ray start script — keepalive: 300s

CONFIG="/etc/xray/g2ray.json"
DEFAULT_UUID="0496bf2a-7a68-4247-bf58-448397644555"

# Check if UUID is the default one and replace it with a random one
CURRENT_UUID=$(grep -o '"id": *"[^"]*"' "$CONFIG" | head -1 | grep -o '"[^"]*"$' | tr -d '"')

if [ "$CURRENT_UUID" = "$DEFAULT_UUID" ] || [ -z "$CURRENT_UUID" ]; then
    NEW_UUID=$(uuidgen)
    echo "[g2ray] Default or missing UUID detected. Generating new UUID: $NEW_UUID"
    sed -i "s/$DEFAULT_UUID/$NEW_UUID/g" "$CONFIG"
fi

tmux kill-session -t g2ray 2>/dev/null || true
tmux new-session -d -s g2ray
tmux send-keys -t g2ray "sudo /usr/local/bin/xray run -c /etc/xray/g2ray.json &>/tmp/xray.log" Enter
sleep 2
show-link.sh

# Keepalive — ping every 300 seconds to prevent idle shutdown
tmux new-window -t g2ray -n keepalive
tmux send-keys -t g2ray:keepalive "while true; do curl -s --max-time 5 https://github.com/ -o /dev/null; sleep 300; done" Enter
echo "[g2ray] Keepalive فعال است — هر 300 ثانیه یک بار ping"
echo "[g2ray] سرور داخل tmux اجرا شد"
echo "[g2ray] برای دیدن log: tmux attach -t g2ray"
