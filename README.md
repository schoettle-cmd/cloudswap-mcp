# CloudSwap MCP server

CloudSwap is an MCP server and HTTP API that finds the cheapest cloud for a stateless job (CPU, GPU, batch or container) across AWS, Vast.ai, RunPod, Shadeform, Hetzner and DigitalOcean, for AI coding agents and developers.

This repository holds the docs and examples for the hosted (remote) MCP server. It holds no service code.

- Endpoint: `https://cloudswap.ai/mcp` (streamable HTTP, JSON responses)
- Registry name: `ai.cloudswap/cloudswap` ([Official MCP Registry](https://registry.modelcontextprotocol.io/v0/servers?search=ai.cloudswap))
- Server card: https://cloudswap.ai/.well-known/mcp.json
- Website and full docs: https://cloudswap.ai and https://cloudswap.ai/integrations/mcp

## Tools

| Tool | What it does | Needs a key |
|---|---|---|
| `quote_job` | Prices a stateless container or batch/GPU job on every provider and returns the cheapest fitting place, with cost per run and the next best offers. Places nothing. | No |
| `list_providers` | Lists the providers CloudSwap prices. | No |
| `run_job` | Runs a stateless container job on the cheapest fitting machine, paid from your CloudSwap prepaid credits. Returns a job id. | Yes |
| `get_job` | State, price, wall time and log tail of one of your jobs. | Yes |

Quotes are free and need no sign-up. For job tools and higher limits, make an API key at https://cloudswap.ai/account and send it as `Authorization: Bearer cs_live_...`.

## Install

### Claude Code

```sh
claude mcp add --transport http cloudswap https://cloudswap.ai/mcp
```

With an API key:

```sh
claude mcp add --transport http cloudswap https://cloudswap.ai/mcp --header "Authorization: Bearer cs_live_..."
```

### Cursor (`~/.cursor/mcp.json`)

```json
{
  "mcpServers": {
    "cloudswap": {
      "url": "https://cloudswap.ai/mcp",
      "headers": {
        "Authorization": "Bearer cs_live_..."
      }
    }
  }
}
```

Leave out `headers` for quotes only.

### Cline, Windsurf and other clients

Most clients take the same shape: a server named `cloudswap` with the URL `https://cloudswap.ai/mcp`. Windsurf names the key `serverUrl`.

## Ask your agent

> Use cloudswap to find the cheapest 1x H100 for a 4 hour job, datacenter hosts only.

## HTTP API examples

- [`examples/quote.sh`](examples/quote.sh): quote a job with curl.
- [`examples/quote.py`](examples/quote.py): quote a job with the Python standard library.
- [`examples/mcp_call.sh`](examples/mcp_call.sh): call `quote_job` over raw JSON-RPC.

```sh
curl -s https://cloudswap.ai/api/quote \
  -H 'content-type: application/json' \
  -d '{"vcpus":16,"mem_gb":32,"hours":2,"regions":["eu"],"spot_ok":true}'
```

The answer ranks offers by cost per run. `GET https://cloudswap.ai/api/board` returns the price board (8 job shapes, refreshed every 15 minutes).

## Limits

Stateless jobs only: databases and stateful apps are refused, because moving data costs more than the price gap.

## Support

support@cloudswap.ai
