---
type: feature
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, plants, persistence]
---
# Defensive plant roles and schema2

Implementation status: verified with scoped limits. Installed Thornbush close damage, Frost Bloom movement slowing and user-approved healing Sunflower alongside Peashooter. Each defensive type has independent permanent type XP/levels, capped10/900XP; original Peashooter scalar XP retained. New role seeds/XP start0, purchased from existing hub. Carrots remain income crops. Server checks ownership, live wave/targets, geometry, cooldowns/profile availability and useful XP.

Prototype tuning: Thorn30coins/12s/90HP/range7/8damage each1s(+1.5/level). Frost40/14s/45HP/range23/2s slow every2.5s, movement multiplier.65->.47(level1->10); strongest active effect only, expiry/pause covered. Sunflower35/12s/55HP/range15/heal4->7 per2s after3s quiet; no self/core/foreign/healthy/wall targets, shared target cooldown prevents stacking. Numeric values provisional, not user-approved final balance.

Schema2 adds expanded Seeds and PlantRoleXP plus all planted kinds. Atomic lease acquisition strictly migrates valid schema1, retains old currency/seeds/XP/pets/plants/record/collections, rejects corrupt/future input and blocks old writers after upgrade. Store names retain_v1 suffix; record schema is separate. Actual Studio uncached migration retained1730coins/Highest19/PeashooterXP900/fourplacements; new-role fields0. No actual-account grants/resets/new-role test purchases. No publish/live-store experiment.

450installed assertions passed:45store/40progress/48farm/66pets/55survival/70combat/10races/20motion/60roles/36migration. Additional12isolated actual-backend migration checks passed in Nightfall_Verification_v1; uniquely prefixed key removed and absence verified. Testing-only original schema1 sources under tests/baseline-v1 are not production modules.

Final natural translated-plot fixture:14.1s real growth then Day5(2Walker/1Runner), cleared toDay6 in19.19wave seconds/33.31total;1020coins expected1020,Pea50/Thorn35/Frost25/Sun5XP,core100. Actual slow/damage/heal observed; no injected wave damage or timer fast-forward.

Final8simulated-garden/160unit/16pet/48enemy load: mixed4-of-each-role layout p95 15.95ms/mean9.40ms/max19.35; dense16Pea layout p95 15.99/mean8.11/max21.18. Both provisional16.67ms p95 passes; all8moved,enemy/path caps48/2held. Earlier adverse samples retained; not whole-frame FPS/8actualclients/full50pet-inventory acceptance.

New seed menu supports all5types, levels/counts/prices and scrolling. Desktop/iPhone17Prolandscape+portrait/GalaxyA16landscape screenshots inspected; native scroll/select/close passed without spending normal currency. Fixed13px phone overflow using usable GUI size;44px close/toggle,48px rows. Sensor orientation/CoreUISafeInsets/ClipToDeviceSafeArea retained. Simulator default viewport restored. Mouse-driven simulations do not certify physical touch/controller gameplay. Built-in Tab only remains.

Final21-source parity,500baked-world descendants,no temporary objects, StudioEdit/default viewport. A HUD-only newline mismatch aligned locally; no user script edit overwritten. Optional later visual-preview command did not execute after Play stopped. Final console had two12360559content warnings; public lookup saysPlace(type9), no saved reference found, source unresolved. No Lua gameplay exception shown. No savedrbxl/cloudrevision certification.

Changed FarmConfig/FarmService/CombatService/ProfileSchema/ProfileStore/FarmHUD; updated2fixtures; added role/migration/backend/natural/load tests, pinned legacy baselines and results. Full report C:/roblox stuff/game/GARDEN DEFENSE night fall/PLANT_ROLES_STATUS.md and tests/plant-role-results.json.

Read current code/tests, relevant AGENTS/AIInstructions/Home/MasterIndex/VaultGuide/KnowledgeMaintenanceWorkflow/recentDevelopmentLog/ProjectOverview and Sunflower decision. Current GDD plant section re-read from originalDOCX; complete text/images read earlier. SHA256099AF8DB01C0E38F81785CCE57AAC60FF5949BB04FE92301F39FF6D52BEDB6C0. OriginalGDD/immutableRawSources/unrelated games preserved.

Next: structure durability/rearrangement, full HUD/navigation/controls, capacity8(actual60), final art, real multiplayer/full-inventory profiling, saved-place/published persistence QA. FullMVP remains incomplete.

[[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Sunflower heals nearby plants]] · [[01 - Game Projects/Garden Defense Nightfall/Batched movement performance candidate 2026-10-28]].