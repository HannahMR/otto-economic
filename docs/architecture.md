# Architecture & Security Model

## Overview

Otto's economic stack is designed with least-privilege and key isolation as first principles. The goal: Otto can spend, but Otto cannot steal.

## Trust Tiers

### Phase 1 — Signet / Standalone
- litd node runs locally in Docker
- Keys stored on disk (0600 permissions)
- Appropriate for signet only — no real funds
- Otto holds a **pay-only macaroon** with spending cap

### Phase 2 — Mainnet / Remote Signer
- litd splits into two containers:
  - `litd` (agent machine) — watch-only, no keys
  - `litd-signer` (separate machine) — holds keys, never connects to network
- Even if Otto's machine is fully compromised, keys cannot be extracted
- Otto still only holds a pay-only macaroon

## Credential Model

```
Admin macaroon        → Held by Hannah only, never given to Otto
Pay-only macaroon     → Otto's spending credential
  └── max amount cap  → Set at baking time, cannot be elevated
  └── lnget --max-cost → Additional per-request cap
Invoice-only macaroon → Future: Otto earning (Phase 2+)
```

## What Otto Can Do

| Action | Allowed | Credential Required |
|--------|---------|---------------------|
| Pay Lightning invoices | ✅ | pay-only macaroon |
| Create invoices | ❌ | invoice-only macaroon |
| Manage channels | ❌ | channel-admin macaroon |
| Access admin functions | ❌ | admin macaroon |
| Query balances/node state | ✅ (read-only) | read-only macaroon |

## Files Never Committed to Git

- `*.macaroon` — all macaroon files
- `wallet-password.txt` — wallet unlock passphrase
- `seed.txt` — 24-word mnemonic (back up offline!)
- `.env` — environment variables with local paths
- `secrets/` — entire directory (gitignored, `.gitkeep` placeholder only)
- `tls.cert` / `tls.key` — TLS credentials

## Backup Responsibility

The seed phrase is generated once during wallet creation and stored in `~/.lnget/lnd/seed.txt` (0600). **Hannah must back this up offline immediately.** Loss of seed = loss of funds. This repo does not and should not contain the seed.
