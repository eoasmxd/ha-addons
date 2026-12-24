#!/bin/bash

# 读取 DDNS 配置项
DNS_PROVIDER=$(jq -r '.dns_provider // ""' /data/options.json)
DNS_ID=$(jq -r '.dns_id // ""' /data/options.json)
DNS_SECRET=$(jq -r '.dns_secret // ""' /data/options.json)
DNS_ZONE=$(jq -r '.dns_zone // ""' /data/options.json)
DOMAINS=$(jq -r '.domains // ""' /data/options.json)
IPV4_URL=$(jq -r '.ipv4_url // ""' /data/options.json)
IPV6_URL=$(jq -r '.ipv6_url // ""' /data/options.json)
CHECK_INTERVAL=$(jq -r '.check_interval // ""' /data/options.json)

if [ -z "$DNS_PROVIDER" ]; then
    DNS_PROVIDER="cloudflare"
fi

if [ -z "$CHECK_INTERVAL" ]; then
    CHECK_INTERVAL="5m"
fi

case "$DNS_PROVIDER" in
    cloudflare)
        DDNS_BIN="/usr/local/bin/ddns-cf"
        ;;
    aliyun|dnspod|aws|gd|dgon|gcloud|namecheap|azure|ovh|hetznercloud|duckdns|porkbun|namesilo|vultr)
        DDNS_BIN="/usr/local/bin/ddns-${DNS_PROVIDER}"
        ;;
    *)
        echo "$(date '+%Y-%m-%d %H:%M:%S') [ERROR] Unsupported dns_provider: $DNS_PROVIDER"
        exit 1
        ;;
esac

export DNS_ID
export DNS_SECRET
export DNS_ZONE

ARGS=(-d "$DOMAINS" -i "$CHECK_INTERVAL")

if [ -n "$IPV4_URL" ]; then
    ARGS+=(-4 "$IPV4_URL")
fi

if [ -n "$IPV6_URL" ]; then
    ARGS+=(-6 "$IPV6_URL")
fi

echo "$(date '+%Y-%m-%d %H:%M:%S') [INFO] Starting DDNS Nano (provider: ${DNS_PROVIDER}, domains: ${DOMAINS}, interval: ${CHECK_INTERVAL})..."
exec "$DDNS_BIN" "${ARGS[@]}"

