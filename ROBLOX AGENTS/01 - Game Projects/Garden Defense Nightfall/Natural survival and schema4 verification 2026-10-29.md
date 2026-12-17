---
type: session
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-29
updated: 2026-10-29
tags:
  - roblox
  - project/nightfall
  - verification/core-loop
---

# Current map and gameplay-loop verification — 2026-10-29

The cemetery expansion and the following server-side verification are complete within the stated scopes. Full MVP acceptance remains open. The user will set server capacity later; desktop automation is off after the latest physical Esc.

Target: Garden Defense: Nightfall, place138821549351596/universe10773424514. Original GDD SHA256 remains `099AF8DB01C0E38F81785CCE57AAC60FF5949BB04FE92301F39FF6D52BEDB6C0`.

## Current evidence

| Area | Observed result | Evidence |
| --- | --- | --- |
| Finished map |720×720 ground,8gardens,240graves,8crypts,184forest trees;135staging assets archived;256garden anchors unchanged;16engine route queries succeeded | MAP_EXPANSION_STATUS.md |
| Fresh client startup | Actual garden assignment/spawn(-110,4.65,-84), Ready profile, bound combat HUD, navigation/destinations, ownership metadata and native PlayerList passed. Later fresh join also bound another randomly assigned garden correctly | Recorded MCP client/server observations; no console errors beyond plugin loading in the inspected fresh sessions |
| Starter/milestone waves | Three mature starter Peashooters cleared Days1–7/14; fresh Day31 starter case breached. Core100 and3plants survived the cleared cases | tests/expanded-map-natural-results.json |
| Seven-wave progression | Retained plants/XP/coins across Days1–7;140rewards,90paid full repairs,150endingcoins,410PeaXP,3living plants/core100;132.58s fighting | tests/sequential-survival-results.json |
| Natural breach and recovery | Day19natural core breach at23.90s; full30.11s protection; recovery owner had0coins/seeds and broken structures. Three subsequent bat-cleared waves used real0.65s cooldowns; scripted16-stud/s routes bought/grew/moved/removed a defense without refund, then bought/grew/harvested a crop. EndDay4/20coins/350retainedXP;182.61s total | tests/integrated-recovery-results.json |
| Concurrent isolation | During that natural reset, active Day31/Day12garden clocks/generations/core and enemy identities/HP/stats/positions/pending flags matched immediately before/after; other waves continued. Shared paths stayed capped2 | tests/integrated-recovery-results.json;7141checks include repeated bounds/budget checks, not7141distinct scenarios |
| Current-fence pets | Common Puppy/Rabbit, intact closed level1fence, no plants/player attacks: Day1cleared in53.08s,10coins,core95,PuppyXP35/RabbitXP55. Gate broke naturally | tests/current-fence-pets-results.json |
| Progressed Day31 |3level10 Peashooters, paid tier3fence and2common level1pets cleared toDay32in27.02s with3plants/core100. Fixture450coins paid115fence+200eggs;135→195wavecoins. Gate ended broken. Both pets had0XP because plants cleared this case before pet contribution; the separate pet trial proves assistance | tests/progressed-day31-results.json |
| Actual backend |42checks passed schema3→4 migration, paid whole-fence upgrades,50pets/2equips, individual/typeXP, damaged/broken tier4structures, growing placements, removal staying absent and freshDay1rejoin. Uncached reads; unique verification key deleted | tests/schema4-collections-backend-results.json |
| Saving races under current schema4 |37checks passed queued removal/autosave/close, outage/lost-response replay and different-garden reload with full collection retention. Fixture reservation updated for the user's random assignment; production allocator unchanged | tests/schema4-removal-race-results.json; gated in-memory backend, separate from actual-backend durability evidence |
| Eight-garden server load |160plants/16pets/up to48enemies;111steps/12.06s;all8gardens moved;path cap2;mean5.74ms,p959.87ms,max11.93ms | tests/expanded-map-load-results.json; server-controller sample only |
| Saved place | `GardenDefense-Nightfall.rbxl`,651,679bytes,SHA256`7DCEDEEC0FF0B468AE484DF73FFA690F3D505D760BBB4EC281875B3116C9AF4A`; parsed map structure and31sources match both local files and a fresh Studio source export. No temporary test objects | tests/checkpoint-inspection.json; checkpoints/finished-map-2026-10-29/validated-source-snapshot.json |

