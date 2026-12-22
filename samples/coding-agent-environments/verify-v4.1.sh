#!/usr/bin/env bash
set -euo pipefail

devproxy cert export --file /tmp/dev-proxy-ca.pem
started=$(devproxy -c .devproxy/agent-check/devproxyrc.json --detach --output json \
  --as-system-proxy false --install-cert false --port 0 --api-port 0 | grep '"type":"result"')
pid=$(sed -E 's/.*"pid":([0-9]+).*/\1/' <<<"$started")
proxy_url=$(sed -E 's/.*"proxyUrl":"([^"]+)".*/\1/' <<<"$started")
trap 'devproxy stop --pid "$pid"' EXIT

HTTPS_PROXY=$proxy_url https_proxy=$proxy_url CURL_CA_BUNDLE=/tmp/dev-proxy-ca.pem \
  curl -sS https://api.contoso.com/dev-proxy-check | grep -q '"devProxy": "mocked"' && echo "Dev Proxy is ready"
