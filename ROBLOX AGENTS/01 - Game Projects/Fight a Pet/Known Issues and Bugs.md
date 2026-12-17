---
type: issues
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# Known Issues and Bugs

## Scope and severity
This register separates design gaps, static mismatches, access limits and historical test blockers. No new gameplay bug was reproduced during this task; severities and priorities are unassigned. The unreadable root place and untested published build limit any whole-game absence claim.

| ID | Evidence class | Finding | Next evidence/decision | Related system |
| --- | --- | --- | --- | --- |
| GDD-01 | Confirmed design arithmetic issue | GDD P35–54 sums to100.01%. | Preserve table; decide exact intended distribution. | [[01 - Game Projects/Fight a Pet/Systems/Egg Rarity and Rewards\|Egg Rarity and Rewards]] |
| GDD-02 | Confirmed source/design divergence | GDD Mythic0.1%/Legendary0.9%; source has no Mythic and Legendary0.99%. | User decision before changing probabilities or rarity schema. | [[01 - Game Projects/Fight a Pet/Systems/Egg Rarity and Rewards\|Egg Rarity and Rewards]] |
| GDD-03 | Confirmed source/design divergence | GDD says HP entirely rarity/tier; PetStats also applies accumulated Power. | Confirm intended HP/damage scaling and mutation relationship. | [[01 - Game Projects/Fight a Pet/Systems/Pet Riding and Combat\|Pet Riding and Combat]] |
| GDD-04 | Incomplete specification | Mutation recipe uses typed Gold/Diamond shards and5x/15x Power/Health, but multiplier basis/drop rules/duplicate semantics are not fixed. | Confirm typed currencies, costs and multiplier basis; do not copy generic shards into a recipe silently. | [[01 - Game Projects/Fight a Pet/Systems/Mutation and Shards\|Mutation and Shards]] |
| GDD-05 | Confirmed source/design divergence | GDD describes an Egg per clear/tutorial3eggs over3stages; source creates2eggs per clear; capacity does not force extraction. | Confirm loot count and intended tutorial gate. | [[01 - Game Projects/Fight a Pet/Systems/Egg Collection and Extraction\|Egg Collection and Extraction]] |
| GDD-06 | Incomplete specification | Rebirth threshold/rewards/reset details; Index reward schedule/stacking; daily rollover/playtime boosts and tutorial hatch sequence unspecified. | Design decisions needed before implementing these planned features. | [[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth\|Garden Power and Rebirth]] |
| GDD-07 | Confirmed source/design divergence | GDD instant Safezone teleport on defeat; ServerMain kills Humanoid and home return occurs through character respawn. | Measure timing and confirm desired defeat presentation. | [[01 - Game Projects/Fight a Pet/Systems/Pet Riding and Combat\|Pet Riding and Combat]] |
| GDD-08 | Confirmed source/design divergence | GDD Garden emphasizes high-tier/Power multiplication; source adds flat1perpet/10clamped seconds regardless of rarity. | Confirm generation rate versus accumulated resource and tier/multiplier behavior. | [[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth\|Garden Power and Rebirth]] |
| LOCAL-01 | Confirmed placeholder implementation | MutationStation.ForgePrompt displays only a Notice; no mutation transaction found in inspected src. | Treat forge appearance and crafting functionality separately. | [[01 - Game Projects/Fight a Pet/Systems/Mutation and Shards\|Mutation and Shards]] |
| LOCAL-02 | Static UI cost mismatch; runtime unverified | Vendor prompt stays100shards; handler cost increases as100*(capacity-2). | Reproduce after a purchase in isolated test; decide/display dynamic cost in a separate authorized change. | [[01 - Game Projects/Fight a Pet/Systems/Backpack and Capacity Upgrades\|Backpack and Capacity Upgrades]] |
| TEST-01 | Confirmed test setup blocker in saved result | Two multiplayer attempts connected0clients and executed0gameplay assertions. | Connect actual clients and review legacy harness fields before running. | [[01 - Game Projects/Fight a Pet/Systems/Dungeon Stages and Enemies\|Dungeon Stages and Enemies]] |
| TEST-02 | Confirmed static harness incompatibility | Older acceptance, traversal, extraction-race and multiplayer harnesses reference removed X-axis/session.Z fields. | Review/update harnesses only in a future authorized code task; retain historical results. | [[01 - Game Projects/Fight a Pet/Systems/Core Gameplay Loop\|Core Gameplay Loop]] |
| VERSION-01 | Access and version gap | Root saved place read returned EPERM; generated build saved geometry is older than initialization code; published build identity unknown. | Select authoritative build; open a fresh isolated Studio session; compare publication separately. | [[01 - Game Projects/Fight a Pet/Systems/Safezone and Garden\|Safezone and Garden]] |
| SETTINGS-01 | Historical report requiring confirmation | Local reports say Studio Players.MaxPlayers60 while intended server size8; no current dashboard inspection. | Inspect current saved/dashboard settings before assuming matchmaking matches runtime slots. | [[01 - Game Projects/Fight a Pet/Systems/Safezone and Garden\|Safezone and Garden]] |

