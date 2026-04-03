#!/usr/bin/env bash
# Otto Economic — Bake a pay-only macaroon for Otto
# Output: secrets/otto-pay-only.macaroon

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"
OUTPUT="$REPO_ROOT/secrets/otto-pay-only.macaroon"

echo "🔐 Baking pay-only macaroon for Otto..."

cd "$REPO_ROOT"

skills/macaroon-bakery/scripts/bake.sh --role pay-only --output "$OUTPUT"

chmod 600 "$OUTPUT"

echo "✅ Pay-only macaroon baked: secrets/otto-pay-only.macaroon"
echo "   (gitignored — never committed)"
echo ""
echo "Next: configure lnget to use this macaroon"
echo "  lnget config init"
