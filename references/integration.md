# OpenBrain ↔ OpenClaw Integration Reference

## Production endpoint
- MCP URL: `https://openbrain-fb61ba-func.azurewebsites.net/api/mcp`
- Health URL: `https://openbrain-fb61ba-func.azurewebsites.net/api/health`
- Auth: `Authorization: Bearer <OPENBRAIN_API_TOKEN>`
- Transport: JSON-RPC 2.0 over HTTPS
- Expected runtime: `postgres`

## Discovery flow
1. `GET /api/health`
2. `GET /api/mcp`
3. `POST /api/mcp` with `{"jsonrpc":"2.0","id":1,"method":"initialize"}`
4. `POST /api/mcp` with `{"jsonrpc":"2.0","id":2,"method":"tools/list"}`

## Expected tool families
- memories
- records
- review queue / suggestions
- audit history

## Fetch live token from Azure
```bash
az functionapp config appsettings list \
  -g openbrain \
  -n openbrain-fb61ba-func \
  --query "[?name=='OPENBRAIN_API_TOKEN'].value | [0]" \
  -o tsv
```

## Practical OpenClaw use cases
- save/search long-lived context
- track issues/follow-ups/projects as records
- let agents propose updates for human review
- inspect audit history when explaining changes
