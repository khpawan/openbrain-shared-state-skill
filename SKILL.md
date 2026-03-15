---
name: openbrain-shared-state
description: Use OpenBrain as a shared state backend for OpenClaw over HTTP MCP. Use when the user asks to capture/search OpenBrain memories, manage OpenBrain records or review queues, inspect audit history, or wire/test OpenBrain integration in OpenClaw.
---

# OpenBrain Shared State

Use this skill when the task involves OpenBrain memories, records, suggestions, audit history, or OpenClaw integration.

## What OpenBrain is for
- **Memories** → searchable context (`search_memories`, `capture_memory`, `recent_memories`)
- **Records** → shared operational state (`create_record`, `update_record`, `list_records`, `search_records`)
- **Suggestions** → reviewable agent proposals (`propose_record_create`, `propose_record_update`, `list_record_suggestions`, `review_record_suggestion`)
- **Audit** → history of what changed (`list_audit_events`)

## When to read more
- For endpoint/auth/config details: read `references/integration.md`
- For quick JSON-RPC examples: read `references/tool-calls.md`
- For local endpoint testing: use `scripts/test_openbrain.sh`

## Default workflow
1. Confirm whether the task is:
   - memory retrieval/capture
   - record CRUD
   - proposal/review workflow
   - OpenClaw integration/debugging
2. Prefer **direct writes** only for obvious, low-risk changes.
3. Prefer **suggestions** when the agent is inferring state or the write could affect future decisions.
4. When integrating with OpenClaw, verify:
   - MCP URL reachable
   - bearer token works
   - `initialize` succeeds
   - `tools/list` returns memory + record tools
5. If OpenClaw does not yet expose the tools, help the user wire the MCP endpoint into their config rather than pretending the tools exist.

## Guardrails
- Do not invent OpenBrain tools; discover them from `GET /api/mcp` or `tools/list`.
- Treat OpenBrain as durable shared state, not as a dumping ground for noisy transient chat.
- For important inferred state, propose before applying.
- If using `curl`, preserve the exact MCP request payload in notes or commits when it helps debugging.
