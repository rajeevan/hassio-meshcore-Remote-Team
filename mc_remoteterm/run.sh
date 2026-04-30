#!/usr/bin/env bash
set -euo pipefail

OPTS=/data/options.json

if [ ! -f "$OPTS" ]; then
    echo "[mc_remoteterm] WARNING: $OPTS not found; using default options" >&2
    OPTS=/dev/null
fi

TCP_HOST=$(jq -r '.meshcore_tcp_host // ""' "$OPTS" 2>/dev/null || echo "")
TCP_PORT=$(jq -r '.meshcore_tcp_port // 5000' "$OPTS" 2>/dev/null || echo "5000")
DISABLE_BOTS=$(jq -r '.meshcore_disable_bots // false' "$OPTS" 2>/dev/null || echo "false")
LOG_LEVEL=$(jq -r '.log_level // "INFO"' "$OPTS" 2>/dev/null || echo "INFO")

if [ -n "$TCP_HOST" ]; then
    export MESHCORE_TCP_HOST="$TCP_HOST"
    export MESHCORE_TCP_PORT="$TCP_PORT"
    echo "[mc_remoteterm] TCP transport: ${TCP_HOST}:${TCP_PORT}"
else
    echo "[mc_remoteterm] No TCP host configured; relying on upstream defaults"
fi

if [ "$DISABLE_BOTS" = "true" ]; then
    export MESHCORE_DISABLE_BOTS="true"
    echo "[mc_remoteterm] Bot subsystem disabled"
fi

export MESHCORE_LOG_LEVEL="$LOG_LEVEL"

mkdir -p /data
export MESHCORE_DATABASE_PATH=/data/meshcore.db
echo "[mc_remoteterm] Database path: ${MESHCORE_DATABASE_PATH}"

cd /app
exec uv run uvicorn app.main:app --host 0.0.0.0 --port 8000
