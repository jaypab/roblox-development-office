---
type: architecture
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# Technical Architecture

## Inspection basis
Static review of all 30 src scripts and build/scripts.json, plus read-only structural decoding of [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/build/fightApet-current.rbxl|build/fightApet-current.rbxl]] and [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/references/fightApet.original.rbxl|references/fightApet.original.rbxl]]. No project tools were executed. Binary decoding covered chunks, classes, instance hierarchy, strings, booleans and script Source; it was not a full property/physics/geometry validator. Root fightApet.rbxl returned EPERM and is uninspected.

## Source-to-instance mapping
All 30 sources match the package and the generated binary after CRLF→LF normalization and trimming outer whitespace.

| Instance path | Class | Editable source |
| --- | --- | --- |
| `ReplicatedStorage.Config.StageConfig` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/StageConfig.luau\|src/StageConfig.luau]] |
| `ReplicatedStorage.Config.RarityConfig` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/RarityConfig.luau\|src/RarityConfig.luau]] |
| `ReplicatedStorage.Config.PetStatsConfig` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/PetStatsConfig.luau\|src/PetStatsConfig.luau]] |
| `ReplicatedStorage.Config.UIConfig` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/UIConfig.luau\|src/UIConfig.luau]] |
| `ReplicatedStorage.Config.PetAnimationConfig` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/PetAnimationConfig.luau\|src/PetAnimationConfig.luau]] |
| `ReplicatedStorage.Config.BiomeConfig` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/BiomeConfig.luau\|src/BiomeConfig.luau]] |
| `ReplicatedStorage.Config.EnemyMotion` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/EnemyMotion.luau\|src/EnemyMotion.luau]] |
| `ServerScriptService.CombatServer.CombatValidator` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/CombatValidator.luau\|src/CombatValidator.luau]] |
| `ServerScriptService.CombatServer.MountManager` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/MountManager.luau\|src/MountManager.luau]] |
| `ServerScriptService.CombatServer.RunSessionManager` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/RunSessionManager.luau\|src/RunSessionManager.luau]] |
| `ServerScriptService.CombatServer.DungeonEngine` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/DungeonEngine.luau\|src/DungeonEngine.luau]] |
| `ServerScriptService.CombatServer.StageGenerator` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/StageGenerator.luau\|src/StageGenerator.luau]] |
| `ServerScriptService.CombatServer.AnimalCatalog` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/AnimalCatalog.luau\|src/AnimalCatalog.luau]] |
| `ServerScriptService.CombatServer.EnemyAnimation` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/EnemyAnimation.luau\|src/EnemyAnimation.luau]] |
| `ServerScriptService.CombatServer.EnemyNavigation` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/EnemyNavigation.luau\|src/EnemyNavigation.luau]] |
| `ServerScriptService.HubServer.InventoryManager` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/InventoryManager.luau\|src/InventoryManager.luau]] |
| `ServerScriptService.HubServer.HatchService` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/HatchService.luau\|src/HatchService.luau]] |
| `ServerScriptService.HubServer.RanchManager` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/RanchManager.luau\|src/RanchManager.luau]] |
| `ServerScriptService.WorldBuilder` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/WorldBuilder.luau\|src/WorldBuilder.luau]] |
| `ServerScriptService.EnvironmentArt` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/EnvironmentArt.luau\|src/EnvironmentArt.luau]] |
| `ServerScriptService.ServerMain` | Script | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ServerMain.server.luau\|src/ServerMain.server.luau]] |
| `StarterPlayer.StarterPlayerScripts.CombatClient.DungeonHUDController` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/DungeonHUDController.luau\|src/DungeonHUDController.luau]] |
| `StarterPlayer.StarterPlayerScripts.CombatClient.PetMountClient` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/PetMountClient.luau\|src/PetMountClient.luau]] |
| `StarterPlayer.StarterPlayerScripts.CombatClient.PetAnimator` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/PetAnimator.luau\|src/PetAnimator.luau]] |
| `StarterPlayer.StarterPlayerScripts.CombatClient.RadialFXRenderer` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/RadialFXRenderer.luau\|src/RadialFXRenderer.luau]] |
| `StarterPlayer.StarterPlayerScripts.CombatClient.WorldAtmosphere` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/WorldAtmosphere.luau\|src/WorldAtmosphere.luau]] |
| `StarterPlayer.StarterPlayerScripts.CombatClient.EnemyAnimator` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/EnemyAnimator.luau\|src/EnemyAnimator.luau]] |
| `StarterPlayer.StarterPlayerScripts.HubClient.InventoryUIController` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/InventoryUIController.luau\|src/InventoryUIController.luau]] |
| `StarterPlayer.StarterPlayerScripts.HubClient.HatchingAnimations` | ModuleScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/HatchingAnimations.luau\|src/HatchingAnimations.luau]] |
| `StarterPlayer.StarterPlayerScripts.ClientMain` | LocalScript | [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ClientMain.client.luau\|src/ClientMain.client.luau]] |

