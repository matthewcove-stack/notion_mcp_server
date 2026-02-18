# Dev via Edge Proxy (Org Standard)

This repo follows the org-wide Dev Edge Standard.

Why: this machine may also run production-like services. Dev MUST NOT bind host ports.

Run (dev):
1) `docker network create edge`
2) `docker compose -f ../dev_edge_proxy/edge-proxy/compose.yml up -d`
3) `docker compose -f docker-compose.dev.yml up -d`

Access:
- `http://notion-mcp-server.localtest.me:8080`
- Tests: `DEV_BASE_URL` should match.

Rule:
Do not add `ports:` for the web/API service in dev.

