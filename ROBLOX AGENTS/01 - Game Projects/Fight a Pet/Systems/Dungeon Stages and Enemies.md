---
type: system
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# Dungeon Stages and Enemies

## Evidence classification
| Category | Baseline |
| --- | --- |
| Documented Design Intent | Planned — requirements below, not proof of completion |
| Locally Observed Implementation | Implemented — Unverified for the source-visible subset below |
| Runtime or Published-Build Verification | Pending; no fresh runtime or published session in this ingestion |

## Purpose and design rules
GDD P17–19: infinite sequential barriers. Later world spec: Forest 1–4/Ruin 5, Desert 6–9/Oasis 10, repeating extensible biomes. Later tiered spec: five standards normally, four standards plus one boss every fifth stage; Normal variants only, four ten-stage tier brackets.

## Locally observed behavior and scope
StageGenerator uses Rectangular/Circular ServerStorage templates, Z-axis room starts 105+(stage-1)*160, per-run negative-X lanes 400 studs apart, previous/current/next room retention, eight reusable lanes. AnimalCatalog scans ReplicatedStorage["animal pack"], filters mutation names/ancestry/attributes, classifies species by names and rechecks variants on selection. Unknown wildlife defaults to standard tier 2; some threatening names fall back to tier-4 bosses. EnemyNavigation combines direct pursuit and PathfindingService; EnemyAnimator evaluates procedural bone motion on clients. Source selects tier min(4,floor((stage-1)/10)+1).

Enemy HP=floor(({20,34,58,90})[tier]*(1+0.12*(stage-1))^1.4*(boss and 5 or 1)); damage=max(1,floor(({3,5,8,12})[tier]*(1+0.08*(stage-1))^1.15*(boss and 2.2 or 1))); speed 9 standard/7 boss. This has no configured terminal stage; finite samples do not prove safe arithmetic at every possible stage.

## Source evidence and dependencies
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/StageConfig.luau|src/StageConfig.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/StageGenerator.luau|src/StageGenerator.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/BiomeConfig.luau|src/BiomeConfig.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/AnimalCatalog.luau|src/AnimalCatalog.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/DungeonEngine.luau|src/DungeonEngine.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/EnemyNavigation.luau|src/EnemyNavigation.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/EnemyMotion.luau|src/EnemyMotion.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/EnemyAnimator.luau|src/EnemyAnimator.luau]]

Dependencies: [[01 - Game Projects/Fight a Pet/Systems/Pet Riding and Combat|Pet Riding and Combat]] · [[01 - Game Projects/Fight a Pet/Systems/Egg Collection and Extraction|Egg Collection and Extraction]] · [[01 - Game Projects/Fight a Pet/Systems/Safezone and Garden|Safezone and Garden]]

## Saved tests and limitations
Saved tiered suite has 881 passing checks, animation suite 492 checks across 164 eligible rigs, navigation 4 checks and world suite 104. Controlled spawns include stage 10001; fixture coverage is not a full manual infinite run. Historical eligible pool counts: standard 13/63/29/39, boss 3/8/6/3; 330 variants rejected. Binary model counts include nested grouping models and must not be compared directly to eligible-rig counts.
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/tiered-enemy-final-results.json|tests/tiered-enemy-final-results.json]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/enemy-animation-final-results.json|tests/enemy-animation-final-results.json]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/enemy-navigation-results.json|tests/enemy-navigation-results.json]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/world-progression-results.json|tests/world-progression-results.json]]

These are historical local artifacts, not tests executed by this assistant in this task. Full procedures and provenance limits: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## Open questions and acceptance needs
Fresh-build opening, genuine concurrent-player isolation, high-stage performance and difficulty balance are unverified. Original uploaded enemy animation tracks are replaced procedurally in source; their original asset IDs are retained as provenance.

Back: [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] · [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]


## [2026-10-15] session | Hybrid radial combat implementation
Active combat now uses Humanoid health with a direct MoveTo target/pivot adapter at 0.1-second cadence. It no longer calls EnemyNavigation pathfinding; that historical module remains for reference. Five-enemy waves, tier pools, stage geometry and lane isolation are preserved. Boss casting and melee are mutually exclusive; killing the boss cancels pending damage. Client warning effects cancel when their boss leaves Workspace or dies; expiration also cleans them.

Evidence: C:/roblox stuff/game/fight a pet/tests/combat-system-results.json (29 server checks), combat-feedback-results.json (11 client checks), combat-stress-results.json (3 client checks); tests/verify_combat_build.py; build/scripts.json. Connected Studio fb29eac7-083e-4c57-92c0-41b2fb3cd068, PlaceId 138632412329123, GameId 10770940074. Isolated Studio tests used generated session-only profiles, without profile Load/Save calls; normal-startup smoke used a temporary Load override returning session-only profiles. Test hooks removed and normal ServerMain restored/enabled. All 31 normalized Studio source hashes match the package. Generated place has 15,959 instances, 31 verified script sources and all 3 new combat remotes. No publishing or profile DataStore writes.

