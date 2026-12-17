---
type: roadmap
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# Development Roadmap

This roadmap belongs to Fight a Pet. It assigns no completion percentages, deadlines or arbitrary priority ranks. The vault's [[Development Roadmap.md|general lifecycle roadmap]] remains separate.

## Existing functionality verified
No fresh runtime behavior was verified during ingestion. Historical scoped successes are preserved in [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]]; they are not current published verification.

## Implemented functionality requiring verification
Fresh build initialization; hatching/equipment; riding and combat; current five-enemy waves and biomes; Garden ownership/Power; loot, extraction and defeat; vendor upgrades; camera, controls and HUD. [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] specifies the source-visible scope.

## Incomplete or blocked functionality with evidence
- The forge prompt describes mutation but performs no mutation transaction in inspected source.
- Legacy test harnesses reference removed X-axis/session.Z fields and require compatibility review.
- The saved multiplayer launch connected no clients, so isolation assertions did not run.
- The vendor prompt displays 100 shards while the handler increases costs; runtime reproduction is pending.
- Root saved-place access failed. The readable generated build depends on a runtime geometry upgrade that was not observed in this task.

## Planned GDD features
Typed-shard mutation, Index rewards, rebirth, 30-day check-in, playtime gifts and the first-five-minutes tutorial. Their unresolved details are captured in system notes. This list does not imply approval to implement all features before testing the existing core.

## Decisions requiring confirmation
Rarity normalization and Mythic; health versus Power scaling; mutation currencies and multiplier basis; egg count and rarity timing; rebirth threshold/reset/retention; Garden production; tutorial free egg and forced extraction. These remain questions, not decisions made by this task.

## Suggested next sequence
1. **Establish the working revision.** Identify the authoritative local file and published revision. Root access limits and saved-map/source differences prevent a trustworthy comparison today.
2. **Run an isolated fresh-build smoke test.** Verify temple initialization, assets and client startup, then a normal stage, a boss, loot, extraction and defeat. Static source equality does not prove a successful boot.
3. **Review test compatibility and connect real test clients.** Prior multiplayer attempts executed no gameplay assertions. Cover independent lanes, damage, loot, homes, extraction and defeat with at least two connected clients.
4. **Resolve design/code differences.** Rarity/schema and Power/mutation decisions affect persistence, UI, balance and tests. Record accepted choices with explicit user authority.
5. **Plan scoped implementation after agreement.** Convert confirmed requirements into feature specifications and acceptance cases; perform code changes in a separately authorized task.
6. **Verify the published revision and actual devices.** Record version/settings and test controls, network and rejoin behavior with agreed data isolation. Local passes do not establish published parity.

This order is a recommendation grounded in evidence gaps, not an approved backlog ranking. Back: [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Current Development State|Current Development State]] · [[01 - Game Projects/Fight a Pet/Feature Backlog|Feature Backlog]].


## [2026-10-15] session | Hybrid radial combat implementation
The user authorized and this session implemented the hybrid combat task. Controlled current Studio combat verification is now available: 29 server and 14 client checks. Next: test native touch and two real concurrent clients, natural room traversal around obstacles, and review/save/publish the intended revision separately. Unrelated progression and persistence work is unchanged. See [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Hybrid radial combat]].


## [2026-10-15] session | Mutation crafting and animal pack variants
Mutation crafting and real Gold/Diamond animal-pack integration are implemented in source and Studio with passing scoped checks. Next evidence: isolated actual profile recovery, timed Garden production, variant animation/riding across species and native inputs. Unrelated Index/rebirth/tutorial/retention work remains planned. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]].


## [2026-10-15] session | Economy scaling and rebirth
The previously planned rebirth system and Garden/stat refinements are now locally implemented and verified within the controlled scope. Unverified: actual DataStore save/rejoin and service-outage recovery, concurrent real players, native touch/gamepad, adverse networking and natural progression/time-to-rebirth balance. Saved-candidate serialization, simulated failures and one-client Studio execution do not establish those outcomes. Next: exercise isolated real profile recovery and measure progression balance before publication.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]



