# BOOM-POW

An experimental SHA-256d proof-of-work coin with an OpenCL GPU miner, a node with RPC, a wallet and a Windows dashboard.

> **Status: private staging / beta.** Not audited, not a finished network. Do not put real money into it and do not treat BOOM as an investment. Nothing here is financial advice or a promise of value.

## Read this first: the developer allocation
Every block pays **85,990 BOOM**: 55,000 to the miner and **30,990 to a fixed developer address (36.0% of all issuance, forever)**. Rewards do not halve. Full numbers are in [`docs/SPEC.md`](docs/SPEC.md).

## What is in here
- `src/`: node, consensus rules, mempool, wallet, gossip/peering, OpenCL miner, Tk dashboard (`boom_control_centre.py`).
- `kernels/boom_sha256d.cl`: the GPU kernel.
- `tests/`: unit tests, including a 3-node sync and fork test.
- `START-BOOM-POW.bat`: starts the dashboard on Windows.

## Quick start (Windows, NVIDIA/AMD/Intel GPU with an OpenCL driver)
1. Install 64-bit Python 3.10+.
2. `python -m pip install -r requirements-gpu.txt -r requirements-wallet.txt`
3. Double-click `START-BOOM-POW.bat`. Start the node, then start mining. Blocks average about 14 s on a laptop GPU.
4. Errors are written to `naughty_engine.txt` next to the project.

Run the tests: `cd tests && PYTHONPATH=../src python -m unittest discover -s .`

## Known limits
- SHA-256d means Bitcoin ASICs could overwhelm this chain at any real size.
- No independent security review; consensus parameters are not frozen.
- Networking is for private/LAN testing; open internet peering is not ready.
- Changing consensus rules restarts the chain.

## License
MIT, see [`LICENSE`](LICENSE).
