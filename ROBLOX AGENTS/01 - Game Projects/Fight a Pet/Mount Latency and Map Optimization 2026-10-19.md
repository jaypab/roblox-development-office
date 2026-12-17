---
project: Fight a Pet
type: implementation
status: verified-user-accepted
updated: 2026-10-20
---

# Mount responsiveness and map optimization — 2026-10-19

Implementation is present in the workspace and connected Studio. Controlled PC max-speed comparisons show a repeatable FPS improvement. On 2026-10-20, the user confirmed the fresh build's riding feel at 80 speed: “Smooth now”. Optimization acceptance is complete. Not published.

## Mount control

MountManager assigns the rider as network owner after unanchoring the assembled mount and attaching its rider. Mounts stream atomically. PetMountClient samples the existing keyboard/gamepad/touch controls and applies horizontal velocity in PreSimulation through shared MountMotion. GuardianMover holds only height; its horizontal force is zero to prevent the position servo slowing down the requested velocity. Movement no longer sends MountInput messages or waits for server input processing.

Server authority remains over speed upgrades, bounds, health and combat. MountManager checks replicated displacement against a replenishing speed budget, rejects invalid coordinates/velocities, and corrects room/door/boss bounds. Frozen states temporarily give ownership to the server and restore rider ownership on resume. Authorized teleports reset the accepted position. This is a tolerant movement envelope, not proof against every physics exploit.

Verified in live Studio: rider ownership, every mount part unanchored, atomic model, excess-speed correction, out-of-bounds correction, freeze/resume ownership, and teleport. Real input response measured 19.68 ms; horizontal velocity 28.0000 studs/s and average travel 27.956 studs/s over 1.523 seconds. A fresh check with the account's current target80 setting measured30.80ms response, velocity80.0001, average82.259 over0.981seconds and zero server corrections. The tests did not purchase/reset any speed upgrades. Literal zero latency is not claimed.

## Map utility

Run in the Studio command bar:

```lua
require(game.ServerScriptService.MapOptimizer).Run()
```

Custom scenery goes in Workspace.MapDecorations or Workspace.Environment. The utility also recognizes this project's BiomeProps, ExpansionProps, GardenDesign and named foliage. It preserves floors/walls, PreservePhysics-marked structures, NPCs, animated rigs, prompts and click interactions. Nonessential decoration loses shadows, collision, touch and query work. EssentialCollision=true retains a collider; CollisionShape='Hull' requests Hull, otherwise Box. Unsupported or ineffective fidelity writes are counted as failures. All 506 inspected source MeshParts already used Box.

WorldBuilder applies the pass on startup and StageGenerator builds optimized version-5 templates so later stages receive the same treatment. First pass removed 761 shadow flags, 32 colliders and 201 touch flags; the subsequent pass removed 761 query flags. These are reduced workloads, not an established FPS increase.

## Streaming and cleanup

Workspace.StreamingEnabled is true. Studio Properties and the separate binary build use StreamingTargetRadius=256 and StreamingMinRadius=64. Existing StreamOutBehavior=Opportunistic is retained. Radius properties are Not Scriptable; they were changed through Studio Properties and binary build serialization rather than a runtime assignment.

A distant atomic probe at X=-4000 was initially absent on the client, loaded after RequestStreamAroundAsync, and later streamed out; a nearby probe remained. The 300-stage generator test retained at most three rooms and 856 instances. A separate 150-stage production enemy/loot spawn-cleanup test retained at most three rooms, five enemies and 1,047 instances; sampled Lua memory ranged from 5,708 to 7,777 KB and returned to 5,974 KB at stage 125. Prior enemy folders were destroyed on each transition. Fixtures were destroyed afterward. Existing run cleanup also destroys its run world. These scoped results do not prove that every subsystem is leak-free over unlimited gameplay.

An additional sustained server test ran for221.996seconds through18 stages using production AI, attack, boss, defeat, clear and loot routines, isolated profiles and counted remote adapters. It processed90 enemy defeats,611 damage events,215 aura pulses and6 boss cast/resolve messages. The fixture retained at most3rooms/762instances. Lua samples recovered from3286KB at the first spawn to2222KB at the last clear. After destroying the completed test host, SceneAnalysisService returned the server's unparented-instance count to the baseline8 (active animation tracks/core event); no fixture models remained. The client count stayed22 (12 active Garden popup tweens and10 standard player-module objects). This verifies the tested server lifecycle, not remote VFX delivery or unlimited-duration/multi-client memory behavior.

