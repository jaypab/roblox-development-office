---
type: project
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# Project Overview

## Identity and existing state
**Working name:** Fight a Pet. **Platform:** Roblox. **Genre/design:** hybrid Pet Simulator / Action Dungeon Crawler with ancient ruins and scaling fantasy biomes, per GDD paragraphs 1–6. Intended audience, monetization, release date and device commitments are not specified in the GDD.

This is an existing game, published for testing according to the user. It is not a new concept. Local directory: C:/roblox stuff/game/fight a pet. Local reports identify PlaceId **138632412329123**, universe/GameId **10770940074**; those IDs also appear in the saved studio-source-audit.json. The public testing page could not be fetched and no runtime was connected. Published version and its relationship to local files remain Unknown/Pending verification.

## Core experience and distinguishing design
Prepare mounts and Garden pets → fight sequential stages using the mount as weapon/health → gather physical eggs and mutation shards → extract to retain eggs or risk losing them on defeat → hatch and pursue progression. Push-your-luck extraction, pet riding, passive Garden progression, and intended mutations/collection/rebirth distinguish the documented concept; intended features are not all implemented. See [[01 - Game Projects/Fight a Pet/Systems/Core Gameplay Loop|Core Gameplay Loop]] and [[01 - Game Projects/Fight a Pet/Game Design Document|Game Design Document]].

## Naming and boundaries
The GDD and exported specifications say **Fight For Pet**; the user explicitly selected **Fight a Pet** as the working name. Original filenames and experience name were not changed. The sibling C:/roblox stuff/game/fight for pet contains a separate development directory; no mechanics or code from it were imported. Scope and naming authority: [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Working name and evidence boundaries|2026-10-15 - Working name and evidence boundaries]].

## Current baseline
- All 30 editable src scripts match build/scripts.json and the accessible generated build after normalizing line endings and trimming outer whitespace. This is a static equality check, not a runtime pass.
- Generated build: 15,955 decoded instances, 30 source-bearing scripts, 17 RemoteEvents, StreamingEnabled serialized true. Saved world geometry is older; code is configured to rebuild temple layout version 3 at runtime.
- Root fightApet.rbxl could be listed but content read returned EPERM; its contents were not inspected.
- Original DOCX and 114 accessible project artifacts preserved in Raw Sources, including an exact-byte ZIP snapshot. Two standalone Markdown report copies have newline-only normalization; see Source Inventory.
- Historical local test records exist, including a blocked multiplayer launch with zero assertions executed. No feature is marked Verified by this ingestion.

## Navigate
- [[01 - Game Projects/Fight a Pet/Current Development State|Current Development State]]
- [[01 - Game Projects/Fight a Pet/Development Roadmap|Development Roadmap]]
- [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]]
- [[01 - Game Projects/Fight a Pet/Technical Architecture|Technical Architecture]]
- [[01 - Game Projects/Fight a Pet/UI and HUD Inventory|UI and HUD Inventory]]
- [[01 - Game Projects/Fight a Pet/Asset and Model Inventory|Asset and Model Inventory]]
- [[01 - Game Projects/Fight a Pet/Feature Backlog|Feature Backlog]]
- [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]
- [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]]
- [[01 - Game Projects/Fight a Pet/Technical Decisions|Technical Decisions]]
- [[01 - Game Projects/Fight a Pet/Research and References|Research and References]]

## Next evidence
Open and connect the intended local build in Studio without publishing; establish which local file and published revision are authoritative, then run a fresh scoped smoke test in an isolated test session. Review design conflicts before changing mechanics. See [[01 - Game Projects/Fight a Pet/Development Roadmap|Development Roadmap]].


## [2026-10-15] session | Hybrid radial combat implementation
Local combat advanced beyond the historical baseline: hybrid attacks, Humanoid enemy health, pet-health aliases, direct chasing, boss warnings and client damage effects. Expected Studio place connected; 31 source hashes match the package. Generated build rebuilt successfully; this session did not publish. See [[01 - Game Projects/Fight a Pet/Current Development State]] and [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Hybrid radial combat]].


## [2026-10-15] session | Mutation crafting and animal pack variants
Local implementation now includes mutation crafting, typed Gold/Diamond shard rewards, actual animal-pack variant mounts/previews/Garden pets and 5x/15x mutation stats. Package/Studio contain 34 matching sources. No publication. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]].