## Other unresolved evidence
No implementation of Index/rebirth/daily gifts/playtime gifts/tutorial was found in inspected src; that is not proof the published game lacks them. No physical-device, adverse-network, current-build full manual loop, fresh-build boot, real-player cross-server recovery or service-failure recovery was demonstrated here. Original asset access and detailed animation quality remain unverified.

Evidence: [[01 - Game Projects/Fight a Pet/Game Design Document|Game Design Document]], [[01 - Game Projects/Fight a Pet/Technical Architecture|Technical Architecture]], [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]], [[01 - Game Projects/Fight a Pet/Research/Source Inventory|Source Inventory]]. Related status and proposed actions: [[01 - Game Projects/Fight a Pet/Current Development State|Current Development State]] · [[01 - Game Projects/Fight a Pet/Development Roadmap|Development Roadmap]].


## [2026-10-15] session | Hybrid radial combat implementation
The earlier no-Studio/access gap changed: expected place connected; source parity verified and root fightApet.rbxl was readable by build_place.py. Publication/saved-root source parity remains unknown. Combat-specific tests pass; tall hitbox/aura mismatch found during review is fixed and regression checked. Direct-chase obstacle behavior and physical touch remain verification items. Historical GDD-03/04/07 and unrelated gaps remain unresolved. See [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Hybrid radial combat]] and [[01 - Game Projects/Fight a Pet/Testing and Verification Log]].


## [2026-10-15] session | Mutation crafting and animal pack variants
LOCAL-01 (notice-only forge) and mutation crafting/typed-currency portions of GDD-04 are addressed in this local implementation. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]] records explicit drop-type authority, configurable 10/5 amounts, single-pet replacement, 15x-Normal interpretation, actual asset paths and evidence limits. Broader health/Power divergence GDD-03, rebirth, rarity and tutorial questions remain. Persistence coverage: candidate serialization/restore and simulated success/failure/exception, not a fresh DataStore rejoin/service-outage round-trip. All 18 variant templates passed source-path/size/script-sanitization checks, but not a complete animation/riding audit of every variant. Garden asset and stat multipliers verified; the attempted timed live Garden observation was inconclusive while the player was in a run. Native touch/gamepad, concurrent players and published parity remain unverified. Next: test live isolated profile recovery and timed Garden generation, then review/save/publish the intended revision.


## [2026-10-15] session | Pet Index and collection rewards
The historical Index implementation absence and Index-reward portions of GDD-06 are addressed locally under [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Pet Index collection rewards]]. Missing pre-Index variant history cannot be reconstructed; only currently owned variants are backfilled. Unverified: actual isolated DataStore save/rejoin and service-outage recovery; concurrent players; native touch/gamepad and adverse network; long-term collection reward balance. Existing deleted/upgraded variants absent from pre-Index saves cannot be reconstructed from current ownership. Next: test real isolated profile recovery and native-device claims before publication.


## [2026-10-15] session | Economy scaling and rebirth
Historical rebirth absence and old health/Power formula findings are superseded by this task. The stale general-shard vendor prompt is upgraded to Coins on current-world startup. Unverified: actual DataStore save/rejoin and service-outage recovery, concurrent real players, native touch/gamepad, adverse networking and natural progression/time-to-rebirth balance. Saved-candidate serialization, simulated failures and one-client Studio execution do not establish those outcomes. Next: exercise isolated real profile recovery and measure progression balance before publication.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]



