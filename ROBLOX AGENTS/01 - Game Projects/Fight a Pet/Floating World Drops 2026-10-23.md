---
type: decision
scope: project
project: Fight a Pet
status: verified-local
created: 2026-10-23
updated: 2026-10-23
tags:
  - roblox
  - fight-a-pet
  - loot
---

# Floating dungeon shard and egg drops — verified locally

All ten shard tiers and ten egg tiers now use exact 3D asset clones with a gentle sine bob and continuous Y spin. They have rarity labels, E/touch collection prompts, server capacity/distance checks, floating full-bag warnings, and pickup sparks/audio. Eggs still bank only on returning to the ranch, as explicitly confirmed by the user during this task.

Studio is back in Edit mode. The separate build is `C:/roblox stuff/game/fight a pet/build/fightApet-current.rbxl`:108 sources and16,860 instances. Not published.

## Context, options and accepted decision

Source: `C:/Users/user/.codex/attachments/99153020-966f-4562-8eaa-c0d4ad53d93b/goal-objective.md`. The user requested floating/spinning world drops, exact ten-tier assets, overhead labels/prompts and secure capacity-limited pickup while preserving schema11, shard bag10-to260, stage weights and mutation energy. The user selected **Keep the existing return-to-ranch rule** for eggs rather than immediate banking.

The implementation uses one client RenderStepped registry and a shared deterministic pose, rather than sending every drop's transform over the network or making a separate loop per item. The server retains a fixed authoritative origin for pickup validation. Models stream atomically so anchored parts and the invisible centered anchor arrive together. This corrected a cold-session issue where a partially streamed model could acquire a small offset when animation began before the rest arrived.

## Implemented behavior

- `src/DropManager.luau` clones through the unchanged ShardUtil or EggAssets helper, preserving original asset names, geometry, rarity and highlights. Mixed Model/MeshPart/UnionOperation shards are normalized safely. Parts are anchored, noncollidable, nontouchable and nonqueryable; prompts handle collection. Models use Atomic streaming and a centered invisible DropAnchor/PrimaryPart so imported offsets cannot displace the interaction or label.
- `src/WorldDropMotion.luau` computes `CFrame.new(origin + Vector3.new(0, sin(elapsed*3)*0.4, 0)) * CFrame.Angles(0, rad(45)*elapsed, 0)`. The calculation derives directly from the original timestamp, so it does not accumulate positional drift. Every streamed active drop updates per frame, including drops away from the camera; removed or streamed-out instances leave the registry.
- `src/WorldDropController.luau` tracks CollectionService tag DungeonWorldDrop, animates from DropOrigin/DropStartedAt and handles server feedback. Success spawns18 local spark particles and the verified built-in electronicping sound at the pickup position, even though the server model has already been removed. Feedback anchors/GUI/audio are removed after1.2s, with a20-effect cap. Warnings use camera-relative height5.5 and rise2 studs, above the item label/prompt; success starts at4. Text is compact210x42 and fades over1s. Feedback effects are distance-limited to225 studs; drop animation itself is not distance-frozen.
- Every model has a120x40 BillboardGui at StudsOffset(0,2.5,0), rarity-colored item text, dark translucent rounded background and matching rarity border. Text reads e.g. Mythic Shard or Celestial Egg. Labels display within100 studs. ProximityPrompt ActionText Collect, ObjectText rarity/item, E key, HoldDuration0 and MaxActivationDistance10 use Roblox's native keyboard/touch prompt.
- DungeonEngine records each defeated enemy's floor position before destroying its model. The existing room-clear loot budget now spawns at recorded enemy locations,2.5 studs above the floor, with the previous positions retained only as a fallback when no enemy positions exist. Existing two egg rolls, room shard chance/amount and stage/Luck rarity rolls remain. This changes presentation/placement without multiplying reward opportunities per enemy.
- Pickup validates the current owner's cleared, non-ending run, actual loot-folder membership, item type/rarity and10-stud horizontal distance using the existing mount-range validator. A per-model in-flight guard and0.35-second retry throttle prevent overlapping save attempts and full-bag spam. ShardService still performs candidate-save/commit; failure leaves the same model and count unchanged. A successful saved shard pickup destroys the model and syncs state. Full shards send the existing Merchant/Forge guidance plus floating Shard Backpack Full!.
- Eggs check the run's current count against existing profile.BackpackLimit, preserve authoritative ID/stage/rarity, sync the run HUD and remove only the collected model. A full bag sends Egg Backpack Full! Upgrade at Merchant. and floating Egg Backpack Full!, leaving the egg available. Eggs remain unbanked until the existing CommitEggs extraction transaction; no persistence schema or death/extraction reward policy changed.
- ClientMain initializes the drop controller independently of HUD initialization, so edited GUI elements cannot prevent drop animation from starting. Runtime WorldDropFeedback is a server-created RemoteEvent and carries only cosmetic success/warning data to the collecting client.