## Verification and remaining work

A further native streaming test used production room templates and an additional replication focus moving at80studs/s through20stages. It left the player's character and primary focus unchanged. With2seconds of initial prefetch, all20 floors were present at entry, no missing-floor samples occurred, next-room lead times for the19 transitions were1.866–1.944seconds, and both client/server retained at most3rooms. Server cleanup destroyed18 obsolete rooms during progression and removed the final test world/focus. This test covers actual room-geometry streaming, not avatar collision traversal or enemy replication. Evidence: tests/streaming-route-results.json and the paired tests/streaming_route.server.luau / streaming_route.client.luau.

tests/optimization_runtime.luau covers movement geometry, invalid numbers, speed/diagonal/stop, structural and interaction preservation, decoration optimization, idempotence and a 300-stage room window. All14 checks passed after the query change. The sustained test uses tests/prepare_optimization_soak.luau and tests/optimization_soak.server.luau; native server Scripts cannot assign Source, so the preparation must run from command/plugin context. The initial preparation error was corrected and the restarted test finished successfully. tests/optimization-results.json aggregates the recorded checks and lifecycle samples; separate retained-instance and final parity artifacts preserve their scope. Final89 production Studio source/class hashes matched the packaged build, including query removal and client replication-readiness guard. The parity artifact is bound to the source manifest SHA256.

Initial capped shadow-only A/B comparisons stayed around60FPS; a fixed overview GPU/CPU comparison was inconclusive. An attempted240-FPS selection did not apply; the original Default(60FPS) setting remained. Studio virtual input did not reliably open the actual Core Settings panel, and stale hidden dropdown objects were not evidence of a changed cap. No preference change is claimed. SceneAnalysisService recorded113draw calls/144612triangles from the mounted view (98draws/128270triangles excluding shadows). A LibMP snapshot showed notable GPU-present waiting; inclusive timer totals are work volume across threads, not additive frame durations. Profiling was disabled afterward.

The user clarified that the PC stutter occurred while riding at maximum speed. A background-window sample ran around14-15FPS; explicitly activating Studio raised it to around55-57FPS. That background throttle is separate from production movement. Deferred render sampling showed camera-follow error below0.000001stud and zero server corrections on the foreground max80 route.

Depth blur then produced a repeatable foreground rendering cost. Two static on/off pairs measured54.32→58.42FPS and52.69→59.96FPS. Two matched riding routes (hub start0,-220; W1.7seconds; TargetSpeed80; first3frames excluded) measured55.19→59.74FPS and48.20→59.39FPS. Their P95 frame times improved20.20→18.33ms and23.40→18.76ms; all had zero server corrections and sub0.000001stud camera-follow error. WorldAtmosphere now disables FightAPetDepth on initialization and every biome preset, preserving Bloom/SunRays and color transitions. Fresh restart verified automatic disable, preset re-disable and retained other effects. The fresh-build route measured59.10FPS (P95 23.59ms, maximum39.16ms), so occasional frame spikes remain and a perfectly constant frame rate is not claimed. Results: tests/max-speed-route-results.json and tests/max-speed-fresh-build-results.json.

Final89-source parity was refreshed after the WorldAtmosphere change and is bound to the current manifest SHA256. The separate16045-instance build is current. The user accepted max-speed riding feel on 2026-10-20 (“Smooth now”); evidence is recorded in tests/optimization-user-acceptance.json. Broader multi-client/low-memory streaming checks remain a release consideration; the tested lifecycle scope is documented above.

## Primary references checked 2026-10-19

- https://create.roblox.com/docs/physics/network-ownership
- https://create.roblox.com/docs/scripting/security/network-ownership
- https://create.roblox.com/docs/workspace/streaming
- https://create.roblox.com/docs/reference/engine/classes/Workspace
- https://create.roblox.com/docs/reference/engine/enums/StreamOutBehavior