## [2026-10-16] session | Check-in and playtime gifts
Historical missing check-in/playtime implementation findings are superseded locally. Tutorial remains planned. Unverified: actual DataStore rejoin/service-outage recovery, concurrent real players, native touch/gamepad, adverse network, real multi-day operation and natural reward/progression balance. Deterministic/accelerated clocks and serialized/mock saves do not establish those outcomes. Tutorial remains outside this task and planned. Next: verify real isolated profile recovery and daily boundaries in a private test environment, then review balance before publishing.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]]



## [2026-10-16] session | Multi-hatch and Upgrades vendor
Historical six-versus-seven-tier, missing Mythic and eight-slot vendor findings are superseded locally by the supplied goal and GRIFFIN selection. Relative-rate normalization is disclosed because the requested percentages sum to 100.01%. Actual isolated persistence now has backend evidence, while broader cross-server/service-outage claims remain unverified. Verified persistence is a real isolated backend round-trip/reload and conflicting-session attempt, not a production-account server hop or two concurrent real clients. Service-outage ambiguity/recovery, native touch/gamepad, adverse networking, full natural progression and long-term upgrade/Luck balance remain unverified. Next: review progression prices/Luck on a private multiplayer/device test before publishing. Existing unrelated tutorial/onboarding work remains planned.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]



## [2026-10-16] session | Environment and full animal roster expansion
The old narrow hatch roster and two-biome runtime are superseded locally. No missing Gold/Diamond counterparts among 164 Normal species; FIREPHOENIX remains an orphan variant rather than a hatchable base pet. Unverified: low-end/touch performance, genuine concurrent players, natural end-game balance and fresh generated-file Studio launch. Some imported mount animation IDs emitted asset-access warnings; equip/model tests do not prove external clip playback. Next: private device/multiplayer review of maps and rarity/stat balance; grant or replace imported animation clips as needed before publication. See workspace ENVIRONMENT_ROSTER_EXPANSION_STATUS.md for complete file/read/evidence inventory.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]



## [2026-10-16] session | Pet selling and bulk cart
Example sell prices would have made paid hatch/resale profitable on average; the user chose the tuned table, now below the current hatch cost even at max Luck. Unverified: genuine concurrent real clients/server hops, adverse networking/service-outage recovery, native phone/gamepad operation and natural progression balance. Narrow layout tests resize the container, not a physical device. Next: private device/multiplayer review before publication. Earlier hatch viewport capture findings remain separate; Merchant thumbnails visibly rendered, without establishing a hatch-rendering fix. Workspace report: PET_SELLING_IMPLEMENTATION_STATUS.md.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]]



## [2026-10-16] session | Garden entities and rarity Power
Unverified: genuine concurrent real clients, native touch/gamepad and low-end performance, adverse service/network failures and natural progression balance at the much higher rarity rates. Imported animation asset-access warnings remain unrelated. Next: private multiplayer/device and progression review before publication. Workspace report GARDEN_POWER_IMPLEMENTATION_STATUS.md contains the requirement audit and evidence inventory.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Garden entities and rarity Power]]



## [2026-10-16] session | Numbered Garden throne states
Unverified: native touch/gamepad, genuine concurrent real clients, adverse service/network recovery and low-end performance/progression balance. External imported clip permissions remain a limitation; procedural idle provides motion. Not every species was visually played back individually. Next: private multiplayer/device review and progression balance before publication. Full workspace audit: THRONE_IMPLEMENTATION_STATUS.md.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Numbered Garden throne states]]



## [2026-10-16] implementation | Temple Stone podiums and U-shaped gardens
Unverified: final native full-overlay screenshot, genuine concurrent clients, phone/gamepad, low-end performance, natural balance and fresh generated-place launch. External imported animation permissions remain unresolved; earlier fallback motion checks remain scoped evidence. Next: visually review in native Studio and run private multiplayer/device checks before publication.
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



