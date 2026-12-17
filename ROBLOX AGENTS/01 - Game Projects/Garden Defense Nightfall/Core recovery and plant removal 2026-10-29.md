---
type: session
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-29
updated: 2026-10-29
tags: [roblox, project/nightfall]
---
# Core recovery and plant removal

User prioritized core gameplay/survival balance and accepted [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-29 - No refund for deliberate plant removal|no-refund deliberate plant removal]]. Continued while user edits the map, leaving Play stopped and original map/profile objects untouched.

## Installed changes and evidence

CombatService wraps construction/computation/result reads in one protected path request and always releases the shared slot/pending flag; disposes constructed Path objects. Existing two-job cap, four-second retry, bounds and generation/goal validation retained. Before fix, injected constructor failures left jobs=2/pendingA=true/pendingB=true, permanently consuming the shared budget. This is reproduced fault behavior, not evidence of a natural published occurrence.

FarmService adds native N/gamepadB hold1.5s removal of owned living defensive plants between nights/recovery. Prompt states no refund. Server validates ownership/profile/living/range/phase; crops/foreign/empty/duplicate requests rejected. No coins/seeds returned, typeXP retained, tile freed, selected move canceled, one save requested. Existing schema and free moves retained. Suspected growth-control bug was tested and not reproduced; existing layout-version refresh already handles visual replacements, so no correction was made for that suspicion.

Fresh clones of installed CombatService/FarmService passed423 detached Edit assertions:19path-failure +71removal +333economy. No actual player/profile/live plot changes. Removal snapshot retains XP and surviving crop, excludes removed defenses. Separate read-only actual engine query succeeded/seven waypoints, still readable after Path.Destroy. Changed source parity verified;25 production sources/no named test fixtures. Native hold input, actual backend rejoin and natural balance remain untested in this increment.

## Files, references and limits

C:/roblox stuff/game/GARDEN DEFENSE night fall/src/CombatService.luau and src/FarmService.luau changed. Added tests/path-failure.luau, tests/plant-removal.luau, tests/core-recovery-results.json, CORE_RECOVERY_STATUS.md; updated DEVELOPMENT_STATUS.md/testsREADME. Original GDD SHA256 rechecked with read-sharing:099AF8DB01C0E38F81785CCE57AAC60FF5949BB04FE92301F39FF6D52BEDB6C0, unchanged. Actual GDD combat/plant/recovery/MVP passages read this increment.

Official primary references consulted2026-10-29: https://create.roblox.com/docs/reference/engine/classes/PathfindingService and https://create.roblox.com/docs/reference/engine/classes/Path. Fault protection validated by injected runtime evidence; docs do not prove error frequency. Baseline injected errors intentionally leave console traces.

Read vault AGENTS/AIInstructions/Home/MasterIndex/VaultGuide/recentDevelopmentLog/ProjectOverview/maintenanceworkflow plus relevant current sources/tests/GDD. Raw Sources/unrelated projects preserved. No publication/new rbxl, schema change or balance price/stat changes. User map currently ungrouped, so live startup awaits map-ready grouping; do not regroup/rebuild during editing. FullMVP remains incomplete. Next native remove/save-rejoin and natural wave/repair/recovery metrics when user finishes map; broader8-client/whole-frame/release QA pending.

## [2026-10-29] Follow-up removal persistence
37additional detached checks passed through the real profile pipeline with a gated in-memory backend: queued old autosave vs four removals, close/scene release, outage replay, lost response and different-garden reload.321coins/Highest31/all typeXP/50pets/twoequipped/crop age/damaged structures retained. No production source change or actual backend call. Native input/backend rejoin remain pending. [[01 - Game Projects/Garden Defense Nightfall/MVP acceptance audit 2026-10-29]] maps remaining acceptance work; current GDD16 allows8players or representative load.25-source parity/no named fixtures/Edit verified; originalGDD hash unchanged.
