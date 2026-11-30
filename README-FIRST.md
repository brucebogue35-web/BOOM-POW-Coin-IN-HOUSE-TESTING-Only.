# BOOM-POW Phase 2.5 — 85,990 BOOM fixed rewards

This is a separate private-staging test build. It does not overwrite Phase 2.4.

## Fixed reward schedule
- Miner: **55,000 BOOM per block**
- Developer: **30,990 BOOM per block**
- Total new issuance: **85,990 BOOM per block**
- Developer destination: `BOOM1X2STWJUGRBRLE3BXJZ7K4BAFDJCSDM55RVH4HGY`

## Before testing
1. Extract this ZIP into a NEW folder. Do not merge it into Phase 2.4.
2. Use Python 3.10+ (the supplied project has been tested with Python 3.12).
3. Install `requirements-gpu.txt` and `requirements-wallet.txt` in your chosen Python environment.
4. Install/update the NVIDIA driver with OpenCL support.
5. (Optional) LibreHardwareMonitor with its local web server at `http://127.0.0.1:8085/data.json`. Not needed: the GPU temperature is read from `nvidia-smi` when LHM is not running.
6. Keep the project private; do not open router ports or enable public peers.

## Run the complete attended sequence
Double-click `RUN-BOOM-PHASE25-ALL-TESTS.bat`. It runs:
1. Simulated thermal policy checks (no mining).
2. 30-minute GPU OpenCL SHA-256d endurance workload, thermally guarded. This is a GPU load test, not block mining and not a reward test.
3. Ten actual GPU-mined blocks across three isolated loopback nodes, including signed transaction validation, duplicate/tampered rejection, restart recovery and exact reward accounting.

Reports are written next to the launcher. The 30-minute report and ten-block report must both show PASS.

## Thermal policy
- Below 91°C: normal intensity (the dashboard uses the intensity you set; the Phase 2.5 endurance and ten-block tests run at 75% and drop to 25% at 91°C).
- At 91°C: latch slowdown to 25%.
- At 93°C: stop GPU work.
- Missing GPU temperature: mining drops to 25% immediately and stops only after 30 seconds with no valid reading (one slow nvidia-smi call no longer kills mining).
- No intentional physical heating. Trigger thresholds only with simulated software tests.

## Scope and limitations
This is experimental private-staging software, not a public testnet or mainnet release. The 30-minute endurance workload uses a benchmark-only target and cannot produce blocks or rewards. The separate ten-block test uses the configured Phase 2.5 staging consensus and a temporary local three-node network. Neither test proves profitability, production security, decentralisation, or mainnet readiness.
