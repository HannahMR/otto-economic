# Mainnet Migration Checklist (Phase 2)

Complete this checklist before moving to mainnet. Do not skip steps.

## Prerequisites

- [ ] Phase 1 fully working on signet (payments confirmed end-to-end)
- [ ] Separate machine or VM available for remote signer
- [ ] Backup strategy confirmed for seed phrase

## Remote Signer Setup

- [ ] Install `lightning-security-module` skill on signer machine
- [ ] Run `setup-signer.sh` on signer machine
- [ ] Export credentials bundle from signer
- [ ] Verify signer machine is **not** publicly accessible

## Watch-Only Node Setup

- [ ] Stop signet node
- [ ] Import credentials bundle: `skills/lnd/scripts/import-credentials.sh --bundle <path>`
- [ ] Start watch-only node: `skills/lnd/scripts/start-lnd.sh --network mainnet --watchonly`
- [ ] Create watch-only wallet: `skills/lnd/scripts/create-wallet.sh`
- [ ] Verify node starts and connects to signer

## Macaroon Re-Baking

- [ ] Bake fresh pay-only macaroon on mainnet node
- [ ] Set conservative spending cap (start small — 10,000 sats max?)
- [ ] Revoke/discard signet macaroon
- [ ] Update lnget config to use new macaroon

## Funding & Channels

- [ ] Fund mainnet wallet (start very small)
- [ ] Open 1-2 test channels
- [ ] Verify payment flow end-to-end with tiny amount
- [ ] Gradually increase channel capacity as confidence grows

## Final Checks

- [ ] Admin macaroon stored securely offline (not on Otto's machine)
- [ ] Seed phrase backed up offline
- [ ] `secrets/` directory confirmed gitignored
- [ ] No sensitive files accidentally staged in git

## Rollback Plan

If anything goes wrong, Otto's machine holds no keys. The signer machine is isolated. Worst case: close channels, sweep funds from signer machine using seed phrase.
