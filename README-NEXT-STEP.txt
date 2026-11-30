NEXT STEP — PHASE 2.5 ATTENDED TESTS

Run RUN-BOOM-PHASE25-ALL-TESTS.bat.

It first tests the thermal policy using simulated temperatures only (no mining).
It then runs a 30-minute OpenCL GPU endurance workload. This workload performs real GPU StompHash kernel work (1 GiB dataset) but uses an effectively impossible benchmark target, so it does not create blocks or rewards. It monitors the actual GPU temperature and enforces 75% normal / 25% at 91 C / shutdown at 93 C / fail-closed if the sensor disappears.

Finally, it runs ten actual GPU-mined private-staging blocks through three isolated loopback nodes. That test checks transaction signatures, duplicate/tampered rejection, block propagation, fixed rewards and restart recovery.

Required: Python 3.10+, PyOpenCL, NVIDIA OpenCL-capable driver, cryptography, and LibreHardwareMonitor at http://127.0.0.1:8085/data.json.

Keep Phase 2.4 untouched. Do not connect public peers or open router ports.
