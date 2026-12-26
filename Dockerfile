FROM python:3.12-slim
COPY --from=caddy:2 /usr/bin/caddy /usr/bin/caddy
RUN pip install --no-cache-dir polygon-mcp-server mcp-proxy
COPY Caddyfile /etc/caddy/Caddyfile
CMD ["sh", "-c", "test -n \"$MCP_SECRET\" || { echo 'MCP_SECRET is missing'; exit 1; }; mcp-proxy --host 127.0.0.1 --port 8096 --pass-environment -- polygon-mcp & exec caddy run --config /etc/caddy/Caddyfile --adapter caddyfile"]