Verified scope is controlled one-client Studio fixtures and build/source inspection. Physical touch/gamepad, adverse network, concurrent real-player isolation, full natural dungeon progression, published parity, and broad terrain/obstacle navigation remain unverified. Direct chase intentionally replaces pathfinding for active combat; do not reuse the historical EnemyNavigation test as combat acceptance. No claim of publication or saved root-place parity. Studio edits remain in the open editor; generated build is build/fightApet-current.rbxl.
Decision: [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Hybrid radial combat]].


## [2026-10-16] session | Environment and full animal roster expansion
The supplied map expansion directory contained twelve PNGs only; the user explicitly authorized playable interpretations. All twelve images were inspected: Forest, Desert, Snow, Jungle, Lake, Cherry Blossom, Prehistoric, Titan Temple, Volcano, Abyss Ocean, Angels and Demons, Cosmic. StageGenerator v4 materializes 12 Standard/12 Boss templates in ServerStorage.MapTemplates; WorldBuilder installs them at startup, including in the separate generated build. Geometry is procedural, not imported Roblox room files or exact image replicas. Three-room retention, floor/pivots/barriers/exits and circular boss bounds remain. New scenery is non-colliding. Standard enemies unlock higher ranks with depth; every fifth stage uses Mythic–Celestial bosses based on biome/cycle difficulty. WorldAtmosphere now distinguishes Standard/Boss keys for shared theme names, preserving its 1.1-second blends.

All 164 eligible species were forced through actual five-enemy DungeonEngine waves; 125 stages verified bounded retention and connections. Boss target ranks advance from Mythic to Celestial across biomes/cycles.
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


## [2026-10-18] verified local | Universal number formatting and baseline stats
Shared FormatNumber utility now formats K through Dc with rounded two-decimal output. HUD, damage, Garden, prices/rewards and leaderboards use it; StringValue leaderstats retain numeric RawValue attributes. Common production100/s, proportional rarity PPS, Common damage100, standard stage-one HP800 and baseline boss4000. Actual stage-one enemy dies on eighth automatic Common tick. 53 server +6 client checks pass;74 production sources match Studio with whitespace-only normalization, separate build16024instances/74sources verified. Normal startup restored, exact fixtures removed, Studio Edit. No account-store writes or publication. Full evidence and limits: [[Number Formatting and Base Stats 2026-10-18]]. This supersedes earlier 1 PPS/18 damage/20 HP baseline documentation; Index/timed bonuses and stage growth persist. Next: private progression/device review.

## [2026-10-18] verified local | Universal economy calibration and eight rebirth tiers
Latest user specification supersedes prior polynomial HP,25-Coin eggs,three/infinite rebirth gates and earlier formatter rules. Shared.FormatNumber now uses integer-below1000/invalid-negative0 rules with K–Dc and safe scientific overflow fallback; Config compatibility path retained. Standard/boss baseHP800/4000 grows1.18 per stage with authoritative raw double HP and finite Humanoid mirror. Mob defeats pay floor(MaxHP*.125) exactly once:100 each and500 for stage-one clear; legacy room Coin pickup removed. Base hatch1K with Open1/5/10/Max, server cost validation, free banked eggs retained. Eight fixed Rare→Celestial gates1M→2.5Qa; +1 Garden slot each, keep pets/currencies, no backpack reward. HUD adds formatted PPS, coin popup uses existing icon_02, rebirth shows current/target.164 scoped checks pass including actual isolated numeric DataStore save/read/reload with key removed;76-source/16029-instance separate build and Studio parity verified. Normal startup restored, exact fixtures removed, Studio Edit; no normal account data writes or publication. Full evidence, numeric limits and remaining release checks: [[Economy Calibration and Progression 2026-10-18]].

## [2026-10-18] verified local | Paid rebirths, kept Power and permanent Coin bonuses
New explicit user specification supersedes Power-reset and shop-only-backpack decisions. Eight rebirth Coin costs500K/10M/250M/5B/125B/2.5T/50T/1.25Qa; Power/rarity remain gates, Coins alone are spent. Atomic saved transaction retains Power/pets/other currencies and adds +1 Garden,+1 backpack,+1 additive Coin-drop step. Dungeon yield=floor(MaxHP*.125*(1+Rebirths)); actual first-rebirth800-HP kill pays200. Capacity=3+shop level+up to8 rebirth slots (max61). RequestRebirth is RemoteFunction with server validation/rate limit and formatted red/green Coin requirement UI.123 scoped gameplay/client/actual isolated backend checks pass, plus two real button activations producing exactly one500K charge;76-source Studio/build/class/cleanup verified. Normal startup restored, exact fixtures removed, Studio Edit; no normal account-store writes or publication. Full decisions, cost table, results, limitations: [[Rebirth Coin Economy and Drop Multipliers 2026-10-18]].


## [2026-10-23] session | Floating world drops
All20 shard/egg variants now float/spin locally with rarity labels, centered native prompts and server-limited pickup. Full bags/save failures retain the world item; successful pickup gives local spark/audio feedback and HUD sync. User explicitly kept eggs unbanked until return to ranch. Atomic model streaming prevents partial-model animation offsets. Verified273 server/combat and107 client checks, native E/full/HUD review,108-source Studio/build parity,16,860-instance local build.102 previous sources unchanged, including schema/energy/Forge/capacity/drop-weight modules. Studio Edit, fixtures removed, not published. [[01 - Game Projects/Fight a Pet/Floating World Drops 2026-10-23]]