## Requirement-by-requirement acceptance audit

Evidence paths below are relative to `C:/roblox stuff/game/fight a pet/`.

| Objective requirement | Authoritative evidence inspected |
|---|---|
| Exact 3D assets for ten shards and ten eggs; mixed-class centering and anchored safety | `tests/world-drop-server-results.json`:273 passing checks across all20 variants, exact source names, centered pivot/anchor, every part anchored/noncolliding/nonqueryable/nontouchable; actual production asset helpers unchanged. `tests/world-drop-client-results.json`:107 passing checks, including client bounding centers for every variant. |
| Spawn at defeated-enemy death position | Server test exercises the real combat Pulse→enemy defeat→Clear→Loot path with isolated enemies. Records positions before model destruction and verifies the resulting shard origin against the third defeated enemy's floor position. Room reward chance and stage/Luck tables remain unchanged. |
| Sine bob0.4/frequency3 and Y spin45 degrees/s, smooth every frame, no drift | Shared pure pose assertions, actual RenderStepped samples for every variant, far active-model animation and registry removal checks in the107-check client suite; server origin remains fixed during client motion. |
| Correct overhead label120x40/offset2.5, rarity color/name, native E/touch prompt/10 range | Every variant checked by server suite; native Studio view showed Common Shard label and E Collect prompt. Native E fired the real Prompt.Triggered connection into a separate fake inventory. |
| Server ownership/distance/capacity checks, reject full and retain ground drop | Server suite checks other player, active combat, >10-stud distance, base10 and upgraded260 limits; shard261 remains available. Full egg and shard retain their exact models/counts. Failed shard save and simultaneous retry are covered. |
| Successful pickup updates correct rarity, cue, HUD and removes drop | Native E pickup returned Collected Common Shard!, removed the model and changed the isolated count9→10. `tests/world-drop-native-results.json` records native pickup/full retention and actual production HUD renderer output SHARDS:10/10 and EGGS2/3 from a temporary fake state, then restoration of the original HUD state. Server Sync calls and correctly typed run eggs are covered. Client suite verifies particle/sound instances, warning text, raised warning position and timed cleanup. |
| Preserve extraction rule and save data securely | Server tests keep collected eggs outside banked profile.Eggs, then execute production RunSessionManager.End with CommitEggs stub and verify typed extraction and world/run cleanup. Shards continue through the unchanged atomic ShardService save path. No real account grants/resets/test inventory writes. |
| Preserve schema11, bag10/+5 per level/max260, stage weights and Forge infusion | `tests/world-drop-build-results.json`:102 existing sources byte-identical to the preceding105-source baseline. Only DungeonEngine, the RunSessionManager egg guard and ClientMain changed; three new modules added. ShardConfig, ShardService, InventoryManager, upgrade configs, ShardUtil/EggAssets, Forge modules, HUD layout and weights remain identical. |
| Exact local build and production Studio parity, clean fixture removal | Same build result:216 source comparisons, all108 package sources matching Edit normalized length/Adler32 and separate place exact bytes;16,860 instances; no temporary fixtures. `tests/shard-build-results.json`:276 native shard property/CSG comparisons. `tests/editable-hud-build-results.json`:22,822 authored GUI comparisons,567 nodes. Final Studio Edit verified. |

