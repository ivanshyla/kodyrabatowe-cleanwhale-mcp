# Kody Rabatowe Polska & AI Pricing — Public MCP Server

Public, no-auth **Streamable HTTP** [Model Context Protocol (MCP)](https://modelcontextprotocol.io) server (plus zero-dependency stdio bridge & Docker image) operated by [CleanWhale Poland](https://kodyrabatowe.cleanwhale.pl).

Every promo code returned by this server is automatically verified directly on the merchant's own official website (never scraped from coupon farms). It also exposes verified AI subscription/API credit deals and live LLM token pricing across 350+ models (OpenRouter, LiteLLM, NBP FX rates).

## Endpoint & Discovery

- **Streamable HTTP MCP endpoint:** `https://kodyrabatowe.cleanwhale.pl/api/mcp` (JSON-RPC 2.0, stateless `POST`, no API key required)
- **Official MCP Registry:** `pl.cleanwhale.kodyrabatowe/promocodes`
- **MCP Server Card:** `https://kodyrabatowe.cleanwhale.pl/.well-known/mcp/server-card.json`
- **Human setup guide (Claude, ChatGPT, Perplexity, Cursor):** `https://kodyrabatowe.cleanwhale.pl/ai`
- **AI index (`llms.txt`):** `https://kodyrabatowe.cleanwhale.pl/llms.txt` (`en`, `uk`, `ru` also at `/{lang}/llms.txt`)

## Available Tools (8)

| Tool | Description |
|---|---|
| `search_promocodes` | Search active, primary-source verified Polish promo codes by keyword, category, or Polish city (`Warszawa`, `Kraków`, `Wrocław`, `Gdańsk`, etc.) |
| `get_promocode` | Fetch full verified details, merchant website, brand page URL, and last verification timestamp for a specific offer ID |
| `list_categories` | List all 11 Polish promo categories with live active offer counts |
| `list_ai_deals` | List verified AI subscription promos, free API credits, and discounted LLM token routes (`/tanie-ai`) |
| `search_ai_pricing` | Compare live LLM API pricing (USD/PLN per 1M input/output tokens, free tiers, context length) across 350+ models |
| `create_watch` | Register a watch alert for future verified promo codes matching keywords and/or category |
| `submit_promocode` | Submit a Polish business promo code to the automated primary-source verification queue |
| `register_business_refresh` | Register a merchant's own promo code for recurring automated verification |

## Quick Test (Streamable HTTP)

```bash
curl -sS -X POST https://kodyrabatowe.cleanwhale.pl/api/mcp \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
```

## Client Configuration (Remote Streamable HTTP)

```json
{
  "mcpServers": {
    "kodyrabatowe-cleanwhale": {
      "url": "https://kodyrabatowe.cleanwhale.pl/api/mcp"
    }
  }
}
```

## Local Stdio Bridge / Docker

For MCP clients or registries requiring a stdio / container entrypoint:

```bash
node index.mjs
# or via Docker:
docker build -t kodyrabatowe-cleanwhale-mcp .
docker run --rm -i kodyrabatowe-cleanwhale-mcp
```

## License

MIT