## [2026-10-16] in progress | Giant mount riding transition
MountConfig adds MountScaleMultiplier=3.5, using the pet longest dimension divided by the character body height (body-part sizes excluding accessories, stable while seated). MountGeometry uses ScaleTo, snapshots and rescales attached particles/beams/trails and Billboard UI, and preserves authored MountPoint attachments. New physical primary MountRoot exposes MountPoint; absent authored points use torso-family bones and a vertical query capped near the back, because the imported collision hull can include the head/ears/wings. Player MountAttachment is offset to the pelvis; RiderConstraint connects it to MountPoint, while GuardianMover and AlignOrientation remain server authoritative.

RiderAnimation loads the R15/R6 standard seated clip through Humanoid.Animator, looping at Action4, disables Animate when present, stops competing tracks and restores prior humanoid/Animate/collision/mass states on removal. Late-added body/accessory parts receive collision suppression. Pet walking now uses actual assembly velocity; expanded species can borrow Normal clips, with generic EnemyMotion procedural fallback when imported clips cannot play. PetAnimator retains the nine authored profiles. MountCamera focuses the pet primary part and increases minimum zoom from the pet bounds plus rider/padding, restoring original zoom/mode/subject on dismount. Fallback camera also orbits the pet and clamps its mounted pitch above ground.

Confirmed this turn: tests/mount-server-results.json has 552 passing server checks, including all 164 species x 3 mutation variants scaled to 3.5 body-height ratio without template changes, effect-unit scaling, authored mounting position/rotation, eight actual representative equips with Guardian/rider constraints and disabled collision, actual loaded/looping R15 riding clip (length 0.9171s), competing-track suppression, late character parts and dismount restoration. Native inspection showed the giant mount, seated rider and pet-focused camera. The automatic back cap was corrected after the original collision hull seated the rider too high; current source and passing server run include the correction.

Client attempt is NOT passing: tests/mount-client-attempt-results.json records three passes followed by the actual Equip click not completing. The first attempt's exact float comparison for CameraMinZoomDistance was corrected to a tolerance after inspecting actual 29.10355568 vs expected 29.10355532 (camera outside bounds). Remaining click test likely needs correct GuiInset/viewport coordinates; that is a hypothesis, not a proven UI fault. Direct MCP tool require caches are separate from live LocalScript/Script module state, so acceptance must run through actual fixture scripts. Physical Escape stopped Computer Use in this turn; no further computer-use inputs followed. Normal startup restored, fixtures removed and Studio Edit. Separate build refreshed: 71 scripts, 16,020 instances. No publication or normal profile store tests.

Goal remains active. Remaining work: finish actual client Equip/Dismount, movement/rider constraint error, pet idle/walk transitions and skeletal motion; verify R6 clip/transition; inspect back seating on representative expanded species, native camera and restoration; run appropriate combat/movement regressions, final source parity/build verifier and completion audit. Imported external pet clip permissions remain a limitation; fallback supports motion. Current test fixture profile was memory-only. Do not claim complete based solely on the 552 server checks.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Giant mounts and riding transition]]



## [2026-10-16] verified | Giant mount transition completed
Mount transition is implemented and accepted locally. MountConfig.MountScaleMultiplier=3.5 fits each pet's longest dimension to 3.5 times the rider's canonical body height, excluding accessories and avoiding repeated scaling from seated poses. MountGeometry uses Model.ScaleTo with proportional ParticleEmitter/Trail/Beam/Billboard UI handling; authored MountPoint position/rotation are preserved. Fallback points use the torso anatomy and a capped surface query, using the Normal template's skeleton family for every mutation. This fixes Gold/Diamond metadata gaps and tall collision hulls that otherwise seat riders above their backs.

GuardianMover/AlignOrientation remain server controlled. A pelvis-offset MountAttachment is connected by RiderConstraint to the primary part's MountPoint; all character parts, including late additions, become noncolliding/massless while mounted. R6 and R15 riding clips loop at Action4 through Humanoid.Animator, Animate and competing tracks are suppressed, and original humanoid/Animate/collision/mass state is restored on removal. Repeated removal now preserves an already unmounted character's original state. Pet animation changes follow actual assembly velocity; native clips are used when available, while the nine authored profiles and generic EnemyMotion fallback provide idle/walk motion when imported pet clips are inaccessible. MountCamera targets the pet primary part, increases minimum zoom beyond its bounds, and restores humanoid subject/zoom limits on dismount. Mount-only scaling preserves Garden displays and combat stats.

