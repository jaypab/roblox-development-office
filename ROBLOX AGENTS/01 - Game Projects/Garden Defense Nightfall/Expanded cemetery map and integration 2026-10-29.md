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
  - world/cemetery
---

# Cemetery map expansion — 2026-10-29

The user prioritized expanding the zombie-spawn cemetery to match the supplied overhead reference, reusing loose models, clearing the middle, and organizing Explorer. This supersedes the previous instruction to leave the map alone while editing. Eight existing gardens were retained.

## Installed in the identified Studio place

Place 138821549351596 / universe 10773424514, Garden Defense: Nightfall. Current Studio MCP instance `f3b950e9-790b-4d0f-b09e-ac6596598104`.

- Ground expanded from 400 × 400 to 720 × 720 studs.
- Four cemetery districts contain 240 varied graves and eight supplied chapel/crypt models, one per garden approach. Supplied Tombstone Kit, Tomb, Tomb Stone, batch headstones, nature, benches, campfire and shop assets were reused.
- Circular stone promenade, plaza spokes, eight garden connections, cardinal roads, square perimeter paths, stone boundary gates, red lanterns and 184 forest trees were baked in Edit. Cemetery assets were anchored and aged visually; grave/forest decoration does not block combat routes.
- ZombieSpawn markers moved from Z ±186 to ±232; approach lanes extended to 80 studs. Garden/core/grid positions remain unchanged. Technical spawn labels and red plates are hidden; crypts have physical numbered inscriptions.
- Workspace now contains Terrain, Camera and NightfallWorld. World groups include Plots, Paths, Cemetery, Forest, Lighting, Decorations, Boundary and GardenBoards. Required direct Ground/Hub/shop markers remain compatible with gameplay.
- 135 loose staging assets were removed from Workspace into categorized `ServerStorage.NightfallDesignAssets` archives. Originals and previous world paths/trees remain recoverable; they were not irreversibly discarded.
- Authoring module: `src/CemeteryExpansion.luau`, installed in `ServerStorage.NightfallAuthoring.CemeteryExpansion`. This is a one-time Edit authoring tool, not a join-time map generator. `ServerStorage.NightfallExpansionState` stores original garden geometry and phase Complete.

## Integration changes

`GardenBoardService` locates boards under NightfallWorld, retaining root compatibility. `NavigationHUD` reads baked `ReplicatedStorage.NightfallMapLayout` geometry so distant streamed-out plots no longer prevent directions. `NightfallServer` mirrors public plot ownership into that metadata; live navigation beacons attach only to present Workspace targets. CombatHUD retries own-garden binding when streaming changes it. FenceUpgradeHUD labels the newer whole-garden fence tiers correctly.

The actual current user scripts were first exported to `checkpoints/finished-map-2026-10-29/source-snapshot.json` and local src synchronized. This preserves the newer schema4, ten fence tiers, FenceAppearance and GardenBoard implementation; the old 25-source baseline was not installed over them. User approved paid fence upgrades; StructureConfig.FreeUpgrades is false. No other survival difficulty or price tuning is claimed at this stage.

## Evidence and limits

- All eight expanded spawn-to-outer-gate routes returned PathfindingStatus.Success with Brute dimensions (radius 2.025, height 6.75, no jumping), 19 waypoints each.
- All eight hub-to-player-entry routes returned Success with radius 1.5, height 5, no jumping; 27–45 waypoints. These are engine path queries, not natural AI movement or human traversal.
- 256 saved garden anchors (excluding intentionally changed spawn/lane parts) retained positions, sizes and facing; zero unexpected changes.
- NavigationHUD, GardenBoardService and NightfallServer syntax compiled through disposable function wrappers. This does not prove live client/server behavior.
- Final Edit inspection: 8 plots, 4 districts, 240 graves, 8 crypts, 11,779 anchored BaseParts, zero BaseScripts in Workspace, 8 metadata plots. Daytime overhead and crypt detail captures were visually inspected.
- Native local Save was interrupted by physical Esc. No new `.rbxl` checkpoint or reopen certification exists. Source snapshots are not place backups. Desktop automation remains stopped until resumed by the user.
- Current-scene natural wave balance, live streaming/HUD checks, representative simultaneous-garden performance and server capacity 8 remain pending. MaxPlayers is still 60. Full MVP is not accepted; nothing was published.

Reference provenance: user-supplied `codex-clipboard-eb8a955d-7ffa-4777-aebb-63d26f1c3bd7.png`, inspected separately from the original GDD's embedded reference images. Original GDD and unrelated project notes/assets remain authoritative and preserved.

Next: measure Days 1–7 and milestone waves on the expanded approaches, then economy/recovery and complete-loop/save/load checks. Save and reopen a local checkpoint when desktop input is explicitly resumed and Studio is idle.


## [2026-10-29] session | Nightfall natural survival, schema4 and saved copy
[[01 - Game Projects/Garden Defense Nightfall/Natural survival and schema4 verification 2026-10-29]] supersedes earlier pending natural tests/save uncertainty. Current eight-garden cemetery remains intact. StarterDays1–7/14passed; starter31breached; retained seven-wave sequence140rewards/90repairs/150endingcoins/410XP/core100. Integrated natural Day19breach23.90s,30.11sprotection and zero-resource bat/shop/plant/move/remove/crop recovery passed in182.61s; Day31/12other waves unchanged atomically and continued. Current closed-fence common Puppy/Rabbit clearedDay1in53.08s/core95/bothXP. Progressed3level10plants/paid tier3fence clearedDay31in27.02s/core100; pets0XP in that case retained as evidence.42isolated actual-backend checks/own-key cleanup and37current-schema gated races passed; normal profile keys untouched by fixtures. Representative8gardens/160plants/16pets/48enemies p959.87ms,allgardensmoving/pathcap2; not whole-frame/eightclient certification.
Found newly saved GardenDefense-Nightfall.rbxl651679bytes/SHA2567DCEDEEC0FF0B468AE484DF73FFA690F3D505D760BBB4EC281875B3116C9AF4A. Read-only partial binary inspection found correct map,31exactlive/local/saved sources and no temporary objects; this corrects the previous unsaved report. Engine reopen remains unverified. PhysicalEsc stopped desktop automation; user will set server size later(MaxPlayers60). No arbitrary stat/price changes, new content, custom leaderboard or publishing. OriginalGDD hash unchanged099AF8DB01C0E38F81785CCE57AAC60FF5949BB04FE92301F39FF6D52BEDB6C0; RawSources/unrelated content preserved. Local report/audit/results/source snapshot updated; native final controls/render/client/reopen gaps remain.
