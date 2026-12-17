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

# Blade Strikers Prototype 0.1.6

30 October 2026. GDD first playable milestone; one-client testing only.

## Character recovery and isolation

An isolated real-rig test passed 15 checks before reproducing a lifecycle gap:
removing a live character left its server charge active until timeout. The server
now listens to CharacterRemoving as well as death. It clears possession, charge and
dash state during removal, and releases the outgoing character's event listeners.
Delayed character setup checks that the actor and character are still current.
Leaving disconnects both player and character listeners. Repeated sword equip is
idempotent, and a right hand arriving later can trigger equip.

The fix does not change team selection or add substitutions. A replacement avatar
keeps its existing match membership, team slot and style, receives one cosmetic sword
and returns to the corresponding spawn. Normal respawn timing remains Roblox's
existing behavior; no new tactical benefit or health mechanic was added.

## Verification

- 22 isolated production actor/ball checks passed using temporary real Parts and
  Humanoids plus a fake identity. Checks cover waiting-player action rejection and
  physical lobby recovery, selected spawn, phase freeze/unfreeze, falling and
  impossible-movement recovery, directional dash/cooldown, character replacement,
  stale charge rejection, equip idempotency and listener disconnection.
- 12 integration checks passed on the actual single connected player in practice,
  using LoadCharacterAsync. The driver began a server-accepted charge and dash,
  established ball possession as fixture setup, then respawned the player. It
  verified cleared charge/possession/dash, rejected the old charge's release,
  retained team/slot/style, field spawn and exactly one sword on the new avatar.
  This proves the server lifecycle in one client; it does not prove physical ball
  pickup in that sequence, local menu/focus cancellation or real-client concurrency.
- 49 match and 31 ball regression checks passed on the current build.
- All 15 production sources compiled and exactly matched local files in Edit.
- The final startup log contained build 0.1.6 ready and existing weld-plugin messages,
  with no production-script error observed.
- Temporary actor fixture and live driver were removed. Preserved originals still
  include 3,839 VFX descendants and 48 archived sword models.

Evidence: exports/qa/actor-lifecycle-0.1.6.json. Previous PlayerService and
DesignConstants are in ServerStorage.BladeStrikersArchive.Prototype015BeforeLifecycle
and exports/qa/backups/pre-0.1.6-lifecycle-sources.json. Local source changes are
src/Server/PlayerService.luau and src/Shared/DesignConstants.luau; the two added QA
files are tools/verify_actor_fixtures.luau and tools/qa/ActorLifecycleServer.server.luau.
The integration driver is not installed in Edit.

Studio returned to Edit with the normal single-player Test dropdown. Save to Roblox
was requested for the current place without publishing. Reopening/cloud persistence
has not been verified. The prior 0.1.5 unsaved-status note is historical.

## Remaining validation

Real Roblox menu and focus interruption remain end-to-end input checks; the actual
server respawn requirement now has direct evidence. Human shot/receive/dash feel,
complete style action presentation, both-mode real-client networking, device profiling
and final competitive tuning remain open. No multi-client test is to be launched on
this PC. Economy, crates, inventory and persistence remain deferred by the GDD.

Current API checked 30 October 2026:
[Player character lifecycle](https://create.roblox.com/docs/reference/engine/classes/Player).

Vault read set: AI Instructions, Home, Master Index, recent Development Log, project README, CURRENT STATE, DECISIONS AND CHANGELOG, PROTOTYPE IMPLEMENTATION and KNOWN ISSUES. Local GDD/prototype notes and live sources also reviewed. Current source changes: PlayerService and DesignConstants; new isolated actor and one-client integration QA drivers, evidence, source manifest, local README/prototype notes. Original assets/raw sources retained.
