#!/usr/bin/env bash
# Otto Economic — Quick status check

set -euo pipefail

echo "⚡ Otto Economic — Node Status"
echo "================================"

# Check if litd container is running
if docker ps --format '{{.Names}}' | grep -q 'litd'; then
  echo "✅ litd container: running"
else
  echo "❌ litd container: not running"
  echo "   Run: skills/lnd/scripts/start-lnd.sh --network signet"
  exit 1
fi

# Node info
echo ""
echo "📡 Node Info:"
skills/lnd/scripts/lncli.sh getinfo 2>/dev/null | jq '{
  alias,
  synced_to_chain,
  block_height,
  num_active_channels,
  num_peers
}' || echo "   (wallet may be locked — run skills/lnd/scripts/unlock-wallet.sh)"

# Balances
echo ""
echo "💰 Balances:"
skills/lnd/scripts/lncli.sh walletbalance 2>/dev/null | jq '{
  confirmed_balance,
  unconfirmed_balance
}' || echo "   (unable to fetch balance)"

echo ""
echo "Done."
