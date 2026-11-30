# v17 fix
- FIXED: the attended Phase 2.5 ten-block test failed with `ValueError: previous target outside proof-of-work limit`.
  Cause: v16's new difficulty floor was below the test's made-up synthetic retarget start (1<<240). The check now starts
  inside the real floor. A regression test runs it under the real floor (unit tests used to hide this).
- The shipped `naughty_engine.txt` is a clean placeholder again (v15/v16 contained noise from my own test runs).
- The 30-minute endurance test PASSED on the RTX 3050 at 75% (peak 89.8 C, never reached the 91 C slowdown).

# v16 additions
- Difficulty floor: the retarget can never make blocks easier than 256x the starting difficulty (`REAL_POW_LIMIT`).
- New test `tests/test_multinode_sync.py`: 3 nodes on one machine gossip blocks, agree on balances, and resolve a fork.
- A flaky timing test (GPU load fill) was made robust. 128 tests pass.
- Public release folder (README, MIT licence, SPEC) is delivered separately as BOOM-POW-PUBLIC-RELEASE.zip.
- Reminder: delete the old chain.json before first run (the consensus rules changed in v15).

# v15 - REAL DIFFICULTY (14 s blocks) - CHAIN RESET REQUIRED
- Target block time is now **14 seconds** of REAL GPU hashing (`TARGET_SPACING_SECONDS = 14`).
- Starting difficulty is about **1.7 billion hashes per block** (`INITIAL_EXPECTED_HASHES`), based on your measured
  141.9 MH/s (about 120 MH/s at 85% intensity). Block times are random: they average ~14 s, some faster, some slower.
- The artificial hold is OFF (`MIN_BLOCK_SECONDS = 0`). The nonce search is effectively unlimited (the old 100,000,000
  cap would have failed most blocks), and the GPU uses large batches.
- This changes consensus: **delete/move your old chain data (chain.json) before starting**; old blocks are invalid.
- Unit tests and the short self-test tools still use the trivial `EASY_TEST_TARGET` on their own throw-away chains.
- Retarget (every 2016 blocks, max 4x) now aims at 14 s. Known item before any public launch: POW_LIMIT is still the
  easiest possible target.

# BOOM-POW Phase 2.5 - fixes and current behaviour

## Block cadence
- Every block takes **3 seconds** (`MIN_BLOCK_SECONDS` in `src/boom_rpc.py`). The GPU finds the block, the node holds it
  until 3 s have passed since the job started (STOP / thermal slowdown still interrupt instantly), then commits it.
- Chain time never runs more than 30 s ahead of the real clock (`pace_for_clock`). Previously blocks came ~7/s, each pushing
  the chain clock +1 s, so mining would die permanently after ~7,200 blocks (2-hour future-time rule).

## Node reliability (found from a real naughty_engine.txt)
- OneDrive/antivirus file locks (`WinError 5` on chain.json / mempool.json): saves retry for ~6 s; a failed save no longer
  turns an already-valid block into an error. Keep the folder OUTSIDE OneDrive (e.g. C:\\BOOM) for best results.
- A second node on port 8765 (Windows lets two processes share a port): the node now binds exclusively, only one node can use a
  data folder, and START NODE refuses if the port is already taken (it shows the owning PID).
- Start-up is fast: the chain is replayed without rewriting chain.json after every block (was O(n^2)).
- Per-block O(chain) rescans removed; mempool.json is only written when it changes; chain.json is saved compact.
- A damaged chain.json / mempool.json is moved to `*.corrupt-<time>` and the node starts clean instead of refusing to start.
- If a peer block arrives while mining, the stale block is retried automatically (no failure counted).
- The dashboard never blocks on the node (status, balance and history refresh run in background threads) and shows the
  node's real error text instead of a bare "HTTP 400".

## Miner continuity
- Transient errors are retried (5 in a row before stopping); expected cancels, clock waits and stale tips are not failures.
- Thermal sensor dropout: 25% immediately, stop only after 30 s with no reading.

## Diagnostics
- Everything is logged to `naughty_engine.txt` (time, component, traceback, context, GPU/OpenCL snapshot, node output).

## UI
- B-POW image header: fixed 126 px, pinned at the very top, tight-cropped so the lettering touches all edges, stretched across the full window width (including over the scrollbar column) with no spacing, title words drawn on top (`assets/b-pow-header.png`; install
  `pillow` for smooth scaling: `pip install -r requirements-gpu.txt`).

## GPU actually working
- At the staging difficulty (target 2^255) a block is found in the first kernel launch, which left the GPU ~idle. Now:
  - launches are much larger (about 655,000 hashes per launch on a 20-CU RTX 3050, was ~41,000), so GPU time dominates host overhead;
  - for the rest of each 3-second block interval the node keeps the GPU running the real SHA-256d kernel at the dashboard
    intensity (default 85%; 25% when hot). That load aims at an unreachable value, so it never creates a block or reward.
  - STOP / thermal slowdown interrupt it immediately; if OpenCL is unavailable the node just waits (and logs a warning).
- True mining load needs a harder difficulty. Run the dashboard's REAL OPENCL GPU BENCHMARK and send the MH/s figure.
