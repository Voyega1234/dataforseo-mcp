# DataForSEO MCP Server — HTTP mode for Cloud Run
FROM node:20-alpine

# Install the official DataForSEO MCP server globally
RUN npm install -g dataforseo-mcp-server@latest

# Cloud Run sends traffic to the port defined by $PORT (default 8080).
# The MCP server binds to 3000 by default; we keep 3000 and set
# Cloud Run's container port to 3000 in the UI.
ENV PORT=3000
EXPOSE 3000

# Run as non-root for safety
USER node

CMD ["dataforseo-mcp-server", "http"]
