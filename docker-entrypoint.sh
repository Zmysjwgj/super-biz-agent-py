#!/bin/bash
set -e

echo "Starting MCP servers..."
uv run python mcp_servers/cls_server.py &
uv run python mcp_servers/monitor_server.py &

echo "Starting SuperBizAgent..."
exec uv run python app/main.py
