#!/bin/bash
set -e
echo "$WG_CONF_B64" | base64 -d > /tmp/wg.conf
printf '\n[Socks5]\nBindAddress = 127.0.0.1:1080\n' >> /tmp/wg.conf
wireproxy -c /tmp/wg.conf &
sleep 3
cat > /tmp/xray.json <<EOF2
{"log":{"loglevel":"warning"},"inbounds":[{"port":${PORT:-8080},"protocol":"vless","settings":{"clients":[{"id":"$UUID"}],"decryption":"none"},"streamSettings":{"network":"xhttp","xhttpSettings":{"path":"/$UUID-xhttp","mode":"packet-up"}},"sniffing":{"enabled":true,"destOverride":["http","tls"]}}],"outbounds":[{"tag":"tw","protocol":"socks","settings":{"servers":[{"address":"127.0.0.1","port":1080}]}},{"tag":"direct","protocol":"freedom"}],"routing":{"domainStrategy":"IPOnDemand","rules":[{"type":"field","ip":["::/0"],"outboundTag":"tw"},{"type":"field","network":"tcp,udp","outboundTag":"direct"}]}}
EOF2
exec xray run -c /tmp/xray.json
