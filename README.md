# otto-economic 🎩⚡

Otto's economic infrastructure. This repo contains everything needed to give Otto a Lightning node, scoped payment credentials, and the ability to transact autonomously on the Lightning Network.

## What This Is

Otto is an AI assistant running on [OpenClaw](https://openclaw.ai). This repo gives Otto the ability to:

- **Buy things** — pay for L402-gated APIs and services using Lightning micropayments
- **Earn** (future) — host paid endpoints via Aperture for bot-to-bot commerce

Built on [Lightning Agent Tools](https://github.com/lightninglabs/lightning-agent-tools) by Lightning Labs.

## Architecture

```
Otto (OpenClaw agent)
  └── lnget (L402-aware HTTP client)
        └── pay-only macaroon (scoped credentials)
              └── litd (Lightning Terminal node)
                    └── signet → mainnet (Phase 2: remote signer)
```

## Phases

| Phase | Network | Mode | Status |
|-------|---------|------|--------|
| 1 | Signet | Standalone (keys on disk) | 🔨 In Progress |
| 2 | Mainnet | Watch-only + Remote Signer | ⏳ Planned |

## Quick Start (Phase 1 — Signet)

See [docs/signet-setup.md](docs/signet-setup.md) for full step-by-step guide.

```bash
# 1. Copy and configure environment
cp .env.example .env

# 2. Install litd Docker image
skills/lnd/scripts/install.sh

# 3. Start node on signet
skills/lnd/scripts/start-lnd.sh --network signet

# 4. Create wallet
skills/lnd/scripts/create-wallet.sh --mode standalone

# 5. Check status
./scripts/status.sh
```

## Security

- Otto only ever holds a **pay-only macaroon** — never admin credentials
- Spending is capped at both the `lnget` and macaroon level
- Seed phrase is backed up offline by the node operator — never in this repo
- See [docs/architecture.md](docs/architecture.md) for full security model

## Repo Structure

```
otto-economic/
├── skills/              # Lightning agent skills
│   ├── lnd/             # litd node management
│   ├── lnget/           # L402 HTTP client
│   ├── macaroon-bakery/ # Scoped credential baking
│   └── lightning-security-module/  # Remote signer (Phase 2)
├── config/              # Config templates (no secrets)
├── scripts/             # Helper scripts
├── docs/                # Guides and architecture notes
├── secrets/             # GITIGNORED — never committed
└── versions.env         # Pinned container image versions
```