## [2026-10-15] session | Pet Index and collection rewards
Index discovery/reward system is now locally implemented: 27 variant entries, one-time saved +2% Garden-generation claims, Index Board and HUD collection panel. 95 server, 8 UI and 90 mutation regression checks passed, plus a measured 1.04x Garden tick. Package/Studio now have 37 matching sources. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Pet Index collection rewards]].


## [2026-10-15] session | Economy scaling and rebirth
Economy and rebirth are implemented locally: hub-only 1-second Garden ticks, Power-scaled stats, Power+owned-rarity gates, pet retention and +1 Garden slot per rebirth. General currency is Coins; backpack upgrades remain shop-only. Current evidence: tests/economy-rebirth-results.json (88 checks), economy-mutation-results.json (90), economy-drops-results.json (69), economy-index-results.json (95), economy-live-results.json (22), economy-combat-results.json (32): 396 passing checks. Live normal-entrypoint fixture measured three consecutive 1-second Power increments, a 2.4-second dungeon pause, resumed extraction income, actual RequestRebirth rejection/confirmation, retained pets/currencies, +1 Garden capacity and a Coin-funded shop backpack upgrade. Functional radial pulses dealt 36 then 72 actual enemy Humanoid damage at Power 2000 then 4000, with MaxHP 600 at 4000. Rebirth UI screenshot was inspected.

tests/verify_economy_build.py passed: generated build/fightApet-current.rbxl contains 15,978 instances and 42 verified source scripts. tests/economy-studio-parity-results.json records all 42 normalized Studio/package hashes matching, normal ServerMain enabled, and temporary control/source backup removed (44 checks). Connected Studio place 138632412329123 was returned to Edit. Isolated profiles and mocked saves avoided profile DataStore reads/writes. No publication or overwrite of root fightApet.rbxl.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]



## [2026-10-16] session | Check-in and playtime gifts
30-day check-in and daily accumulated Playtime gifts are locally implemented. Missed days keep progress; UTC resets and cross-rejoin playtime match the user decision. Current evidence: tests/rewards-results.json — 108 server checks, including 30-day sequence, replay/busy/run/malformed rejection, save failures, serialized claim restore, missed days, cycle restart, rejoin without offline credit, 15/45-minute boundaries, midnight/backward time, boost combination/expiry, actual Garden grants, Rare/better hatches, Index and rebirth retention. tests/rewards-live-results.json — 21 actual normal-entrypoint/client checks: server-time progression, thirty cards, real claim RemoteEvents, duplicate rejection, Day 7 egg banking, both playtime milestones, boost HUD, doubled Garden generation, daily rollover and expiry. Fixture-only accelerated clocks avoid waiting days/45 minutes; real live time increments were also observed and recorded. Screenshot of the calendar was inspected.

Current regressions: rewards-rebirth-results.json (88), rewards-index-results.json (95), rewards-mutation-results.json (90). Total: 402 passing current checks. tests/verify_rewards_build.py verifies final source content/remotes and these results. Generated build/fightApet-current.rbxl has 15,983 instances and 45 source scripts. Final Studio/package fingerprints and cleanup evidence are in tests/rewards-studio-parity-results.json. Temporary test scripts, profile/clock overrides and RewardsTestControl are removed, normal ServerMain restored and enabled, Studio returned to Edit. Tests used isolated session-only profiles and mocked persistence; no reward test profile DataStore reads/writes. No publishing or root-place overwrite.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]]



## [2026-10-16] session | Multi-hatch and Upgrades vendor
Multi-hatch (1–10), seven-tier Luck rolls and a saved 50-level Backpack/Luck Upgrades NPC are locally implemented. 472 current checks passed, including 25 actual isolated backend checks and final 48-script source parity. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]



## [2026-10-16] session | Uniform hatch animations
The user's latest chat requests animated multi-egg/Coin openings and then explicitly asks to apply the same animation to one egg. All counts 1–10 now share shaking eggs, cracks, flash and pet pop reveals in src/HatchingAnimations.luau. Single hatches use a larger centered card; batches stagger by 0.055 seconds. Continue stays unavailable until completion. This supersedes the earlier immediate batch grid and independent single shake. Purchase economics and persistence are unchanged.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Uniform hatch animations]]



