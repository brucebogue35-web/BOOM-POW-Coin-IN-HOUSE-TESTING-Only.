# STOMP-POW Phase 2.5 build report

Network ID: `boom-pow-phase2.5-private-staging-reward-v1`
Consensus version: `phase2.5-gpu-only-fixed-rewards-v1`

## Fixed rewards per block
- Miner: **55,000 BOOM**
- Developer: **30,990 BOOM**
- Total new issuance: **85,990 BOOM**
- Developer destination: `BOOM1X2STWJUGRBRLE3BXJZ7K4BAFDJCSDM55RVH4HGY`

## Included attended tests
1. Simulated thermal policy regression: 8/8 cases passed in the build environment.
2. 30-minute OpenCL SHA-256d endurance workload: ready to run on the user's RTX 3050; not run in this build environment. This uses a benchmark-only one-atom target and cannot credit rewards or create accepted blocks.
3. Ten real GPU-mined blocks on three isolated loopback nodes: ready to run on the user's RTX 3050; not run in this build environment. It covers transactions, replay/tamper rejection, block propagation, reward accounting and restart recovery.

## Software verification
`python -m compileall -q src tests`: PASS.
`pytest -q`: **103 passed, 2 subtests passed, 0 failed**.

No physical GPU pass is claimed for Phase 2.5 until both attended GPU tests have been run and their JSON reports reviewed. Phase 2.4 remains unchanged and separate.