## Startup and data flow
ServerMain requires configs and server modules, calls WorldBuilder.Build and Ranch.Init, connects remotes/prompts, then loads player profiles and assigns homes. Heartbeat steps mounts/dungeons, syncs snapshots every accumulated second, adds Garden Power at interval10 and saves at interval45. ClientMain initializes HUD/inventory, hatching, mount controls, ring rendering, atmosphere and enemy animation, listens to events and requests state.

Server owns profile mutations, damage, spawn selection, run state, capacity checks and mount physics (SetNetworkOwner(nil)). Client sends movement vectors and action requests; local renderers/cameras/UI express replicated state. These are observed boundaries, not a completed exploit or concurrency audit.

## Remote inventory
Generated build has **17 RemoteEvents, no decoded RemoteFunctions** under ReplicatedStorage.Remotes.

| Direction | Events |
| --- | --- |
| Client→Server | RequestExtract, CollectEgg, HatchEgg, EquipPet, MountInput, RequestState, EnterDungeon, NextStage, Dismount, SetGarden |
| Server→Client | PetDamaged, RunEnded, StateChanged, Notice, HatchResult, CombatPulse, OpenInventory |

Source implementations: [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ServerMain.server.luau|src/ServerMain.server.luau]], [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ClientMain.client.luau|src/ClientMain.client.luau]], inventory/mount client modules. Shared names do not imply every event is used by a visible UI button. Rate limits and type/proximity/ownership checks vary by handler; full adversarial coverage is pending.

## Persistence and schema
[[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/InventoryManager.luau|src/InventoryManager.luau]] (line 9, function I.New) defines Version, Shards, Power, BackpackLimit, Pets, Equipped, Eggs and Transactions; load adds a Lease. Pets use Id/Species/Rarity/Garden; eggs use Id/Stage. DataStore namespace FightAPet_Profiles_v1, per-user p_ key; no actual player records were read during this task. The code uses UpdateAsync session leases with 180-second expiry. Save refreshes/releases the lease; snapshots omit Lease/Transactions. Studio load failures fall back to session-only storage; non-Studio failures reject load.

CommitEggs locks the local profile, records a run transaction, saves, rolls back on failure, and retains a bounded transaction history of30. Autosave/leave/close paths are present. This does not prove correct failure recovery, schema migration, or a current published data format. Saved isolated DataStore evidence: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## World and assets
WorldBuilder.Version3 rebuilds older saved worlds. StageGenerator.TemplateVersion2 creates two templates, per-run previous/current/next retention, eight lanes, and Z-axis connections. The generated file still contains RanchGround/ShopGround/GardenPlot1–4-style geometry and lacks PlayerPlots/MutationStation in its saved top-level world. This agrees with a runtime-upgrade design; the generated file has not been opened/run here.

ReplicatedStorage contains the full animal pack (15,195 decoded instances,10,260 Bones,328 Animations) and nine friendly PetModels. Name filtering/tiering and animation replacement are source-visible; asset permissions and rig fidelity are not validated by name/hierarchy decoding alone.

## Build lineage and limits
[[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tools/package_sources.py|tools/package_sources.py]] maps src to build/scripts.json. [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tools/build_place.py|tools/build_place.py]] reads the root saved place, inserts missing modules/Chupacabra/full animal pack, updates script sources and writes a separate build. Those write-producing tools were read only, never run. Saved build counts of750/751/755 and20/21/25 scripts are historical, superseded by the independently decoded15,955/30 artifact. Source equality does not establish that any saved/published place was loaded successfully.

Back: [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Current Development State|Current Development State]] · [[01 - Game Projects/Fight a Pet/Asset and Model Inventory|Asset and Model Inventory]]


## [2026-10-16] session | Environment and full animal roster expansion
Current expansion architecture adds shared Config.PetDictionaryBuilder and generated PetDictionary, server HubServer.GeneratePetDictionary utility and server ExpansionArt. Rarity, hatching, mutation model resolution/base stats and enemy selection share the registry. StageGenerator v4 installs 24 MapTemplates at startup. This supersedes old two-template/nine-friendly-species architecture descriptions for current sources. No profile schema bump was needed; saved keys remain compatible.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]



## [2026-10-16] implementation | Dual leaderboards; native review pending
Added native leaderstats Coins (IntValue), Power/s (NumberValue to retain Index/boost fractions), and Stage (IntValue), initialized for each player and refreshed from authoritative profile/effective Garden rate during state sync (at most one-second baseline delay). Schema v8 adds HighestStage, default 0, sanitized finite nonnegative integer. Actual DungeonEngine.Clear calls RunSessionManager.RecordClear; lower or stale-session clears cannot decrease/inflate the record. Highest means highest cleared room; merely entering a room does not award it. Existing pets/currencies/rebirths and saved podium IDs are preserved.