## [2026-10-16] session | Environment and full animal roster expansion
Local expansion implemented and controlled-tested: 164 base animals, 492 variant Index entries, ten populated rarity tiers, twelve biome bands and 24 room templates. Approved in user chat on 2026-10-16: Divine CALADRIUS/PEGASUS/QILIN; Void MOTHMAN/Dullahan/GARGOYLE_BAT; Celestial CLASSICDRAGON/WYVERN. All ten tiers have species. The ten configured relative weights are 6000/2500/1000/400/90/10/1/0.5/0.1/0.01. Requested percentages total 100.0161%; rolling normalizes by 10001.61 at 1x Luck and boosts non-Common weights with Luck.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]



## [2026-10-16] session | Pet selling and bulk cart
Merchant and secure bulk pet sales are locally implemented and verified with 576 behavior checks plus 57 source/cleanup checks. [[01 - Game Projects/Fight a Pet/Systems/Pet Selling]]
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]]



## [2026-10-16] session | Garden entities and rarity Power
Garden rarity PPS, permanent pedestal cards/retrieval and client tick popups implemented and verified. 574 current scoped checks passed: garden-power-server-results.json 538 (including all 164 species x 3 mutations), garden-power-client-results.json 18, garden-power-live-results.json 7, garden-power-persistence-results.json 11. Actual live run entry prevented Power for 2.2 seconds and visual events for another 1.2 seconds; return resumed both. Production pedestal callback retrieved the pet and removed its popup. Native Studio window inspection showed the permanent tags; MCP screen_capture omits BillboardGui overlays, demonstrated with a plain diagnostic. Animated movement/fade/growth/lifetime were measured on actual client GUI/tween instances.

Unverified: genuine concurrent real clients, native touch/gamepad and low-end performance, adverse service/network failures and natural progression balance at the much higher rarity rates. Imported animation asset-access warnings remain unrelated. Next: private multiplayer/device and progression review before publication. Workspace report GARDEN_POWER_IMPLEMENTATION_STATUS.md contains the requirement audit and evidence inventory.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Garden entities and rarity Power]]



## [2026-10-16] session | Numbered Garden throne states
Numbered throne system implemented: 12 per plot, four default, eight rebirth gates; saved exact assignments, specific-throne picker and retrieval, reference-style stats/lock icon and idle fallback. 265 scoped checks passed: tests/throne-server-results.json 205, throne-client-results.json 42, throne-persistence-results.json 14, throne-interaction-results.json 4. Server covers all 96 tagged models/IDs, exact lock requirements, eight real service rebirths, assignment/migration/locks/failure/replay protections. Client exercised actual OpenThrone and production RPCs, state/PPS/model/popup transitions, idle bone motion and the actual Rebirth RemoteEvent. A real E press opened Throne 4's picker; a native pet-card selection placed Chupacabra and E retrieved it after returning to range. MCP mouse coordinates were offset from the native window; do not claim they selected the pet. Native artifact build/throne-picker-native.png shows the actual picker and rendered pet thumbnails; integrity verified.

Unverified: native touch/gamepad, genuine concurrent real clients, adverse service/network recovery and low-end performance/progression balance. External imported clip permissions remain a limitation; procedural idle provides motion. Not every species was visually played back individually. Next: private multiplayer/device review and progression balance before publication. Full workspace audit: THRONE_IMPLEMENTATION_STATUS.md.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Numbered Garden throne states]]



## [2026-10-16] implementation | Temple Stone podiums and U-shaped gardens
User selected taller concept C (Temple Stone), then supplied Downloads/podium arrangement.png and requested enhanced garden design and arrangement. Built four-stud-high, ten-stud-square cream stone podiums with gold caps/feet, emerald inlays, meander panels and two-digit plaques. Twelve numbered podiums form a U: 1-5 across the back, 6-7 on the far side, 8-12 returning across the front. Each garden is 70 x 58 studs on a 74 x 64 foundation, with a twelve-stud-wide entrance, paved promenades, gold path edges, low stone curbs, emerald corner caps, laurel planters and flowers. Opposing plots mirror X to face the shared hub. Existing owner-sign instance and spawn remain functional; legacy overlapping plot decor is removed in place without rebuilding the hub.