## [2026-10-16] session | Check-in and playtime gifts
Check-in and Playtime gifts are implemented and controlled-tested locally; tutorial remains separate. Unverified: actual DataStore rejoin/service-outage recovery, concurrent real players, native touch/gamepad, adverse network, real multi-day operation and natural reward/progression balance. Deterministic/accelerated clocks and serialized/mock saves do not establish those outcomes. Tutorial remains outside this task and planned. Next: verify real isolated profile recovery and daily boundaries in a private test environment, then review balance before publishing.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]]



## [2026-10-16] session | Multi-hatch and Upgrades vendor
Multi-hatching and the Upgrades NPC are implemented and controlled-tested, including actual isolated persistence and viewport/reveal inspection. Verified persistence is a real isolated backend round-trip/reload and conflicting-session attempt, not a production-account server hop or two concurrent real clients. Service-outage ambiguity/recovery, native touch/gamepad, adverse networking, full natural progression and long-term upgrade/Luck balance remain unverified. Next: review progression prices/Luck on a private multiplayer/device test before publishing. Existing unrelated tutorial/onboarding work remains planned.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]



## [2026-10-16] session | Environment and full animal roster expansion
Environment/full-roster expansion is implemented and controlled-tested locally (6,570 behavior checks plus 55 final source/template/cleanup checks). Next: private device/multiplayer and rarity/stat-balance review before publication. Original unrelated tutorial work remains planned.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]



## [2026-10-16] session | Pet selling and bulk cart
Merchant and bulk selling implemented/controlled-tested, including actual isolated persistence. Next: private device/multiplayer review and natural economy balance before publishing. Unrelated tutorial work remains planned.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]]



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



## [2026-10-22] Ten-tier mutation shard implementation
Completed local ten-tier shard/Forge/backpack implementation and targeted Studio acceptance. Published parity,fresh backend rejoin,physical devices/concurrent-player validation and natural rarity/time-to-mutation balance remain release follow-up work. [[01 - Game Projects/Fight a Pet/Ten Tier Mutation Shards 2026-10-22]]


## [2026-10-23] Deterministic mutation energy
Completed local deterministic infusion replacement, all named test-result updates, exact charge UI states and six responsive layouts. Remaining release validation is published backend/device/concurrent-client review when authorized; no publication performed. [[01 - Game Projects/Fight a Pet/Deterministic Mutation Energy 2026-10-23]]


## [2026-10-23] session | Shiny Machine batch Forge
Auto-Fill/Clear and authoritative batch infusion now extend saved deterministic mutation energy; the supplied Shiny Machine replaces the placeholder station and saved promotions trigger a skippable5.6s world shard-absorption/silhouette/name reveal. Local evidence:1036 service,346 batch,20 persistence,50 UI/RPC/selector,206 six-viewport layout,19 cinematic lifecycle,568 machine/source/build,276 shard-native and22,822 authored GUI checks. Separate build105 sources/16,857 instances; Studio Edit, temporary fixtures removed. Not published; physical-device/backend/concurrent-client release checks remain. [[01 - Game Projects/Fight a Pet/Shiny Machine Batch Forge 2026-10-23]]


## [2026-10-23] session | Floating world drops
All20 shard/egg variants now float/spin locally with rarity labels, centered native prompts and server-limited pickup. Full bags/save failures retain the world item; successful pickup gives local spark/audio feedback and HUD sync. User explicitly kept eggs unbanked until return to ranch. Atomic model streaming prevents partial-model animation offsets. Verified273 server/combat and107 client checks, native E/full/HUD review,108-source Studio/build parity,16,860-instance local build.102 previous sources unchanged, including schema/energy/Forge/capacity/drop-weight modules. Studio Edit, fixtures removed, not published. [[01 - Game Projects/Fight a Pet/Floating World Drops 2026-10-23]]