GlobalHighestStage is an OrderedDataStore. Run-end callbacks submit best stage on extraction/death/disconnect, with join/backfill, leave and shutdown safeguards. Session-only/invalid user scores are excluded. Pending maxima coalesce; UpdateAsync only increases the backend value, writes are at least 15 seconds apart per user, failures retain pending entries with capped backoff, and current OrderedRead/Write/List budgets gate calls. One GetSortedAsync(false,100,1) page is fetched on startup and every 60 seconds. Failed reads retain prior rows/avatars and show delayed status. Name/headshot lookups use four workers and a cache. Top-three avatar loads use CreateHumanoidModelFromUserIdAsync (current successor of the deprecated method in the spec), root anchoring and replicated R6/R15 heroic shoulder poses. Changed/missing winners destroy old models; tokens reject stale asynchronous loads.

LeaderboardBoard creates an idempotent temple board/terrace in the safezone at x88/z94 with an interactive SurfaceGui scrolling list, FredokaOne and thick UIStroke, rank/headshot/name/stage, refresh status, and three labeled blocks: first center-high, second viewer-left-mid, third viewer-right-low. The dungeon gate and eight gardens are preserved.

Verified: tests/leaderboard-server-results.json 43 controlled checks (stats, migration, actual clear/end hooks, coalescing/monotonic writes/cooldown/budget/outage/retry/minute scheduling, 100 rendered rows and rank100); leaderboard-native-results.json 13 actual backend/avatar checks using the exact GlobalHighestStage store with unique scope Verify_audit (actual scope is recorded in JSON), three seeded users Roblox/builderman/Shedletsky, sorted fetch, monotonic independent writer, three real avatars, real name/headshot APIs, old-avatar destruction, and two real fetches a minute apart. Isolated keys were removed. leaderboard-profile-results.json 8 actual isolated profile load/save/uncached read/release/reload checks, with key removed. No test scores were written to the live/default ordered scope and normal player profiles were session-only.

Build verifier passed: 67 source scripts, 16,016 instances; 70 final Studio source/cleanup checks match current files/build. Normal startup restored, test modules/scripts removed, Studio Edit. Native Studio screenshot inspection showed Coins, Power/s, Stage and their live values in the native player list. Physical layout was inspected via MCP screenshot, which omits SurfaceGui overlays. User Escape stopped the subsequent Computer Use Tab-toggle/board screenshot review; no further Computer Use inputs followed. That final visual/input review is still pending. Goal remains active until this review and remaining completion audit are finished. No publication.

Pending: directly verify the Tab key toggle and native full-board text/scrolling/heroic-pose layout, plus final completion audit. Existing private multiplayer/device/low-end checks remain limitations rather than claims. The backend test used three real ranked users; all 100 row renderings were tested with controlled records. It did not seed 100 live worldwide accounts. Automatic approval rejected broad script deployment; read-only source diffs and a rollback backup were captured, then only minimal leaderboard hooks/new modules were deployed successfully. No authorization question remains for those resolved edits.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Dual leaderboards and highest stage]]



## [2026-10-16] verified | Dual leaderboard acceptance completed
Dual leaderboards are implemented and the pending native review is now complete. A real Tab press opened the native player list with Coins 12,345, Power/s 3 and Stage 42; another Tab closed it. Native SurfaceGui mouse-wheel scrolling moved the list to CanvasPosition 563.3333, reached rank100 at the 6304-pixel limit, and retained 563.3333 through a successful production Refresh. The full board, thick-outline FredokaOne styling and gold/silver/bronze podium order were inspected in native Studio.

Native review uncovered an actual avatar bug: Shedletsky's newly fetched accessory was still positioned at its catalog coordinates, producing a 503.5-stud initial bounding box and shrinking the body to 0.126 studs. LeaderboardBoard now resolves Motor6D/Weld positions outward from the root before measuring/scaling, and reapplies the heroic shoulder pose before final alignment. All three real winners are now visible at normal heights (about 5.51, 5.65, 6.27 studs), centered over their blocks. This corrects the insufficient earlier model-existence-only avatar check.

Final evidence: 73 scoped automated checks (43 server, 13 real ordered-store/avatar/minute-timer checks, 8 actual isolated profile persistence checks, 9 fitted-avatar checks), seven native visual/input observations and 70 final Studio source/cleanup checks. Source-to-build validation passed: 67 scripts and 16,016 instances. Native artifacts: build/leaderboard-tab-native.jpg, leaderboard-rank100-native.jpg and leaderboard-board-native.jpg; file integrity verified. Visual preview used 100 controlled records with three real Roblox avatars; actual OrderedDataStore testing used three seeded users in unique scope Verify_54f49ca13b98410fb780 with keys removed. No test rankings were inserted into the live/default scope. Existing 64 backend/system checks remain scoped results; only avatar fitting and native review were added in this continuation.

