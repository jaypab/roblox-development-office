---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# Blade Strikers Prototype 0.1.7

30 October 2026. Continues the GDD's server-validated first playable milestone.

## Finite motion and action validation

An isolated reproduction showed that the previous ValidatePosition accepted a NaN
root position: ordinary comparisons with NaN did not trigger its bounds/distance
checks. The reproduction used an adapter, not malformed live character physics.

A shared server Spatial module now validates finite numbers, vectors, frames and
linear/angular velocities. Actor validation and heartbeat recovery reject invalid
motion or a damaged stored motion sample before action physics queries. Existing
recovery drops possession/charge and places the actor at its proper spawn. This is
validation/recovery, not a ban, punishment, health mechanic or new movement value.

BeginCharge and Strike now validate position before accepting charge or broadcasting
a swing. Nearly vertical facing has no usable horizontal aim: strike/control and
no-input dash reject it, and dribble releases possession safely. Explicit valid dash
input remains directional. Invalid ball motion requests a centre reset while
preserving live versus non-live phase; resets restore a clean CFrame and zero motion.
Malformed goal segments cannot award a goal. No normal power, cooldown, style,
match timer or roster setting changed.

The ownership check also keeps a stable owner reference when ValidatePosition itself
drops possession. Repeated nil-owner cleanup is harmless, avoiding a second cleanup
call indexing an owner already removed during validation.

## Evidence

- 25 targeted production-path checks passed with isolated motion adapters and an
  unparented finite ball: NaN/infinity rejection, normal values, motion recovery,
  safe horizontal aim, charge/strike rejection without effects/cooldown, dribble
  cleanup, malformed goal input and phase-preserving ball recovery. No invalid
  physics object was inserted into the live world.
- 49 match, 32 ball, 22 actor and 21 style-route checks passed on this build.
- An initial ball regression failed because an earlier invalid-position fixture left
  its validation stub false for the later timeout fixture. The setup now explicitly
  restores a valid actor between those cases, and adds an assertion that invalid
  position prevents BeginCharge. The corrected 32-check run passed.
- Twelve-second live single-client practice observed 80 samples of finite player,
  bot and ball motion, with two bots controlling, charging and striking. This is a
  short normal-play smoke check, not exhaustive device/latency coverage.
- All 16 production sources compiled and exactly matched local files in Edit.
- Runtime smoke driver removed; original library still has 3,839 VFX descendants
  and the archive still contains 48 sword models. No additional clients launched.

Evidence: exports/qa/spatial-validation-0.1.7.json and source-manifest-0.1.7.json.
Changed PlayerService, BallService and DesignConstants; added server Spatial.
Added tools/verify_spatial_fixtures.luau and runtime-only
tools/qa/SpatialSmokeServer.server.luau, and refined verify_ball_fixtures.luau.
Previous sources are retained in ServerStorage.BladeStrikersArchive.
Prototype016BeforeSpatial and exports/qa/backups/pre-0.1.7-spatial-sources.json.

## Limits

The tests do not prove that a remote client can transmit every malformed value
through Roblox physics replication; they prove current production validation and
recovery behavior when it encounters that state. This is not a complete security
audit. Actual focus-loss input, human gameplay/visual review, real 3v3/5v5 networking,
long-session/device profiling and independently confirmed cloud persistence remain
open. Shops, crates, inventory and persistence remain deferred. No publishing.

## Resumed handoff

After the user paused and resumed development, the newly connected Studio session
still contained 0.1.7. All 16 production sources were checked again: exact local
source matches and successful compilation. The prior runtime results were recovered
into the evidence file; they were not rerun or described as new runtime checks.
The save-menu and Ctrl+S attempts were stopped by native user-input guards, so this
pass does not claim a successful save dispatch. The existing preview rig observed in
Workspace was preserved as concurrent work. HANDOFF.md records the current scope,
evidence, setup limits and remaining checks for continuing development.

Official references checked 30 October 2026:
[client/server validation](https://create.roblox.com/docs/scripting/security/client-server-boundary),
[Vector3](https://create.roblox.com/docs/reference/engine/datatypes/Vector3).


Read AI Instructions, Home, Master Index, recent Development Log, project README, CURRENT STATE, KNOWN ISSUES, PROTOTYPE IMPLEMENTATION and SYSTEMS INDEX. Reviewed AGENTS, local GDD readiness, current live sources, existing test results and newly available create-roblox-game/setup skills. The section registry has no legacy project entry; no scaffold, tool install or fabricated gate approval was created. Local README/prototype notes, source hashes, evidence and HANDOFF were updated. Current source set remains the previously tested 0.1.7 implementation; no production mutation on resume. Original assets and Raw Sources retained.