The core server/client suites contain380 passing assertions (273+107). Native pickup/full-bag/HUD checks and build/native-asset/GUI comparisons are separate scoped evidence, not included in that380 count. Existing mutation-energy and Forge test artifacts remain historical evidence; their untouched source bytes prove preservation for this change, rather than pretending those older runs were rerun today.

## Reference inspection and primary API evidence

The available reference `C:/Users/user/Videos/Screen Recordings/Screen Recording 2026-10-23 144822.mp4` is8.58s,1920x1008 at30fps. The contact sheet in `tmp/drop-reference/contact.png` samples0,2,4,6 and8s; it shows mounted combat followed by floating pickup particles/items and collection feedback. These are sampled observations, not a claim of full frame-by-frame analysis. The exact spin/bob numbers come from the user's written specification. Source file hash/metadata are recorded in `references/world-drop-reference.json`.

Roblox primary documentation inspected2026-10-23: [Instance streaming — Atomic](https://create.roblox.com/docs/workspace/streaming#atomic) describes initial descendants streaming together and whole-model stream-out; [ModelStreamingMode](https://create.roblox.com/docs/reference/engine/enums/ModelStreamingMode) confirms the enum. The local cold-session all20-model test verifies the implementation in this Studio version.

## Findings, limitations and next step

Studio's background/offscreen capture did not lay out some BillboardGui content; native computer-use inspection after bringing Studio forward showed the labels and prompt correctly. Native review caught warning/prompt overlap; feedback now uses a higher camera-relative offset, verified by the final client suite. Native prompt tests temporarily disabled competing Temple prompts locally and restored them; production dungeon prompts are unchanged. Screen review and temporary camera overrides ended on returning to Edit.

The desktop native view and all20 replicated variants were checked; physical phone/tablet input, concurrent live servers, publication and published backend rejoin were not performed. Atomic stream-in and instance-removal cleanup were tested; artificially forcing a real player to disconnect or low-memory stream-out was not claimed. The next step is player review of the local build, followed by authorized publication/device acceptance.

## Vault maintenance and provenance

Read: AI Instructions, Home, Master Index, recent Development Log; project Overview, Current Development State, Technical Decisions, Known Issues, Roadmap, Mutation and Shards, Backpack and Capacity Upgrades, Egg Collection and Extraction, Dungeon Stages and Enemies, Egg Rarity and Rewards; the current goal file, production sources and supplied reference video samples. Existing maintenance workflow/decision template were already read in this chat. Files created/appended are listed in `build/vault-world-drop-updates.json`; the apply result verifies prior bytes and link targets. Raw Sources remain unchanged. This extends the recorded drop presentation; it does not supersede deterministic mutation or return-to-ranch decisions.


## [2026-10-23] Circular drops — widened and centered by latest user instructions
Original goal requested a4.5-stud ring around final death point. User subsequently requested more separation and middle-of-stage placement: final radius6.5 and center(LaneX,0,StageStart+RoomLength/2) supersede those details. Existing two egg rolls plus optional single shard share one angular budget; no reward/weight changes. Downward floor raycasts, half-height+.5 hover clearance, per-index .3*sin(elapsed*3+index) bob,45deg/s spin, fixed X/Z. All ten egg/shard tiers use unchanged mixed-class helpers. Billboards120x40/offset2.2; E Collect and server validation9studs. Full bag/save-failure/duplicate/concurrent guards, saved shards and return-to-ranch eggs preserved.390server+107client assertions pass; stage-center checks1/5/36/140, native E fake-inventory full-retain then successful pickup, separate production HUD counter render. Native test preceded radius/center steering; pickup code unchanged.104previous sources byte-identical, only four drop/engine/motion/controller modules changed and matchStudioEdit.108-source/16,860-instance separate build,276native shard and22,822saved-GUI checks pass. Fixtures removed; StudioEdit; notpublished, no deliberate real-profile transaction. Background capture limitations mean no final native screenshot certification. Evidence: workspace CIRCULAR_DROP_STATUS.md, tests/circular-drop-results.json and tests/circular-drop-completion-audit.json. Next: user local Play review of centered6.5ring. Raw Sources untouched.