Final current results: mount-server-results.json 555 passes (all 492 fitted species/mutation variants with unchanged templates, effect units, authored point, consistent Wyvern mutation back height, eight actual representative equips/constraints/collision, R15 riding clip and cleanup); mount-client-results.json 17 passes (actual inventory Equip and Dismount button clicks with GUI-inset-correct virtual input, pet camera/zoom, idle bone motion, actual walk skeletal motion, Guardian movement, rigid rider, stop/dismount/re-equip); mount-r6-results.json 9 passes (actual R6 clip playback, Animate suppression, mounting and exact restoration); mount-combat-results.json 29 current combat regressions. Total 610 scoped checks.

Measured client movement: peak speed 28.0935 studs/s; max rider attachment error 0.000003815 studs; walk bone rotation change 0.34418 rad (19.72 degrees). Native Cat, CLASSICDRAGON and Diamond WYVERN seating/scale were inspected; photos saved as build/mount-cat-riding-native.jpg, mount-dragon-riding-native.jpg and mount-wyvern-riding-native.jpg. Those still views use temporary close framing for pose inspection, while the automated client suite verifies the normal production camera behavior. File integrity verified.

Regression review found and fixed one real integration issue: MountRoot must become CanQuery=true after the saddle surface calculation so boss AOE overlap checks can still hit it. All 29 combat checks now pass, including undodged/dodged boss damage. Native review also found and fixed the Diamond Wyvern floating-seat issue: variants lack their own animation metadata, so body-family selection now uses the Normal template before borrowed clips load. The earlier failed UI test was a coordinate issue in the test (GuiInset), not a production Equip failure; it is superseded by the 17 current passing client checks.

Final source/build/cleanup: tests/verify_mount_build.py passed; all 71 production sources match final Studio and build/fightApet-current.rbxl (16,020 instances). mount-studio-parity-results.json has 75 passes: 71 source hashes, normal enabled server restored, no temporary mount fixtures, all 96 Garden podiums and existing global leaderboard retained. Studio Edit; no publishing or root-place overwrite. Mount acceptance used session-only profiles or isolated NPCs, not normal profile DataStore loads/saves.

Remaining release checks: genuine concurrent clients/adverse network, native phone/gamepad, low-end performance and a private full progression session. Imported pet clip permissions remain an external limitation; procedural fallback supplies visible motion. Native animation playback was not individually proved for all 492 variants; all were verified for scale/template preservation, with representative runtime equipping/animation tests. This task does not add skeletal attack clips or change gameplay stats/persistence schema. Logical next step: private multiplayer/device review before publication.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Giant mounts and riding transition]]



## [2026-10-16] paused by user | Riding audit and direct corrections
47 native before photos (24 species / 72 measured variants), 4 final-pass Studio after photos and 4 final measurement rows saved. Late-skeleton animation initialization fixed; ten species saddle overrides applied, final visual verification still incomplete. User stopped to preserve usage; resume from filesystem checkpoint at species 5. Normal enabled ServerMain restored, fixtures removed, Studio Edit; no publishing. Separate build refresh pending. [[01 - Game Projects/Fight a Pet/Ride Audit 2026-10-16]]


## [2026-10-17] in progress | Riding audit numerical pass completed
164 species / 492 variants pass numerical riding verification; Fish family corrected and all 36 fish re-tested. 138 R6 re-rides / 691 checks and nine replication regressions pass. Fourteen species saddles tuned live. All 71 sources/build match; normal server restored and Studio Edit. Only 21/164 final photo groups accepted; Windows unlock needed for remaining capture/visual approval, especially generic Fish height. Goal remains active; no publishing. [[01 - Game Projects/Fight a Pet/Riding Audit - Runtime Results 2026-10-17]]


## [2026-10-17] verified locally | Map origin and garden label clutter fixed
Aligned the shifted temple to the canonical gameplay origin, preserved existing canonical stations, and added idempotent startup normalization. All 96 podiums and eight spawns verified stable. Garden labels now shrink, fade, show nearby details and suppress overlaps; nearby owner lock labels and occluded vendor text reduce clutter. Actual client/server tests and 72-source Studio/package/build parity pass. Temporary fixtures removed; normal server/client enabled; Studio Edit. No publication. Riding audit remains paused at RIDE_AUDIT_RESUME.md, with Cassowary visual acceptance still pending. [[01 - Game Projects/Fight a Pet/Map Presentation Fix 2026-10-17]]


