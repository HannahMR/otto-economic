#!/usr/bin/env bash
# Otto Economic — One-shot signet setup
# Runs through Phase 1 setup from scratch

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"

echo "⚡ Otto Economic — Signet Setup"
echo "================================"
echo ""

cd "$REPO_ROOT"

# Step 1: Install litd
echo "📦 Step 1: Installing litd..."
skills/lnd/scripts/install.sh
echo ""

# Step 2: Start on signet
echo "🚀 Step 2: Starting litd on signet..."
skills/lnd/scripts/start-lnd.sh --network signet
sleep 5
echo ""

# Step 3: Create wallet
echo "🔑 Step 3: Creating wallet (standalone mode)..."
skills/lnd/scripts/create-wallet.sh --mode standalone
echo ""
echo "⚠️  IMPORTANT: Back up your seed phrase NOW:"
echo "   cat ~/.lnget/lnd/seed.txt"
echo ""

# Step 4: Status check
echo "📡 Step 4: Checking status..."
sleep 3
./scripts/status.sh || true
echo ""

echo "✅ Signet setup complete!"
echo ""
echo "Next steps:"
echo "  1. Back up seed phrase: cat ~/.lnget/lnd/seed.txt"
echo "  2. Get test sats: skills/lnd/scripts/lncli.sh newaddress p2tr"
echo "  3. Bake Otto's macaroon: ./scripts/bake-pay-only.sh"
echo "  4. See docs/signet-setup.md for full guide"
