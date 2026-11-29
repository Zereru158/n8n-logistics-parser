#!/usr/bin/env bash
set -euo pipefail

SAMPLE_FILE="${1:-samples/sample_offer_valid.json}"
WEBHOOK_URL="${N8N_WEBHOOK_URL:-http://localhost:5678/webhook/logistics-intake}"

if [[ ! -f "$SAMPLE_FILE" ]]; then
  echo "File not found: $SAMPLE_FILE"
  exit 1
fi

echo "Sending $SAMPLE_FILE to $WEBHOOK_URL ..."
curl -sS -X POST "$WEBHOOK_URL" \
  -H "Content-Type: application/json" \
  -d @"$SAMPLE_FILE" | python3 -m json.tool || true
