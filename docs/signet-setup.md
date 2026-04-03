# Signet Setup Guide (Phase 1)

Step-by-step guide to getting Otto's Lightning node running on signet.

## Prerequisites

- Docker installed and running
- This repo cloned locally
- `.env` configured (copy from `.env.example`)

## Steps

### 1. Install litd Docker image

```bash
skills/lnd/scripts/install.sh
```

Pulls `lightninglabs/lightning-terminal:v0.16.0-alpha` and verifies the image.

### 2. Start litd on signet (standalone mode)

```bash
skills/lnd/scripts/start-lnd.sh --network signet
```

Standalone mode: keys stored on disk. Fine for signet, not for mainnet.

### 3. Create wallet

```bash
skills/lnd/scripts/create-wallet.sh --mode standalone
```

This will:
- Generate a secure random wallet passphrase
- Generate a 24-word seed mnemonic
- Store both in `~/.lnget/lnd/` (0600 permissions)

⚠️ **Back up the seed phrase immediately** — `cat ~/.lnget/lnd/seed.txt`

### 4. Wait for sync

Neutrino (the light client backend) needs time to sync headers. Check progress:

```bash
skills/lnd/scripts/lncli.sh getinfo | jq '{synced_to_chain, block_height}'
```

### 5. Get signet test sats

Get a new address and fund it from the signet faucet:

```bash
skills/lnd/scripts/lncli.sh newaddress p2tr
# Visit https://signet.bc-2.jp/ or https://faucet.mutinynet.com/
```

### 6. Bake Otto's pay-only macaroon

```bash
./scripts/bake-pay-only.sh
```

Output: `secrets/otto-pay-only.macaroon` (gitignored)

### 7. Configure lnget

```bash
lnget config init
# Point it at the pay-only macaroon and local node
```

### 8. Verify end-to-end

```bash
./scripts/status.sh
lnget ln status
```

## Troubleshooting

**Node not syncing:**
```bash
docker logs litd
skills/lnd/scripts/lncli.sh getinfo | jq '{synced_to_chain, block_height}'
```

**Wallet locked:**
```bash
skills/lnd/scripts/unlock-wallet.sh
```

**Container not running:**
```bash
docker ps | grep litd
skills/lnd/scripts/start-lnd.sh --network signet
```
