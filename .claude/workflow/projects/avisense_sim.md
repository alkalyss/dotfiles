# Project profile: avisense_sim

What agents need to know about this project on this machine, beyond the repository's own
documents. The repository's `CLAUDE.md` holds the user's rules and the pitfalls; read it first.
This file says how to get things done in a worktree here.

The project is a Unity 6 simulator. Pull requests go to `AviSense/avisense_simulation` on GitHub,
against `main`.

## Limits

- **Disk** (for the orchestrator). A worktree with a Unity `Library` takes 3.3 GB and the disk is
  short. At most two implementers at once.
- **One batch Unity at a time**, across all agents: about 10 GB of RAM is free while the user's
  editor is open. Hold the lock below for every run.
- **The user's editor is usually open on the main checkout.** A second Unity cannot open that
  project, which is why all builds and tests run in the worktree.

## What is read from the main checkout

- The `UNITY` line of its `.env`: the path of the editor's binary. `.env` exists only there and
  holds credentials. Do not copy it into the worktree.
- Its `Library/PackageCache`, copied into the worktree before the first Unity run.

## The scratch folder

`<worktree>/Logs/agent/`. `Logs` is ignored by git, and Unity empties `Temp` on its own, so
nothing kept in `Temp` survives.

## Running Unity in the worktree

The worktree serves as "the copy" in `CLAUDE.md`'s section "Working while the Unity editor is
open". Of that section's four steps only the second applies: the worktree is already a checkout,
and results are written in place. What this machine adds:

- **LFS files.** A fresh worktree holds pointers, not the files: `git lfs ls-files` marks them
  `-`, and the lightmap and the vehicles model are about 130 bytes each. Run `git lfs checkout`
  in the worktree before a player build, a Play mode run or anything that renders Metlen. It
  fills them from the local store (40 MB) and leaves `git status` clean. EditMode tests pass
  without it.
- **PackageCache.** If `<worktree>/Library/PackageCache` does not exist, copy it first, as two
  separate commands (a compound command is refused): `mkdir -p <worktree>/Library`, then
  `cp -a <main checkout>/Library/PackageCache <worktree>/Library/` (2.8 GB, a few seconds).
  Without it the first import takes 10 to 25 minutes.
- **One script per run**, written to the scratch folder and run with `zsh <script>`:

  ```
  UNITY=$(sed -n 's/^UNITY=//p' <main checkout>/.env)
  start=$(date +%s)
  flock /tmp/avisense-sim-unity.lock timeout 480 "$UNITY" -batchmode -projectPath <worktree> \
    -runTests -testPlatform EditMode -testResults <worktree>/Logs/agent/editmode.xml \
    -logFile <worktree>/Logs/agent/editmode.log
  echo "exit=$? secs=$(( $(date +%s) - start ))" > <worktree>/Logs/agent/editmode.done
  ```

  The lock is `/tmp/avisense-sim-unity.lock`. A test run ends by itself; `-quit` belongs to
  `-executeMethod` runs.
- **How long things take.** EditMode tests: about 70 s in a fresh worktree with the PackageCache
  copied (the first import is most of it). There were 169 tests at `8f40bee`; the number grows,
  and a lower one means an assembly was left out. A player build: about three minutes the first
  time in a worktree, 20 s to a minute after that. Anything that can pass nine minutes needs a
  larger `timeout` and a background run.
- **Reading the result.** `grep -m1 -o '<test-run [^>]*>' <the results file>` prints the totals
  of a test run. A compile error shows in the log as `error CS`.
- **A hung run.** If a run hangs with an idle CPU, see `CLAUDE.md`: it needs `kill -9` and
  `<worktree>/Temp/UnityLockfile` removed before the next run.

## The kinds of check

- **EditMode tests**, as above. They run inside one frame and miss whatever needs frames to pass.
- **Play mode in batch**, per `CLAUDE.md`, for anything that depends on `Update`, GPU readbacks
  or values set once.
- **The built player.** A script that runs
  `export UNITY=$(sed -n 's/^UNITY=//p' <main checkout>/.env)` and then
  `flock /tmp/avisense-sim-unity.lock timeout 600 <worktree>/Tools/build_player.sh --rebuild`.
  Its build log is `<worktree>/Logs/player_build.log`. Run the player with no display as
  `CLAUDE.md` describes.
- **The image.** `compose.yaml` tags the image `avisense-sim`, which is also the user's image,
  and reads `.env`. Give the test its own tag with an override file in the scratch folder
  (`services: {sim: {image: avisense-sim-<branch>}}`), put the test `.env` of "Shared state" in
  the worktree, and run
  `docker compose -f compose.yaml -f Logs/agent/compose.override.yaml up --build`. Afterwards
  `docker rmi avisense-sim-<branch>` and delete the test `.env`.
- **A LiveKit subscriber**, per `CLAUDE.md`'s last section, to judge what is actually received.

The built-player and image checks were run by hand from these pieces but not yet by an agent
following this text.

## Shared state

- **The dev server and the Avisense API.** A run against them registers the simulator's cameras
  and lidars in its place and deletes every other one there. Checks run against a local LiveKit
  server instead, with these settings in a test `.env` in the worktree or in the run's script:
  `SIM_LIVEKIT_URL=ws://localhost:7880`, `SIM_LIVEKIT_API_KEY=devkey`,
  `SIM_LIVEKIT_API_SECRET=secret`, `SIM_GROUP=simulation`, and a `SIM_PLACE` of the test's own.
  Set all three LiveKit settings in every run: with the key and the secret both set the simulator
  signs its own tokens and never calls the API; without them it uses whatever the session's
  environment carries.
- **Port 7880** is the local LiveKit server's. If it is taken, another agent's check is running:
  wait for it. Stop the server you started.

## Rules of the repository that slip most easily

- Every file made by hand gets its `.meta` before Unity sees it, with a GUID of its own (32 hex
  characters, for example from `python3 -c "import uuid; print(uuid.uuid4().hex)"`). Copy the
  shape of a neighbouring `.meta` of the same kind of file.
- A file over 5 MB goes in Git LFS, listed by path in `.gitattributes`
  (`find . -size +5M` outside `Library`, `Temp` and `.git`).
- A Unity build edits four tracked files on its own (listed in `CLAUDE.md`'s pitfalls). They stay
  out of the commits; `git checkout -- <file>` restores them.
- No generator or helper script stays in the repository unless the user asked for it.
- Commit messages are one short line; a large change is split into small commits.

## After the pull request is open

Delete `Library`, and `Temp` and `Builds` where they exist (over 3 GB together). Keep
`Logs/agent/`. A Unity run also leaves small files that git ignores: `*.csproj`, `.slnx`,
`.vscode/`, `UserSettings/`, `Logs/shadercompiler-*.log`, and
`Assets/Resources/LiveKitSdkVersionInfo.txt` with its `.meta`. They can stay.
