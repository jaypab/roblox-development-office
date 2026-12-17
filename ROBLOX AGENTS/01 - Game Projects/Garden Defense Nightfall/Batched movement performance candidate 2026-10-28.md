---
type: session
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, performance]
---
# Batched movement performance candidate

Current implementation status: installed in Edit and verified in freshPlay after approval access recovered.21-source parity;299targeted assertions and natural mixed-wave/isolated-obstacle tests passed. Final load p95 17.09ms misses provisional16.67ms: performance stillNeedsProfiling. See latest session below. TargetPlaceId138821549351596, Studio24709978-6e03-4cbe-b18a-2fa23ce19aad.

## Earlier candidate and review interruption
The following paragraphs record the earlier state and remain historical evidence:

Local RigidMotion/CombatService/FarmService/PetService candidate batches anchored rig movement, caches plant/pet lookups and combines plant XP display updates. Server damage/rewards/ownership remain authoritative. The final spatial revision refreshes geometry and target caches per tick. Never install the three changed services without the new RigidMotion module.

Earlier candidate passed20rigid/70combat/48farm/66pet/53survival checks; XP coalescing passed40progress checks. Natural mixedDay7 wave passed17.70s/145coins/105plantXP/50PuppyXP/70RabbitXP/100integrity. Final spatial revision passed updated55survival checks (two added cache-refresh checks), but complete final regressions/deployment remain pending.

Load evidence is mixed: after coalescing p95 15.26ms then16.50ms passed provisional16.67ms; contemporaneous production baseline16.68ms. Final spatial-cache run FAILED:7/8gardens moved,39samples/12.48s,mean49.23ms,p95 191.00ms,max451.25ms; enemy/path caps48/2 held. MCP response failure occurred around that run; cause unresolved. Do not discard the failure or claim performance fixed/eight-client acceptance.

Next fresh Studio request was not executed: automatic approval review hit account usage limit, explicitly a review failure rather than unsafe-action determination. No bypass attempted. Final cleanup/install/tests blocked. Terminal EightGardenTest/evidence, PerformanceCandidate and diagnostic _CombatProfile/_FarmProfile may remain in runtime; world fixture was absent on last successful inspection. Installed production Edit remains preceding survival implementation. No publish or actual-profile resets/grants.

Resume by re-inspecting terminal evidence/current state, cleaning runtime diagnostics, verifying candidate load/obstacle/regressions and then installing/restarting/parity checking. FullMVP remains incomplete.

Evidence/localfiles: C:/roblox stuff/game/GARDEN DEFENSE night fall/PERFORMANCE_STATUS.md; tests/performance-results.json; src/RigidMotion.luau and changed services; tests/rigid-motion.luau and survival-integration.luau.

Read vault AGENTS/AIInstructions/Home/MasterIndex/VaultGuide/KnowledgeMaintenanceWorkflow/recentDevelopmentLog/NightfallOverview/DevelopmentSessionTemplate, current affected scripts/status/tests and relevant authoritative GDD extraction (original document/references read earlier in continuing task). Raw Sources/GDD/unrelated games preserved.

Official API sources checked2026-10-28: https://create.roblox.com/docs/reference/engine/classes/WorldRoot#BulkMoveTo and https://create.roblox.com/docs/reference/engine/classes/PVInstance#PivotTo. Movement was measured as a bottleneck before testing BulkMoveTo; helper is limited to static anchored rigs.

User accepted healing Sunflower: [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Sunflower heals nearby plants]]. Related: [[01 - Game Projects/Garden Defense Nightfall/Personal timed survival and repairs 2026-10-28]].


## [2026-10-28] session | Batched movement installed after review recovered
After the review error's suggested retry time passed, normal Studio tools worked again; StudioEdit sources matched prior production and temporary runtime objects were gone. Installed RigidMotion plus Combat/Farm/Pet changes; freshPlay21-source parity and299assertions passed(20motion/55survival/70combat/48farm/66pets/40progress). Natural mixedDay7 passed18.10s,145coins/105plantXP/50PuppyXP/75RabbitXP/100core. Separate translated obstacle plot passed20.26s with detour,bounds,windup,core100->95; no actual character/profile/garden edits for this fixture.
Final load160units/16pets/48enemies,8gardens moved,caps48/2held,110samples/12.03s:mean8.91ms,p95 17.09ms,max29.59ms. Budget16.67ms still missed: NeedsProfiling, not consistent performance/eight-client acceptance. Retain earlier191ms/7garden failure; cause unresolved.
Actual Studio profile restoredHighest16/915coins; later normalplay990coins/Highest16,saveReady. No grants/reset/publish. Temp tests/evidence/fixtures removed; finalPlay.20->21sources; bakedworld500/liveplantsadddescendants. Current localreport PERFORMANCE_STATUS.md/tests/performance-results.json supersedes earlier pending-deployment status. OriginalGDD/RawSources/unrelated games preserved.
User-approved healingSunflower remains to implement with Thornbush/FrostBloom; remainingMVP/performance/capacity8/devices/published persistence stillopen.
[[01 - Game Projects/Garden Defense Nightfall/Batched movement performance candidate 2026-10-28]] · [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Sunflower heals nearby plants]].