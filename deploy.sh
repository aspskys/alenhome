#!/usr/bin/env bash
# 部署 alenhome 静态站点：nginx 容器 + Cloudflare 路由
set -euo pipefail
cd "$(dirname "$0")"

PORT="${PORT:-3020}"
NAME="alenhome"

docker rm -f "$NAME" >/dev/null 2>&1 || true
docker run -d --name "$NAME" --restart unless-stopped \
  -p "127.0.0.1:${PORT}:80" \
  -v "$(pwd):/usr/share/nginx/html:ro" \
  nginx:1.30.3-alpine

for i in $(seq 1 15); do
  code=$(curl -s -o /dev/null -w '%{http_code}' --noproxy '*' --max-time 3 "http://127.0.0.1:${PORT}/" || true)
  [ "$code" = "200" ] && break
  sleep 1
done
echo "alenhome local http://127.0.0.1:${PORT} -> ${code:-000}"

if command -v cftunnel >/dev/null 2>&1; then
  if ! cftunnel list 2>/dev/null | grep -q 'aspskys.cv'; then
    cftunnel add alenhome "${PORT}" --domain aspskys.cv
  fi
fi