Normal enabled ServerMain restored, default camera restored on leaving the session, temporary visual/camera/profile fixtures removed and final Studio Edit. Separate build refreshed; root saved place and published game were not overwritten. Native phone/gamepad, genuine concurrent real clients, adverse service shutdown and full natural progression remain broader release checks. They do not change the current local implementation/acceptance result. Logical next step: private multiplayer/device review before publication.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Dual leaderboards and highest stage]]



## [2026-10-16] verified | Giant mount transition completed
Mount transition is implemented and accepted locally. MountConfig.MountScaleMultiplier=3.5 fits each pet's longest dimension to 3.5 times the rider's canonical body height, excluding accessories and avoiding repeated scaling from seated poses. MountGeometry uses Model.ScaleTo with proportional ParticleEmitter/Trail/Beam/Billboard UI handling; authored MountPoint position/rotation are preserved. Fallback points use the torso anatomy and a capped surface query, using the Normal template's skeleton family for every mutation. This fixes Gold/Diamond metadata gaps and tall collision hulls that otherwise seat riders above their backs.

GuardianMover/AlignOrientation remain server controlled. A pelvis-offset MountAttachment is connected by RiderConstraint to the primary part's MountPoint; all character parts, including late additions, become noncolliding/massless while mounted. R6 and R15 riding clips loop at Action4 through Humanoid.Animator, Animate and competing tracks are suppressed, and original humanoid/Animate/collision/mass state is restored on removal. Repeated removal now preserves an already unmounted character's original state. Pet animation changes follow actual assembly velocity; native clips are used when available, while the nine authored profiles and generic EnemyMotion fallback provide idle/walk motion when imported pet clips are inaccessible. MountCamera targets the pet primary part, increases minimum zoom beyond its bounds, and restores humanoid subject/zoom limits on dismount. Mount-only scaling preserves Garden displays and combat stats.

Final current results: mount-server-results.json 555 passes (all 492 fitted species/mutation variants with unchanged templates, effect units, authored point, consistent Wyvern mutation back height, eight actual representative equips/constraints/collision, R15 riding clip and cleanup); mount-client-results.json 17 passes (actual inventory Equip and Dismount button clicks with GUI-inset-correct virtual input, pet camera/zoom, idle bone motion, actual walk skeletal motion, Guardian movement, rigid rider, stop/dismount/re-equip); mount-r6-results.json 9 passes (actual R6 clip playback, Animate suppression, mounting and exact restoration); mount-combat-results.json 29 current combat regressions. Total 610 scoped checks.

Measured client movement: peak speed 28.0935 studs/s; max rider attachment error 0.000003815 studs; walk bone rotation change 0.34418 rad (19.72 degrees). Native Cat, CLASSICDRAGON and Diamond WYVERN seating/scale were inspected; photos saved as build/mount-cat-riding-native.jpg, mount-dragon-riding-native.jpg and mount-wyvern-riding-native.jpg. Those still views use temporary close framing for pose inspection, while the automated client suite verifies the normal production camera behavior. File integrity verified.

Regression review found and fixed one real integration issue: MountRoot must become CanQuery=true after the saddle surface calculation so boss AOE overlap checks can still hit it. All 29 combat checks now pass, including undodged/dodged boss damage. Native review also found and fixed the Diamond Wyvern floating-seat issue: variants lack their own animation metadata, so body-family selection now uses the Normal template before borrowed clips load. The earlier failed UI test was a coordinate issue in the test (GuiInset), not a production Equip failure; it is superseded by the 17 current passing client checks.

Final source/build/cleanup: tests/verify_mount_build.py passed; all 71 production sources match final Studio and build/fightApet-current.rbxl (16,020 instances). mount-studio-parity-results.json has 75 passes: 71 source hashes, normal enabled server restored, no temporary mount fixtures, all 96 Garden podiums and existing global leaderboard retained. Studio Edit; no publishing or root-place overwrite. Mount acceptance used session-only profiles or isolated NPCs, not normal profile DataStore loads/saves.

Remaining release checks: genuine concurrent clients/adverse network, native phone/gamepad, low-end performance and a private full progression session. Imported pet clip permissions remain an external limitation; procedural fallback supplies visible motion. Native animation playback was not individually proved for all 492 variants; all were verified for scale/template preservation, with representative runtime equipping/animation tests. This task does not add skeletal attack clips or change gameplay stats/persistence schema. Logical next step: private multiplayer/device review before publication.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Giant mounts and riding transition]]