## [2026-10-17] active | Rarity-ordered riding audit — Common
19 Common species / 57 mutations measured at 2x; all numerical/client-clip checks pass. Visual classification: 15 retain (four saddles corrected live and re-ridden), Goldfish/Hamster are exclusion recommendations, Pony/Quokka invisible mesh failures need asset repair. Four corrections additionally pass 12 R6 re-rides. Pictures, before/after evidence, reasons and numerical files saved. No assets removed. Audit continues with Uncommon (manifest index 20); 145 species remain. Isolated Play active with temporary fixtures and normal startup disabled during review. [[01 - Game Projects/Fight a Pet/Riding Review - Common 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-17] active | Rarity riding review Uncommon checkpoint 12
12/56 Uncommon species (36 Normal/Gold/Diamond variants) reviewed: 10 keepers, 2 design exclusion recommendations, 0 mesh repair blockers. Overall 31/164 species reviewed. Goal remains active. Design recommendations: Bat, Butterflyfish. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Uncommon 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-17] loading correction | Pony and Quokka blockers resolved
Actual MeshPart instance preloading resolved the invisible/gray results. URL-only preloading had produced misleading asset-type failures; those failures do not prove corrupt meshes or missing permissions. Pony and Quokka were re-ridden in Normal/Gold/Diamond and are keepers (Quokka has a torso/tail proportion note). Common now has 17 keepers and two design exclusion recommendations (Goldfish/Hamster), with no remaining mesh blocker from this pass. The earlier loading-blocker entries are historical and withdrawn. DumboOctopus, Fossa, Great Dane, HoneyBadger and Jackal also render after typed retry; fresh proof is attached in [[01 - Game Projects/Fight a Pet/Riding Mesh Loading Retest 2026-10-17]].


