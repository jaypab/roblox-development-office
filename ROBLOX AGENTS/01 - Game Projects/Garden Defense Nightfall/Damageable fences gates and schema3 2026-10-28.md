---
type: feature
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, structures, persistence]
---
# Damageable fences gates and schema3

Implemented and verified with the scoped evidence below. Full MVP/release acceptance remains incomplete.

Each owned garden now has six100HP fences and one120HP outer gate. Native E/ButtonA operates the healthy gate; R/ButtonX repairs25HP for10coins between nights. Server checks ownership, living character, proximity, funds, phase and profile availability. Gates open/break without directly breaching the garden; only the core/timeout governs breach. Damage persists across breach/rejoin; repair works from zero. New structures start full on valid schema1/2 migration. These are configurable prototype values, not final balance decisions.

Enemy routing approaches the closed owned gate, attacks with readable windup, then switches to the core after opening/destruction. A fence is targeted only when it actually obstructed movement. Goal versions discard obsolete asynchronous paths. Opening during windup cancels the hit and indicator. The final approach tolerance preserves the larger Brute's navigation clearance while reaching attack range. Individual/neighbor state and caps remain isolated.

Schema3 adds a strict seven-entry structure health map. Migration preserves coins, all five seed inventories, Pea/role XP, pets/equipped identities, placements, Highest Day and reserved collections. Atomic lease/old-writer protections remain. Structure snapshots are taken before scene release; gate open state and waves stay temporary. Store names remain Nightfall_StudioProfiles_v1 and Nightfall_Profiles_v1.

537 installed assertions passed:45store,44progress,48farm,66pets,55survival,70combat,10races,20motion,60roles,54structures,29schema2 migration,36schema1 migration.22 actual-backend checks passed on two collision-checked uniquely prefixed Nightfall_Verification_v1 keys; uncached readback, lease release and own-key removal/absence verified. Normal accounts were not fixture data.

Natural installed Walkers passed44.52s/gate120->0/core100->90/path peak2; lone Day7 Brute passed54.62s/core85.6/path peak1. Plant-role growth/slow/damage/heal regression passed32.65s total/18.47s wave/Day5->6/1020coins/core100. Separate obstacle detour passed20.03s/max lateral20.84/core90. No injected natural-test damage; fixtures were translated away from real gardens.

Updated eight-garden load includes56structures,160plants,16equipped pets and48initial enemies on separate navigation floors. Installed mixed/dense p95 12.25/14.57ms, mean6.18/8.12ms; all8gardens moved, bounds and48enemy/2path caps held. Retain earlier staged36.09ms miss and instrumented14.84ms repeat. Timings include controller/invariant work, not whole-frame FPS, full50-pet inventories, physical devices or eight connected clients. Variability remains unresolved.

Actual schema2->3 Studio migration preserved2335coins/Highest19/PeaXP900/fourplacements/collections, new structures full. Final uncached schema3 snapshot2380coins/Highest19/PeaXP900/fourplacements; normal gameplay earned the difference. No grants, account reset or test purchases. Native E opened then closed actual owner's gate; collision false then true/120HP, temporary character position restored. Screenshot showed OPEN/numeric health. Fresh client confirmed native PlayerList enabled, Coins/Highest Day columns and zero custom boards.

Final23-source exact parity;508baked world descendants/56structures/8gates; no temporary fixtures/helpers/evidence in Edit. Final console only plugin-loading messages. No publishing or saved-rbxl/cloud-revision certification. Intermediate old-builder require cache installation failure was corrected with a fresh temporary module and clean Play; initial80s approach failures were corrected rather than counted as passes.

Evidence: C:/roblox stuff/game/GARDEN DEFENSE night fall/STRUCTURE_STATUS.md and tests/structure-results.json. New StructureConfig/StructureService; changed WorldBuilder, ProfileSchema, ProgressService, FarmService, CombatService, NightfallServer, FarmHUD. New structure/migration/backend/natural tests and pinned schema2 helpers; expanded progress/load/migration/obstacle/plant fixture instructions. Local development/combat/persistence/performance statuses updated.

Read pasted workflow, relevant original DOCX passages and affected code/tests/statuses; vault AGENTS, AI Instructions, Home, Master Index, Vault Guide, Knowledge Maintenance Workflow, recent Development Log and this project's Overview. Original GDD SHA256099AF8DB01C0E38F81785CCE57AAC60FF5949BB04FE92301F39FF6D52BEDB6C0 unchanged; Raw Sources/unrelated projects preserved. Official clearance context: https://create.roblox.com/docs/reference/engine/classes/PathfindingService.md accessed2026-10-28.

Remaining: plant rearrangement; full HUD/minimap/navigation and reference-quality art; capacity8 (actual60); full50-pet/whole-frame/real-client/device profiling; mobile/controller gate input and published persistence/release QA. Next increment should close an outstanding GDD requirement while retaining these tested invariants.

Related: [[01 - Game Projects/Garden Defense Nightfall/Project Overview]] · [[01 - Game Projects/Garden Defense Nightfall/Defensive plant roles and schema2 2026-10-28]] · [[01 - Game Projects/Garden Defense Nightfall/Personal timed survival and repairs 2026-10-28]].
