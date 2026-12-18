#!/usr/bin/env bash
# Healthcheck without curl: current subtensor images ship bash but no curl/wget.
set -e
exec 3<>/dev/tcp/127.0.0.1/9944
body='{"jsonrpc":"2.0","method":"system_health","params":[],"id":1}'
printf 'POST / HTTP/1.1\r\nHost: localhost\r\nContent-Type: application/json\r\nContent-Length: %d\r\nConnection: close\r\n\r\n%s' "${#body}" "${body}" >&3
grep -q '"result"' <&3
