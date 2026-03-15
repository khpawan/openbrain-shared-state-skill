# OpenBrain MCP Tool Calls

Set:
```bash
export OPENBRAIN_URL='https://openbrain-fb61ba-func.azurewebsites.net/api/mcp'
export OPENBRAIN_TOKEN='...'
```

## Initialize
```bash
curl -s -X POST "$OPENBRAIN_URL" \
  -H "Authorization: Bearer $OPENBRAIN_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize"}'
```

## List tools
```bash
curl -s -X POST "$OPENBRAIN_URL" \
  -H "Authorization: Bearer $OPENBRAIN_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list"}'
```

## Search memories
```bash
curl -s -X POST "$OPENBRAIN_URL" \
  -H "Authorization: Bearer $OPENBRAIN_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{
    "jsonrpc":"2.0",
    "id":3,
    "method":"tools/call",
    "params":{"name":"search_memories","arguments":{"query":"azure budget alert","limit":5,"days_back":30}}
  }'
```

## Create record
```bash
curl -s -X POST "$OPENBRAIN_URL" \
  -H "Authorization: Bearer $OPENBRAIN_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{
    "jsonrpc":"2.0",
    "id":4,
    "method":"tools/call",
    "params":{"name":"create_record","arguments":{"type":"issues","title":"Queue retries are spiking","status":"active","owner":"pawan","notes":"Investigate worker failures and retry policy."}}
  }'
```

## Propose follow-up
```bash
curl -s -X POST "$OPENBRAIN_URL" \
  -H "Authorization: Bearer $OPENBRAIN_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{
    "jsonrpc":"2.0",
    "id":5,
    "method":"tools/call",
    "params":{"name":"propose_record_create","arguments":{"type":"followups","title":"Check vendor response next Wednesday","rationale":"Agent inference; should be human reviewed."}}
  }'
```
