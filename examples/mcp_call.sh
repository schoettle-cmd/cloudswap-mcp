#!/bin/sh
# Call the quote_job tool over raw JSON-RPC (needs curl and jq).
curl -s https://cloudswap.ai/mcp \
  -H 'content-type: application/json' \
  -H 'accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"quote_job","arguments":{"vcpus":16,"mem_gb":32,"hours":2,"regions":["eu"]}}}' \
  | jq -r '.result.content[0].text' | jq '.choice'
