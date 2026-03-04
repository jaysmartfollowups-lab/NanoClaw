#!/bin/bash
# Update systemd service to use native filesystem path
cat > /etc/systemd/system/nanoclaw.service <<'EOF'
[Unit]
Description=NanoClaw Personal Assistant
After=network.target docker.service

[Service]
Type=simple
ExecStart=/usr/bin/node /root/NanoClaw/dist/index.js
WorkingDirectory=/root/NanoClaw
Restart=on-failure
RestartSec=5
Environment=NODE_ENV=production

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
echo "Service updated to /root/NanoClaw"

# Update mount allowlist
mkdir -p /root/.config/nanoclaw
cat > /root/.config/nanoclaw/mount-allowlist.json <<'EOF2'
{
  "allowedRoots": ["/mnt/c/Users/User/Desktop/Google Gravity Projects/Nano Gravity Agents/business_os"],
  "blockedPatterns": [],
  "nonMainReadOnly": true
}
EOF2
echo "Mount allowlist configured"
