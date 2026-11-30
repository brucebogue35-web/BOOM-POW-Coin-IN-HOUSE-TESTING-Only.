# STOMP-POW

An experimental GPU-mined proof-of-work coin with its own memory-hard algorithm (**StompHash**), an OpenCL GPU miner, a node with RPC, a wallet, and a Windows dashboard.

> **Status: private staging / beta.** Not audited, not a finished network. Do not put real money into it and do not treat BOOM as an investment. Nothing here is financial advice or a promise of value.

## Read this first: the developer allocation
Every block pays **85,990 BOOM**: 55,000 to the miner and **30,990 to a fixed developer address (36.0% of all issuance, forever)**. Rewards do not halve. Full numbers are in [`docs/SPEC.md`](docs/SPEC.md).

## The algorithm: StompHash
- Each hash reads 8 KiB from random places in a **1 GiB dataset** in GPU memory, so mining speed depends on memory bandwidth, not raw hashing. This makes ASICs far less worthwhile than on SHA-256d; it does **not** make them impossible.
- Nodes verify on the CPU with a 16 MiB cache (no GPU needed).
- Full description: [`docs/STOMPHASH-SPEC.md`](docs/STOMPHASH-SPEC.md). Reference code: `src/stomphash.py`; GPU kernel: `src/kernels/stomphash.cl`.
- Before mining, each GPU checks its own results against the reference code and refuses to mine if they differ.

## Download the Windows app
Get **STOMP-POW-Setup.exe** from the [Releases page](../../releases/latest) and check it against
`SHA256SUMS.txt`. Windows may show a SmartScreen warning because the app isn't code-signed yet: click **More info →
Run anyway** if you downloaded it from the official page. Your wallet and chain data are kept in
`%LOCALAPPDATA%\STOMP-POW`.

## What is in here
- `src/`: node, consensus rules, mempool, wallet, gossip/peering, OpenCL miner, Tk dashboard (`boom_control_centre.py`).
- `tests/`: unit tests, including bit-exact kernel checks and a 3-node sync and fork test.
- `START-STOMP-POW.bat`: starts the dashboard on Windows.

## Quick start (Windows, NVIDIA GPU with 6 GB+ memory and an OpenCL driver)
1. Install 64-bit Python 3.10+.
2. `python -m pip install -r requirements-gpu.txt -r requirements-wallet.txt`
3. Double-click `START-STOMP-POW.bat`, then start the node and start mining. The first start builds the 1 GiB dataset on the GPU, which takes a few seconds.
4. Errors are written to `naughty_engine.txt` next to the project.

Run the tests: `cd tests && PYTHONPATH=../src python -m unittest discover -s .`

## Known limits
- StompHash is new and unreviewed, and no algorithm is ASIC-proof.
- No independent security review; consensus parameters (including the starting difficulty) are not frozen.
- Networking is for private/LAN testing; open internet peering is not ready.
- Changing consensus rules restarts the chain.

## License
MIT, see [`LICENSE`](LICENSE).
