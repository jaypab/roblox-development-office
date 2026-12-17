---
type: feature
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, farming, verification]
---
# Defensive plant rearrangement and local checkpoint

Implemented with scoped verification; full MVP/release remains incomplete. See C:/roblox stuff/game/GARDEN DEFENSE night fall/REARRANGEMENT_STATUS.md and tests/rearrangement-results.json.

Owners can move living defensive plants between nights with native M/ButtonX Move plant then Place selected plant, or select a destination with Seed Pouch. Native touch prompts share server validation. Seed menu has48px Cancel plant move. Income crops stay fixed. Prototype move cost0, selection lifetime30s; these are implementation tuning, not an accepted final economy decision.

Atomic move preserves item/model, health, stage/age, shot/damage/heal clocks and XP; updates both indexes, markers, model parent/position and target cache. Ownership/phase/profile/living character/range/zone/source/occupancy checks and existing throttle apply. Wave generation, expiry, death/character change, paused profile, removed source and release invalidate selection. One checkpoint uses unchanged schema3 placements; different-garden rejoin retains moved tile/health/age without selection.

446installed assertions:49move/48farm/66pets/60roles/44progress/54structures/55survival/70combat. Native M moved owned Pea Tile_1_1->Tile_2_1; immediate uncached profile2410coins/Highest19/PeaXP900/fourplacements/50HP retained. Range/setup failure occurred during return; validated action restored original plant location/health and temporary character/anchor/camera. First menu cancel referenced a now-empty tile, not a pass. Retried current live Frost source: selected/enabled Cancel/native mouse click/Move canceled/server clear proved; setup restored. No test grants/purchases/account reset. NativeTab enabled, zero custom boards.

Staged natural passed27.96s. Installed unguided cleared Day5/1020coins/slow/damage/heal but missed Thorn participation(XP0); failure retained. Added fixture-only solid route guide, kept every original role criterion: controlled natural28.36s total/14.17s wave, Day5->6, core100, Pea40/Thorn25/Frost15/Sun5XP. This validates controlled layout, not universal participation.

Staged load p9519.51ms missed16.67ms. Installed repeat14.27ms/mean7.00/max19.07,107samples/12.11s passed8natural garden movement,160plants/16pets/48enemy/2path caps/bounds. Retain both, whole-frame/full50inventory/real-client/physical-device performance unverified.

Live garden changed during checks; last observed Ready/schema3/2160coins/Highest19/PeaXP900/nine healthy plants(four Pea/five Frost)/no pets retained. Never reset current progress to earlier baseline.

Studio console PublishService AssetUpload HTTP500 is a place-save/upload failure; profile readbackReady separately. No cloud-save/publishing success claimed. User authorized finishing local save when idle. Computer-use local File->Download a Copy created GardenDefense-Nightfall-2026-10-28-rearrangement.rbxl,131498bytes, binary header, SHA25633CA942211FF41584BBDB9CA65F66D8C14BFE92698E612838BCB64E8E9832F3D,2026-10-28T22:12:44+08:00. File exists in designated project folder; reopening not yet certified and it does not back up DataStore profiles. Explicit input collisions were reobserved, no authentication/security actions. Automatic review timeout early batch recovered through one allowed retry after readback; not an unsafe-action finding.

Post-save23-source exact parity/508baked descendants/zero fixtures/helpers/evidence/finalEdit; capacity still60. Console included agent setup assertion traces, injected outage and built-in camera reset; no independent gameplay Lua exception identified.

Changed FarmService/FarmHUD/SeedClient; new49-check and controlled-natural fixtures/results/report/rbxl; test instructions and development/farming status updated. Read pasted rules, affected code/tests/statuses, actualDOCX arrange/grid/ownership/layout passages, vault instructions/indexes/maintenance/recent log/Overview/latest structure note and computer-use skill/guidance/confirmations/API. OriginalGDD hash099AF8DB01C0E38F81785CCE57AAC60FF5949BB04FE92301F39FF6D52BEDB6C0 unchanged; Raw Sources/unrelated projects preserved.

Official prompt docs2026-10-28: https://create.roblox.com/docs/ui/proximity-prompts.md and https://create.roblox.com/docs/reference/engine/classes/ProximityPrompt.md.

Next: fullHUD/minimap/navigation, final art, capacity8(actual60), full50inventory/whole-frame/real-client/device acceptance, deliberate plant-removal policy and published persistence/outage/release QA; cloud upload failure and checkpoint reload verification remain open. Related: [[01 - Game Projects/Garden Defense Nightfall/Project Overview]] · [[01 - Game Projects/Garden Defense Nightfall/Damageable fences gates and schema3 2026-10-28]].