## [2026-10-17] active | Rarity riding review Uncommon checkpoint 38
38/56 Uncommon species (114 Normal/Gold/Diamond variants) reviewed: 32 keepers, 6 design exclusion recommendations, 0 mesh repair blockers. Overall 57/164 species reviewed. Goal remains active. Design recommendations: Bat, Butterflyfish, LeafySeaDragon, Lionfish, Moorish idol, Owl. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Uncommon 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-17] active | Rarity riding review Uncommon checkpoint 56
56/56 Uncommon species (168 Normal/Gold/Diamond variants) reviewed: 46 keepers, 10 design exclusion recommendations, 0 mesh repair blockers. Overall 75/164 species reviewed. Goal remains active. Design recommendations: Bat, Butterflyfish, LeafySeaDragon, Lionfish, Moorish idol, Owl, Regal, Seahorse, Tanuki, sailfish. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Uncommon 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-17] paused | Rarity riding review Rare checkpoint 15
15/31 Rare species (45 Normal/Gold/Diamond variants) reviewed: 13 keepers, 1 design exclusion recommendations, 1 mesh repair blockers. Overall 90/164 species reviewed. Goal paused at user request. Design recommendations: Cobra. Mesh repair blockers: Cassowary. Screenshots, trials and numerical files saved. No removals. Studio Edit; normal startup restored, fixtures removed. Next index 91 Lion. All accepted source fixes deployed and separate build refreshed. [[01 - Game Projects/Fight a Pet/Riding Review - Rare 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-17] active | Rarity riding review Rare checkpoint 31
31/31 Rare species (93 Normal/Gold/Diamond variants) reviewed: 27 keepers, 2 design exclusion recommendations, 2 mesh repair blockers. Overall 106/164 species reviewed. Goal remains active. Design recommendations: Cobra, TripleCobra. Mesh repair blockers: Cassowary, Shark. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Rare 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-17] active | Rarity riding review Epic checkpoint 20
20/20 Epic species (60 Normal/Gold/Diamond variants) reviewed: 12 keepers, 8 design exclusion recommendations, 0 mesh repair blockers. Overall 126/164 species reviewed. Goal remains active. Design recommendations: GARUDA, HARPY, MINOTAUR, ROC, SIMURGH, STYMPHALIANBIRD, THUNDERBIRD, WINGED_IMP. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Epic 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] active | Rarity riding review Legendary checkpoint 24
24/24 Legendary species (72 Normal/Gold/Diamond variants) reviewed: 19 keepers, 5 design exclusion recommendations, 0 mesh repair blockers. Overall 150/164 species reviewed. Goal remains active. Design recommendations: ARCHAEOPTERYX, ARGENTAVIS, DIMETRODON, MICRORAPTOR, STEGOSAURUS. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Legendary 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] active | Rarity riding review Mythic checkpoint 5
5/5 Mythic species (15 Normal/Gold/Diamond variants) reviewed: 4 keepers, 1 design exclusion recommendations, 0 mesh repair blockers. Overall 155/164 species reviewed. Goal remains active. Design recommendations: HYDRA. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Mythic 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] reviewed | Rarity riding review Ancient checkpoint 1
1/1 Ancient species (3 Normal/Gold/Diamond variants) reviewed: 0 keepers, 1 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats. Design recommendations: LEVIATHAN. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Studio Edit; normal startup restored and fixtures removed. See final all-rarity summary for current state. [[01 - Game Projects/Fight a Pet/Riding Review - Ancient 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] reviewed | Rarity riding review Common checkpoint 19
19/19 Common species (57 Normal/Gold/Diamond variants) reviewed: 17 keepers, 2 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats. Design recommendations: Goldfish, Hamster. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Studio Edit; normal startup restored and fixtures removed. See final all-rarity summary for current state. [[01 - Game Projects/Fight a Pet/Riding Review - Common 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] reviewed | Rarity riding review Void checkpoint 3
3/3 Void species (9 Normal/Gold/Diamond variants) reviewed: 0 keepers, 3 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats. Design recommendations: Dullahan, GARGOYLE_BAT, MOTHMAN. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Studio Edit; normal startup restored and fixtures removed. See final all-rarity summary for current state. [[01 - Game Projects/Fight a Pet/Riding Review - Void 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] reviewed | Rarity riding review Celestial checkpoint 2
2/2 Celestial species (6 Normal/Gold/Diamond variants) reviewed: 2 keepers, 0 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats. Design recommendations: none. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Studio Edit; normal startup restored and fixtures removed. See final all-rarity summary for current state. [[01 - Game Projects/Fight a Pet/Riding Review - Celestial 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] reviewed | Rarity riding review Divine checkpoint 3
3/3 Divine species (9 Normal/Gold/Diamond variants) reviewed: 2 keepers, 1 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats. Design recommendations: CALADRIUS. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Studio Edit; normal startup restored and fixtures removed. See final all-rarity summary for current state. [[01 - Game Projects/Fight a Pet/Riding Review - Divine 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] reviewed | All-rarity riding suitability audit
164 species / 492 variants assessed: 131 keepers, 33 design candidates including user-confirmed HYDRA, zero unresolved mesh blockers. 55 added saddle corrections, 168 targeted R6 cases, all-species numerical checks, 164 rendered primary screenshot groups, and 72-source Studio/package/build checks pass. Cassowary/Shark blockers withdrawn after successful typed retries and visible re-rides. Strong wing-occlusion/art caveats remain documented. No removals or publishing. Studio Edit; normal startup restored and fixtures removed. See [[01 - Game Projects/Fight a Pet/Riding Suitability Summary 2026-10-18]].

## [2026-10-18] fixed and locally verified | E retrieval on saved podiums

ThroneManager.Ensure skipped prompt event binding for reused saved PodiumVersion3 models. Reproduced real E: prompt fired but no interaction. BindPrompt now covers reused/new podiums once and cleans up destroyed bindings.17 actual interaction/guard checks and75 source/cleanup checks pass;73-source separate build refreshed. Normal/Gold/Diamond retrieved through production RPC using memory-only test profiles. Existing account pets/assignments not edited for tests;Studio Edit,normal startup restored;not published. [[01 - Game Projects/Fight a Pet/Podium Retrieval Fix 2026-10-18]].

## [2026-10-18] verified local | Fast podium picker and whole-garden Equip Best

User clarifies Equip Best replaces weaker already placed pets across all unlocked podiums. Server ranks actual Garden PPS, preserves riding mount and tied existing placements, returns weaker pets to inventory, saves atomically, and reports already-best without another save. Picker12/page, one preview/frame, stable update keys; hidden inventory no longer clones on state sync.230-pet opening measured459ms before/13ms after;unchanged update423ms before/1ms after.605 scoped checks pass;73-source separate build and new RemoteFunction verified. Studio Edit,normal startup restored;no publication or actual account test writes. [[01 - Game Projects/Fight a Pet/Podium Picker and Equip Best 2026-10-18]].

## [2026-10-18] verified local | Pet GUI rarity organization

My Pets and podium picker now rarity-descending (Celestial to Common; mutation descending within tier). Equip Best still uses actual PPS. Pet Index remains Common-to-Celestial with10 colored headers and303 original entries. Legacy Manage your garden pets prompt removed from creation, saved-world startup and eight Edit instances;96 podium prompts retained.1,778 scoped checks plus73-source build equality pass; responsive section/card bounds verified. Studio Edit, normal startup restored; no publishing or account test writes. [[01 - Game Projects/Fight a Pet/Pet GUI Rarity Organization 2026-10-18]].

## [2026-10-18] fixed and retested | My Pets Equip Best safezone access

Reproduced the client refusing the My Pets bulk action beyond14studs from a podium. It now works throughout the temple safezone with server plot/run/inventory/character guards; manual/picker proximity remains. Feedback persists across periodic state updates. Two real native mouse activations verified correct best replacement and already-best notice;103 scoped checks pass.73-source separate build refreshed;Studio Edit/normal startup restored;no publishing or actual account test writes. [[01 - Game Projects/Fight a Pet/My Pets Equip Best Fix 2026-10-18]].


## [2026-10-22] Ten-tier mutation shard implementation
Resolved during shard review:rotated Ancient union exceeded target bounds; merchant count header reused an anonymous footer construction key; new phone HUD counter overlapped side controls; Forge information overlapped preview headings and short-screen content competed with footer. Safe pivot fitting,named header,counter placement and scrolling Forge details are now verified. Test-only Global layer mode hid the shard; fixture corrected to saved Sibling mode. Publication/backend rejoin/physical-device limits remain. [[01 - Game Projects/Fight a Pet/Ten Tier Mutation Shards 2026-10-22]]


## [2026-10-23] Deterministic mutation energy
Resolved RNG shard loss by replacing rolls with saved charge. Gold overflow/direct Diamond and transactional rollback verified. Promotion pulse remains on the inner pet viewport holder across model replacement, preserving frame/caption geometry. Persistence fixture initially failed after its fake character was moved away by rebirth; returning it to Forge range made the complete20-check rerun pass. Published backend/physical touch remain unverified. [[01 - Game Projects/Fight a Pet/Deterministic Mutation Energy 2026-10-23]]


## [2026-10-23] session | Shiny Machine batch Forge
Auto-Fill/Clear and authoritative batch infusion now extend saved deterministic mutation energy; the supplied Shiny Machine replaces the placeholder station and saved promotions trigger a skippable5.6s world shard-absorption/silhouette/name reveal. Local evidence:1036 service,346 batch,20 persistence,50 UI/RPC/selector,206 six-viewport layout,19 cinematic lifecycle,568 machine/source/build,276 shard-native and22,822 authored GUI checks. Separate build105 sources/16,857 instances; Studio Edit, temporary fixtures removed. Not published; physical-device/backend/concurrent-client release checks remain. [[01 - Game Projects/Fight a Pet/Shiny Machine Batch Forge 2026-10-23]]


## [2026-10-23] session | Floating world drops
All20 shard/egg variants now float/spin locally with rarity labels, centered native prompts and server-limited pickup. Full bags/save failures retain the world item; successful pickup gives local spark/audio feedback and HUD sync. User explicitly kept eggs unbanked until return to ranch. Atomic model streaming prevents partial-model animation offsets. Verified273 server/combat and107 client checks, native E/full/HUD review,108-source Studio/build parity,16,860-instance local build.102 previous sources unchanged, including schema/energy/Forge/capacity/drop-weight modules. Studio Edit, fixtures removed, not published. [[01 - Game Projects/Fight a Pet/Floating World Drops 2026-10-23]]