## What changed

The map increment installed `CemeteryExpansion` and small streaming/navigation/board-binding/whole-fence HUD changes while preserving the user's newer schema4, fence appearance, ten tiers, garden interiors and boards. Paid upgrades were enabled per explicit user decision. Verification added disposable test scripts and result files; it did not change production enemy stats, rewards, crop/seed/egg prices, day/night durations or actual player balances/inventory.

Observed starter and progressed cases provide no reason to make an arbitrary global difficulty change. Prices and pacing remain provisional: the recorded cases establish functional survival/recovery routes, not final human balance or a long-term farming-income optimum. Other-garden tier10 defenses and prepared plants in the isolation fixture are setup for concurrent-wave observation, not an economy claim.

Normal profile keys were not used by verification fixtures. Ordinary Play loaded/saved the real player's legitimate progress through the existing game; no test grants, purchases, resets or restored snapshots were applied to it. The real-backend fixture used only a unique prefixed key in `Nightfall_Verification_v1`, verified its deletion and did not change access settings.

## Remaining acceptance work

- Reopen the saved local place in Studio and verify a clean startup. Binary inspection is read-only and partial: it decodes hierarchy/names/sources/selected flags/vectors, skips other properties and does not validate all CSG content or prove an engine reopen. Format provenance: [rbx-dom's community format documentation](https://dom.rojo.space/binary.html), accessed2026-10-29.
- Final native desktop input/feedback review, especially the1.5sNremoval prompt and actual player movement/shop travel. Scripted waypoint/bat controllers do not certify human input, physics or difficulty.
- Full-frame/client/render/network stress remains outside the recorded server-controller sample. Earlier adverse p95samples19.51/36.09/191ms remain historical; one current scoped pass does not erase them.
- MaxPlayers is60. The user explicitly chose to set8later; the agent should leave this setting alone.
- Further mobile/tablet enhancement remains deferred per user. No new gameplay content, custom leaderboard or publication was introduced.

Source and result files are in the designated GDD workspace. Relevant vault instructions/indexes/overview/log and original GDD sections were read during this continuing task; original GDD/RawSources/unrelated projects were preserved. See MVP_ACCEPTANCE_AUDIT.md for requirement-by-requirement limits.

Vault files read for this follow-up: AGENTS.md, AI Instructions.md, Home.md, Master Index.md, Vault Guide.md, Knowledge Maintenance Workflow.md, recent Development Log, Nightfall Project Overview, and the expanded-cemetery session note. The reference attachment was copied unchanged to `references/cemetery-reference-2026-10-29.png`; a clean native viewport overview is `references/cemetery-checkpoint-overview.jpg`. Preview lighting/selection were restored; no place geometry or source changed during capture.


## [2026-10-29] session | Nightfall client render observations
[[01 - Game Projects/Garden Defense Nightfall/Natural survival and schema4 verification 2026-10-29]] now includes the scoped client-render follow-up.224visual models/1,648parts represented160plants/16pets/48enemies. Initial garden8mean36.2FPS remains recorded; corrected paired8/7/8views averaged60.0/59.3/60.0FPS. No established benefit from removing labels/shadows; no production code or price/stat change. Combined controller p95varied13.37/15.84/19.66ms; the last sampleNeedsProfiling, and short901x635Studio averages with Automatic quality/uncontrolled focus do not certify stable60FPS/network/long-session performance.
Camera and original local visuals restored; temporary objects removed; Studio stopped. All31production sources exactly match the validated snapshot; saved place and GDD hashes unchanged. Native checkpoint reopen, physical controls and controlled performance remain pending after desktop Esc; no desktop/browser input resumed. Capacity60is left for the user to set later. Local CLIENT_RENDER_VERIFICATION.md, current-loop/MVP/development/performance reports and disposable test/result files were updated; RawSources/unrelated projects preserved.

### Local report captured for provenance

# Client rendering verification — 2026-10-29

Target: Garden Defense: Nightfall, place138821549351596/universe10773424514. This records scoped observations; performance acceptance remains open.

The disposable Studio probes displayed production-generated visual copies of **160 plants,16 pets and48 enemies** across the eight existing gardens:224models/1,648anchored parts. Copies had no scripts, interaction prompts, collision or queries. Enemy copies were positioned inside garden combat areas;64pet/enemy rigs received synthetic rigid movement at10Hz. This exercises rendering, not client combat or eight connected players. A separate production-controller fixture ran eight translated gardens for12seconds while the loaded view began.

The viewport was901×635,FOV70,streaming enabled and saved graphics quality Automatic. Window focus, automatic quality changes, hardware load and thermal state were not controlled. Baselines already held the replicated/staged templates outside Workspace. Existing planted models were additionally hidden locally during the isolation/paired probes to avoid overlapping the test copies, then restored. The actual character and permanent progress were not manipulated.

## Recorded results

| Probe/view | Mean frame interval | Approx. mean FPS | Frame interval p95 | Important limitation |
| --- | ---: | ---: | ---: | --- |
| Initial wide, loaded |17.07ms |58.6 |23.00ms | Original planted models remained visible |
| Initial garden8, loaded |27.61ms |36.2 |48.21ms | Slow sample retained; not a pass |
| Isolation garden7, dynamic |16.66ms |60.0 |20.78ms | Original9plant models hidden; viewport differs from initial garden8 |
| Isolation garden7, static |16.85ms |59.3 |19.28ms | One93.37ms frame; server fixture ended during this phase |
| Isolation without labels |16.66ms |60.0 |18.99ms | Disabling224billboards did not establish an improvement |
| Isolation without labels/unit shadows |16.90ms |59.2 |18.97ms | Disabling1,648unit shadows did not establish an improvement |
| Paired garden8, first |16.66ms |60.0 |22.21ms |481frames, all overlapping the eight-garden controller load |
| Paired garden7 |16.86ms |59.3 |22.05ms | One99.25ms frame;60frames overlapped controller load |
| Paired garden8, repeat |16.66ms |60.0 |22.04ms |481frames after controller fixture ended |

The paired garden8 baseline was16.67ms mean/19.90ms p95. Both paired garden8 loaded samples used camera(128,22,85); garden7 used(58,22,85), with the same scene and motion. The paired JSON's inherited `metadata.nearCamera` describes the assigned garden6 camera before overriding it; `pairedCameras` and the probe's `viewFor` define the actual8/7/8measurement sequence.

The original36FPS case did not reproduce in the paired comparison. Overlap, assignment, quality/focus and host conditions changed between sessions, so **no single cause is established**. These results do not justify disabling production labels or shadows. No production source or balance setting was changed.

Concurrent server-controller p95was13.37ms in the initial probe,15.84ms in isolation and**19.66ms in the paired probe**. The last sample exceeded the provisional16.67ms budget and is explicitly `NeedsProfiling`. All three kept48enemy/2path-job caps, and all eight gardens moved naturally. The earlier standalone9.87ms pass and previous adverse results remain evidence with their original scopes; they do not cancel these later variations.

Synthetic client motion itself averaged4.86/2.85/4.35ms per10Hzupdate across the three probes. This is extra fixture work, not a measurement of the production client's native replication cost. DataReceiveKbps read0 in Studio and does not certify network performance.

## Evidence and cleanup

- `tests/client-render-load.server.luau`: private controller setup and visual payload; fake owners, no profile backend.
- `tests/client-render-probe.client.luau`, `client-render-isolation.client.luau`, `client-render-paired.client.luau`: temporary camera, frame sampling, visual-only motion and restoration.
- `tests/client-render-initial-results.json`, `client-render-isolation-results.json`, `client-render-paired-results.json`: raw frame/CPU/GPU/memory observations and server samples. CPU/GPU engine values are retained raw; FPS above uses measured frame intervals.
- `tests/client-render-probe-diagnostic.json`: first QA attempt incorrectly assumed GardenCore existed in navigation metadata. It failed before taking the camera; the old false restoration flag was bookkeeping, not a camera change. The probe was fixed to use the streamed physical core. This was a QA error, not a production startup error.
- `tests/client-render-final-cleanup.json`: Studio stopped in Edit; no temporary objects;8plots/11,779anchored map parts/3Workspace children; clock14.5; paid upgrades retained; capacity60left for the user. All31production sources exactly match the validated snapshot. The paired server result's empty `ActualPlayerFence` diagnostic queried a nonexistent subfolder and must not be interpreted as missing fences.

Camera restoration succeeded in all three completed probes. Original GDD and saved checkpoint hashes are unchanged. No Windows/browser controls, publishing, API/security changes, normal-profile grants, purchases or resets were used. Ordinary Play still loads/saves legitimate player data through the existing game.

API references checked2026-10-29: [RunService.PreRender](https://create.roblox.com/docs/reference/engine/classes/RunService#PreRender), [Stats.FrameTime and render metrics](https://create.roblox.com/docs/reference/engine/classes/Stats), and [BillboardGui caching](https://create.roblox.com/docs/reference/engine/classes/BillboardGui). FrameTime and PreRender intervals are documented in seconds; GPU/CPU raw fields are preserved separately.

## Remaining acceptance

Repeat performance observations under a controlled native desktop view/resolution and investigate the remaining controller/frame-time variability. These short Studio samples do not certify long sessions, eight network clients, all hardware or stable60FPS. The saved place still needs an actual engine reopen and final native movement/shop/N-hold feedback review. Desktop controls remain off after the user's Esc; server size and further mobile/tablet enhancement remain deferred to the user. Full MVP acceptance is not claimed.

Vault files consulted in this follow-up: AGENTS.md, AI Instructions.md, Home.md, Master Index.md, Vault Guide.md, Knowledge Maintenance Workflow.md, recent Development Log, Nightfall Project Overview and the existing natural-survival verification note. The original GDD and reference remain authoritative and unchanged. Updates belong in the existing Nightfall verification note and current indexes/log; no duplicate GDD or new content was added.



## [2026-10-29] session | Nightfall engine input, feedback and existing-place save workflow
[[01 - Game Projects/Garden Defense Nightfall/Natural survival and schema4 verification 2026-10-29]] records newer evidence that supersedes earlier pending-reopen/native-hold statements. The original expanded-map checkpoint was opened in the engine:8plots/11,779anchored map parts/720ground/31matching sources. Disposable memory-only Studio engine input walked garden→seed shop→garden, purchased one seed100→80coins/3→4seeds, rejected night planting, planted/grew a defense, retained it on0.5sNand removed on1.7sNwithout refund. A second mature50HPplant moved free; carrot growth/harvest100→120coins and a repeatedEhold gave no duplicate payout. These are automated engine input/physics observations, not universal human balance. Native caseXPwas0; prior nonzeroXP/backend tests retain their separate scope.

Production changes were limited to NightfallServer catching DataStore handle-creation failure and clearly rejecting unavailable joins, plus HUDShared placing the wide-desktop wallet clear of the built-in Tab list. Actual local-file failure/published-placeReadybranches and232presentation checks passed. The acceptance server/memory backend/long QA deadline were removed; normal profile grants/resets/test purchases were not performed. No new gameplay content, custom leaderboard, mobile enhancement or publication.

Three additional private8garden timing profiles p959.80/12.70/13.38ms localized native batch movement cost; distributed elapsed outliers and previous19.66ms combined miss remain. Read-only SceneAnalysisService snapshot:63,318triangles/53drawcalls in one streamed default garden view; client/server VM1,599,993/663,183bytes;13/1unparented objects mostly core controls/expected handles. No scene changes justified; single snapshots do not certify long-session accumulation, full-map stress or stable60FPS.

**Accepted workflow correction:** the user requires the existing Roblox Studio place138821549351596as the main copy. Do not create more local place files or add more local reopen gates unless asked. A653,854-byte local artifact was created before this correction; preserve it without making additional copies. SavePlaceAsyncwas rejected from Edit mode; no runtime-server save/API/security setting change was attempted. Ctrl+Swas dispatched to the existing place, but cloud completion was not independently confirmed before physicalEsc stopped desktop control. Do not claim a confirmed cloud save or resume desktop input without fresh user direction. Server size60remains for the user to set later.

Local evidence: CURRENT_LOOP_VERIFICATION.md, MVP_ACCEPTANCE_AUDIT.md, DEVELOPMENT_STATUS.md, PERFORMANCE_STATUS.md, CONTROLLER_PROFILE_VERIFICATION.md, tests/native-desktop-results.json, tests/scene-analysis-results.json and controller profile results. Agent-owned scene test ended inEdit with no fixtures, main server enabled,8plots/11,779anchored parts/clock14.5. The user then changed modes during a read-only comparison; comparison aborted with no new parity claim or input to stop their session. RawSources/original GDD/unrelated projects preserved. Next work: confirm existing-place save through the user/authorized Studio control, then controlled performance and human balance/readability checks. Full MVP remains open.
