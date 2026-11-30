# STOMP-POW Phase 2.4 — fixed reward schedule update

**Package:** GPU-only private staging, updated fixed rewards.
**Status:** Source/configuration update prepared; Windows hardware validation of this reward revision is still required.

## Consensus allocation

- Miner: **55,000 BOOM per accepted block**.
- Developer: **30,990 BOOM per accepted block**.
- Combined issuance: **85,990 BOOM per accepted block**.
- Developer destination: `BOOM1X2STWJUGRBRLE3BXJZ7K4BAFDJCSDM55RVH4HGY`.
- Eight decimal places retained; atom allocations are 5,500,000,000,000 miner atoms and 3,099,000,000,000 developer atoms, totaling 8,599,000,000,000 atoms.

The developer allocation is additional issuance, not a percentage fee and not deducted from the miner allocation. Transaction fees remain governed separately by the existing fee rules.

## Consensus separation

This reward revision uses network ID `boom-pow-phase2.4-private-staging-reward-v2`, consensus version `phase2.4-gpu-only-fixed-rewards-v3`, chain marker `BOOM-PHASE2-4-GPU-ONLY-PRIVATE-STAGING-v4`, mempool marker `BOOM-PHASE2-4-PRIVATE-STAGING-MEMPOOL-v4`, and peer marker `BOOM-PRIVATE-STAGING-ONLY-v4`. Old 205,999-issuance chain state is intentionally incompatible. Extract to a new directory and use a new chain data directory.

## Validation status

The package's automated tests are updated to assert the new reward amounts and new network identity. A successful local test run verifies code-level accounting only. The prior ten-block report is preserved under `docs/archive/` and documents the previous 205,999-BOOM schedule; it must not be presented as proof of this reward revision. An attended GPU-mined block and three-node replay using this exact build are still required.

## Safety status

Private experimental staging only. Not independently audited, not production-ready, and not approved for public mainnet launch. Existing GPU thermal safeguards remain: slowdown at 91°C, stop at 93°C, and fail-closed on missing/invalid telemetry.
