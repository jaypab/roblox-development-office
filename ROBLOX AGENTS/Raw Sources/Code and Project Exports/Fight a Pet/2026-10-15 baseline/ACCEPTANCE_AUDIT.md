# Fight a Pet acceptance audit

**Current enemy acceptance:** [TIERED_ENEMY_STATUS.md](TIERED_ENEMY_STATUS.md) covers the latest infinite tiered spawning specification, its seven acceptance criteria, and saved runtime evidence. Wave counts, enemy selection, animations and build counts in older descriptions below are superseded.

**World update:** [WORLD_ENVIRONMENT_STATUS.md](WORLD_ENVIRONMENT_STATUS.md) is the current environment acceptance report. It supersedes the seven-stage/X-axis geometry and older build counts below. The current temple preserves eight gardens and eight spawn points.

The attached specification applies to fight a pet by user confirmation. Current Studio place: **138632412329123** (universe **10770940074**). The user authorized replacement procedural animations for inaccessible Animal Pack animation assets.

| Specification criterion | Current evidence | Verification scope |
| --- | --- | --- |
| Linear safezone leading into Stage 1 | Studio source/world audit locates Shop at X=-265, expanded ranch centered at X=-60, gate at X=104, and seven gated stage models. Map reference and world were visually inspected. | Current Studio world; seven-stage progression also exercised. |
| Egg purchase rolls an Animal Pack pet and updates the grid | 40-check runtime acceptance covers price, rarity weights, imported model selection, inventory mutation and cooldown. Controlled Chupacabra hatch charged 25 shards and displayed Epic Chupacabra. Touch selected an inventory card. | Server hatch path and client reveal/grid; controlled rarity choice was used for Chupacabra. |
| Mount constraints without physics jitter | RigidConstraint/GuardianTurner/GuardianMover checks passed. A 12-second movement test covered 160.25 studs, with zero measured rider attachment separation and maximum vertical drift of 0.000000381 studs. | Local Studio movement. Network-latency behavior remains untested. |
| Server radial damage matches the ring | Runtime checks hit an enemy inside the radius and exclude one outside. Current server source uses GetPartBoundsInRadius at 0.6-second intervals; client ring uses the mount radius. | Single-client runtime combat and current source. |
| Extraction saves eggs; death loses run eggs and retains shards | Runtime extraction/death and extraction-race checks passed. Ten real DataStore checks cover egg recovery, shards/power recovery, transaction idempotency, competing-session rejection and lease release. | Real isolated DataStore record, cleaned afterward; real-player cross-server recovery is not yet exercised. |
| Responsive Simulator-style HUD and required icons | Phone/tablet visual checks, loaded heart/coin assets, gradients/strokes/rounded frames and FredokaOne. Emulated touch opened/selected/closed inventory, confirmed a hatch reveal and moved the mount. Buttons use a minimum 64 logical pixels. | Device emulation; physical hardware not tested. |

Supporting requirements are exercised by the runtime acceptance suite: backpack capacity three and duplicate protection; 12.5% room-clear healing; gate opening; all six boundaries; red boss telegraphs and dodge response; extraction timing; death cancellation; reward idempotency. Garden remote checks verified passive power and recall, and rejected mount/garden changes during a dungeon run.

The continuous traversal test cleared all seven stages and extracted in 71.48 seconds using normal Epic Chupacabra stats and physics movement. It used programmatic steering and initial entrance setup, rather than a manual playthrough.

All nine pets passed Idle, Walk and ReturnedIdle checks (27 checks, no missing configured bones). Chupacabra retains uploaded Walk 101839855521067. The other eight rigs use authored procedural gait profiles. Visual inspection was a spot-check, not a detailed animation art review.

## Outstanding verification

- Multiplayer gameplay isolation: two automated StudioTestService launches connected zero clients, so the isolation assertions did not execute. The temporary manual-launch harness was removed during the eight-player map correction. No successful networked multiplayer isolation result has been received.
- The generated build has 751 saved instances and 21 verified source scripts; WorldBuilder upgrades its older saved hub to LayoutVersion 2 at runtime, including the exported normalized Chupacabra. Binary decoding and property/source round-trips passed. Opening that generated file in a fresh Studio instance has not been verified.
- Physical-device testing, adverse network conditions and full manual playthrough are not proven by the recorded local/emulated tests.

Current runtime-tested Studio edits are authoritative. No claim is made that these edits have been published as the latest live Roblox release.

## User clarification: eight-player layout
The current Studio map contains eight private gardens, eight spawn points and 32 pet beds. RanchManager assigns unique homes and places pets by owner, and spawn/respawn/extraction now use the player's assigned point. All 62 ranch checks passed (real local player plus seven allocation fixtures; not eight networked clients). The prior map is backed up in ServerStorage.

Studio reports Players.MaxPlayers=60; verify that the saved Creator Dashboard Max Players setting is 8. The connected browser is awaiting user sign-in, so the dashboard setting itself has not been read or changed. A runtime eight-slot limit is implemented, but this does not replace the matchmaking setting.
