# DataForSEO MCP — Docker image for Cloud Run

Minimal Dockerfile that wraps the official [`dataforseo-mcp-server`](https://github.com/dataforseo/mcp-server-typescript) npm package in HTTP mode. Build, push, and deploy via the Cloud Run UI.

## Build & push

Pick one of these registries.

### Option A — Artifact Registry (recommended for GCP)

```bash
# one-time: create the repo
gcloud artifacts repositories create mcp \
  --repository-format=docker \
  --location=asia-southeast1

# auth docker
gcloud auth configure-docker asia-southeast1-docker.pkg.dev

# build (use --platform for Apple Silicon → Cloud Run x86)
docker build --platform=linux/amd64 \
  -t asia-southeast1-docker.pkg.dev/$PROJECT_ID/mcp/dataforseo-mcp:latest .

# push
docker push asia-southeast1-docker.pkg.dev/$PROJECT_ID/mcp/dataforseo-mcp:latest
```

### Option B — Docker Hub

```bash
docker build --platform=linux/amd64 -t yourname/dataforseo-mcp:latest .
docker push yourname/dataforseo-mcp:latest
```

## Deploy via Cloud Run UI

1. Cloud Run → **Deploy container** → **Service**
2. **Container image URL** → select the image pushed above
3. **Container port** → `3000`
4. **Authentication** → Allow unauthenticated (or require auth for production)
5. **Variables & Secrets** tab → add env vars:
   - `DATAFORSEO_USERNAME` — reference Secret Manager secret
   - `DATAFORSEO_PASSWORD` — reference Secret Manager secret
   - (optional) `ENABLED_MODULES` = `serp,keywords_data,backlinks,...`
6. **Resources** → 512 MiB / 1 CPU is plenty
7. Deploy

## Endpoints

- Streamable HTTP (recommended): `POST https://<service-url>/mcp`
- SSE (deprecated): `GET https://<service-url>/sse`

## Test

```bash
curl -i "https://<service-url>/mcp" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
```
