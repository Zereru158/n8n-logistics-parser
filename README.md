# n8n-logistics-parser

n8n workflow for parsing incoming transport quotes and delivery notices (*awizacje*) from email or webhooks.

It extracts fields with DeepSeek, validates Polish NIP checksums and line-item totals in JS, and asks for approval on Telegram before posting to a CRM webhook.

![Workflow](sc.png)

## Setup

1. Copy `.env.example` to `.env` and fill in `DEEPSEEK_API_KEY`, `TELEGRAM_BOT_TOKEN`, `TELEGRAM_CHAT_ID`, and `CRM_WEBHOOK_URL`.
2. Telegram rejects `http://localhost` in button URLs, so for local tests expose port `5678` with a tunnel (`cloudflared tunnel --url http://localhost:5678`) and set `WEBHOOK_URL` in `.env` to that `https://` address.
3. Start n8n:
   ```bash
   docker compose up -d
   ```
4. Open `http://localhost:5678`, import `workflows/logistics-hitl-agent.json`, attach your DeepSeek and Telegram credentials, and activate it.

## Customizing

- **Real inbox:** enable the `IMAP Email` node instead of using the test `Webhook`.
- **Model / fields:** swap `DeepSeek` for OpenAI or Ollama in `Extract data`, and edit the schema in `JSON Parser` (matching `schemas/logistics_document.schema.json`).
- **Validation:** adjust `EPSILON`, tax ID checks, or date rules inside `Check NIP & math`.
- **CRM:** point `CRM_WEBHOOK_URL` in `.env` to HubSpot, Notion, Pipedrive, or any endpoint that accepts JSON.

## Test

```bash
./samples/send_test_webhook.sh samples/sample_offer_valid.json
./samples/send_test_webhook.sh samples/sample_awizacja_valid.json
./samples/send_test_webhook.sh samples/sample_invalid_hallucination.json
```
