# v20 - FIRST DOWNLOADABLE WINDOWS APP (STOMP-POW 1.0.0)
- **Windows app:** `STOMP-POW.exe` (dashboard, node, miner) with a proper installer (`STOMP-POW-Setup-1.0.0.exe`):
  Start-menu and desktop shortcuts, uninstaller, no admin rights needed.
- **Built by GitHub:** `.github/workflows/build-windows-app.yml` builds it on GitHub's Windows machines. It runs the
  tests, builds the app, runs the app's own end-to-end self-test (including starting a real node), then builds the
  installer and attaches it to your GitHub Release with SHA256SUMS. See **PUBLISH-THE-APP.md**.
- **New entry point:** `src/stomp_pow_app.py`. `STOMP-POW.exe --self-test` checks an installation; the dashboard
  starts the node and tools as `STOMP-POW.exe -m <module>` (only STOMP-POW's own modules are allowed).
- **Where data goes:** the installed app keeps wallets, chain, token and logs in `%LOCALAPPDATA%\STOMP-POW`
  (`src/boom_paths.py`). Running from the source folder with START-STOMP-POW.bat works exactly as before.
- **FIXED, possible coin loss:** BOOM1 addresses are now checked for their single canonical spelling. Before, up to
  8 different-looking strings (differing in the last character) passed the checksum, and coins sent to a look-alike
  would have been unspendable. Existing real addresses are unaffected and no chain reset is needed.
- 157 tests pass. The `.exe` itself could not be built or run in this Linux workspace; GitHub's build does that
  and refuses to publish if the app's self-test fails.

# v19 - RENAMED: STOMP-POW project, StompHash algorithm
- The project is now **STOMP-POW** and the proof-of-work algorithm is **StompHash** (same design as the
  v18 algorithm; see `docs/STOMPHASH-SPEC.md`). Launcher: **START-STOMP-POW.bat**.
- Unchanged on purpose: the coin stays **BOOM**, addresses stay **BOOM1...**, the developer address and your wallets
  keep working (the wallet's internal signing labels were deliberately left as they were), data folders keep
  their names, and the B-POW header is untouched. Old dated audit reports are kept as originally written.
- New network ID `stomp-pow-phase2.6-stomphash-private-staging-v1` = **new chain again**: an existing v17 or v18
  `chain.json` is renamed automatically (kept, not deleted) and mining restarts at block 1.
- StompHash's seed text changed with the name, so all hash values changed; the GPU kernel was re-verified against
  the Python reference at full 1 GiB size.

# v18 - NEW PROOF-OF-WORK: StompHash (memory-hard, ASIC-resistant design) - NEW CHAIN
- Mining no longer uses SHA-256d. STOMP-POW now has its own algorithm, **StompHash** (see
  `docs/STOMPHASH-SPEC.md`): every hash makes 64 dependent random reads from a **1 GiB dataset** held in
  GPU memory, so speed depends on memory bandwidth, which GPUs are good at and ASICs gain little on.
  Honest limit: no algorithm is ASIC-proof, and StompHash is new and unreviewed.
- Nodes verify blocks on the CPU with only a 16 MiB cache (about 0.07-0.2 s per block in Python). No GPU is needed to run a node.
- The GPU kernel was compiled as C here and matched the Python reference bit for bit, including a full 1 GiB
  dataset at real size. It has NOT run on a real GPU yet. Before mining, every GPU checks itself against the
  reference and refuses to mine on any mismatch ("StompHash GPU self-check failed" in naughty_engine.txt).
- **New network (new chain).** On first start, your old SHA-256d `chain.json` is renamed (kept, not deleted)
  and a fresh StompHash chain starts at block 1. The launcher checks the new kernel file.
- First mining start builds the dataset on the GPU (a few seconds, once per epoch / about 28 h).
- Starting difficulty is **provisional** (about 100M hashes per block, around 14 s at about 7 MH/s). Run **REAL OPENCL
  GPU BENCHMARK** and send the `estimated_hashrate_hs` so it can be calibrated.
- Restart is fast: a node re-checks StompHash for its newest 24 saved blocks; blocks from peers are always fully checked.
- **Dashboard:** psychedelic background below the header (generated pattern, `src/boom_glass.py`). Panels and
  text labels are see-through: each shows the exact slice of the pattern behind it, darkened so words and numbers
  stay readable. Buttons, entry boxes and logs stay solid. The B-POW header is untouched. If Pillow/Tk image support
  is missing, the dashboard falls back to the plain theme and logs one warning.
- Old SHA-256d kernel removed. 145 tests pass (new: `tests/test_stomphash.py`).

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
- Public release folder (README, MIT licence, SPEC) is delivered separately as STOMP-POW-PUBLIC-RELEASE.zip.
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

# STOMP-POW Phase 2.5 - fixes and current behaviour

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