Four default slots and Rebirth 1-8 unlocks, maximum twelve, saved assignments, placement/retrieval validation, rarity Power and client idle/popups remain. Visible wording is Podium; physical models are Podium1..12 with PodiumID, GardenPodium tag and compatibility ThroneID/GardenThrone tag. Internal module names, OpenThrone remote and schema v7 ThroneID are deliberately retained for saved-data compatibility. GardenDesign upgrades existing plots idempotently; WorldBuilder invokes it for existing and fresh worlds. ThroneManager geometry version 3 replaces former models and recreates occupied models on their new tops without changing saved IDs.

Implemented locally in Studio and the separate build. Current checks: podium-server-results.json 243, podium-client-results.json 42, podium-layout-results.json 768; earlier in this same implementation podium-persistence-results.json 14 (isolated actual backend round trip before the U-layout change). Total 1,067 scoped checks. Final podium-studio-parity-results.json has 63 matching sources plus four cleanup/model checks (67). Build contains 16,012 instances. Normal enabled ServerMain restored, test scripts/review model removed, Studio Edit. No publication. Native screenshot review was stopped by the user with Escape; MCP rendering visually showed the U layout but omits surface/billboard overlays. A final native screenshot was not captured.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Temple Stone podiums and U-shaped gardens]]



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



## [2026-10-17] in progress | Riding audit numerical pass completed
164 species / 492 variants pass numerical riding verification; Fish family corrected and all 36 fish re-tested. 138 R6 re-rides / 691 checks and nine replication regressions pass. Fourteen species saddles tuned live. All 71 sources/build match; normal server restored and Studio Edit. Only 21/164 final photo groups accepted; Windows unlock needed for remaining capture/visual approval, especially generic Fish height. Goal remains active; no publishing. [[01 - Game Projects/Fight a Pet/Riding Audit - Runtime Results 2026-10-17]]


2026-10-19: owner-only admin tools implemented and scoped verification complete; user gameplay review pending. [[Secure Owner Admin Panel 2026-10-19]].


## [2026-10-22] Ten-tier mutation shard implementation
Ten-tier mutation shards implemented in Studio Edit and the separate local build: exact mixed-class assets, stage/Luck physical drops, capacity10, merchant +5/level, one-shard Gold/Diamond rolls, counts and themed 3D Forge previews. Verified locally with isolated profiles; no publication or fresh published DataStore rejoin claim. [[01 - Game Projects/Fight a Pet/Ten Tier Mutation Shards 2026-10-22]]


## [2026-10-23] Deterministic mutation energy
User-approved deterministic pet mutation energy supersedes RNG forging. Exact ten energy values/rarity thresholds, Gold overflow/direct Diamond, atomic one-shard infusions and saved per-pet MutationEnergy are implemented. Schema11, all shard balances/assets, drops and10-to260 merchant bag upgrades retained. UI current/preview charge, ready actions and viewport celebrations verified. Local implementation complete; next is player review and authorized publication/device verification. [[01 - Game Projects/Fight a Pet/Deterministic Mutation Energy 2026-10-23]]


## [2026-10-23] session | Shiny Machine batch Forge
Auto-Fill/Clear and authoritative batch infusion now extend saved deterministic mutation energy; the supplied Shiny Machine replaces the placeholder station and saved promotions trigger a skippable5.6s world shard-absorption/silhouette/name reveal. Local evidence:1036 service,346 batch,20 persistence,50 UI/RPC/selector,206 six-viewport layout,19 cinematic lifecycle,568 machine/source/build,276 shard-native and22,822 authored GUI checks. Separate build105 sources/16,857 instances; Studio Edit, temporary fixtures removed. Not published; physical-device/backend/concurrent-client release checks remain. [[01 - Game Projects/Fight a Pet/Shiny Machine Batch Forge 2026-10-23]]


## [2026-10-23] session | Floating world drops
All20 shard/egg variants now float/spin locally with rarity labels, centered native prompts and server-limited pickup. Full bags/save failures retain the world item; successful pickup gives local spark/audio feedback and HUD sync. User explicitly kept eggs unbanked until return to ranch. Atomic model streaming prevents partial-model animation offsets. Verified273 server/combat and107 client checks, native E/full/HUD review,108-source Studio/build parity,16,860-instance local build.102 previous sources unchanged, including schema/energy/Forge/capacity/drop-weight modules. Studio Edit, fixtures removed, not published. [[01 - Game Projects/Fight a Pet/Floating World Drops 2026-10-23]]
