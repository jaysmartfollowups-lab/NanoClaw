#!/bin/bash
mkdir -p /root/.config/nanoclaw
cat > /root/.config/nanoclaw/mount-allowlist.json <<'EOF'
{
  "allowedRoots": ["/mnt/c/Users/User/Desktop/Google Gravity Projects/Nano Gravity Agents/business_os"],
  "blockedPatterns": [],
  "nonMainReadOnly": true
}
EOF
echo "Mount allowlist written:"
cat /root/.config/nanoclaw/mount-allowlist.json
