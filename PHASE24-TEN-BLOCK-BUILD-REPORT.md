# STOMP-POW Phase 2.4 — ten-block test plan for updated 85,990 rewards

This file describes the test plan after the fixed reward change. It is not a completed test report.

Expected per-block issuance:
- Miner: 55,000 BOOM.
- Developer: 30,990 BOOM.
- Total: 85,990 BOOM.

Expected ten-block gross issuance: 859,900 BOOM (550,000 miner allocation + 309,900 developer allocation), before any separate transaction-fee credits.

The ten-block runner must use a disposable in-memory test key, validate signed transaction inclusion, propagate all ten blocks to three isolated loopback nodes, reject duplicate/invalid transactions and blocks, restart/recover nodes, and continuously enforce the GPU thermal guard. The 91°C slowdown and 93°C stop paths should be exercised with safe simulated sensor values; do not deliberately heat the GPU.

The previous ten-block report is archived at `docs/archive/PHASE24-TEN-BLOCK-STABILITY-REPORT-OLD-205999.json` and applies only to the old 55,000 + 150,999 reward rules. It is not evidence for this updated schedule.
