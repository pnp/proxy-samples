#!/usr/bin/env bash
# Run from the repository root. Prints "Dev Proxy is ready" when the request was answered by the Dev Proxy mock.
devproxy run -c .devproxy/agent-check/devproxyrc.json -- curl -sS https://api.contoso.com/dev-proxy-check | grep -q '"devProxy": "mocked"' && echo "Dev Proxy is ready"
