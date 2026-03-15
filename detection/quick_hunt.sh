#!/usr/bin/env bash
set -euo pipefail

NAME="$(docker ps --format '{{.Names}}' | grep -E 'webdav' | head -n1)"

docker logs -f "$NAME" \
  | grep -E " 401 |PROPFIND|PUT|MKCOL|MOVE|DELETE|LOCK|UNLOCK" || true
