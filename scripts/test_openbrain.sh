#!/usr/bin/env bash
set -euo pipefail

: "${OPENBRAIN_TOKEN:?Set OPENBRAIN_TOKEN}"
OPENBRAIN_URL="${OPENBRAIN_URL:-https://openbrain-fb61ba-func.azurewebsites.net/api/mcp}"

header_auth=( -H "Authorization: Bearer ${OPENBRAIN_TOKEN}" -H 'Content-Type: application/json' )

echo "== health =="
curl -sS "${OPENBRAIN_URL%/mcp}/health" -H "Authorization: Bearer ${OPENBRAIN_TOKEN}" | jq . || true

echo

echo "== initialize =="
curl -sS -X POST "$OPENBRAIN_URL" "${header_auth[@]}" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize"}' | jq .

echo

echo "== tools/list =="
curl -sS -X POST "$OPENBRAIN_URL" "${header_auth[@]}" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list"}' | jq '.result.tools[]?.name' || true
