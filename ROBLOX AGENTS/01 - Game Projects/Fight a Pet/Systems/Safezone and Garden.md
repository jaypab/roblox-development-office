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

# Safezone and Garden

## Evidence classification
| Category | Baseline |
| --- | --- |
| Documented Design Intent | Planned — requirements below, not proof of completion |
| Locally Observed Implementation | Implemented — Unverified for the source-visible subset below |
| Runtime or Published-Build Verification | Pending; no fresh runtime or published session in this ingestion |

## Purpose and design rules
GDD P10–15: Ancient Temple with limited-slot passive Power Garden, hatch/incubator, mutation, backpack and Index facilities.

## Locally observed behavior and scope
WorldBuilder.Version=3 creates eight owner-assigned plots, eight spawns and four beds per plot. RanchManager assigns/reclaims slots and renders Garden pets. SetGarden toggles assignment and rejects changes during runs or profile locks. Each assigned pet adds 1 Power every 10 clamped Heartbeat seconds. Forge has a prompt only. No Index Board creation was found in inspected WorldBuilder.

## Source evidence and dependencies
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/WorldBuilder.luau|src/WorldBuilder.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/RanchManager.luau|src/RanchManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ServerMain.server.luau|src/ServerMain.server.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/StageConfig.luau|src/StageConfig.luau]]

Dependencies: [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment|Pet Inventory and Equipment]] · [[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth|Garden Power and Rebirth]] · [[01 - Game Projects/Fight a Pet/Systems/Mutation and Shards|Mutation and Shards]]

## Saved tests and limitations
Saved world results report 104 passes; ranch results report 62 passes using one local player plus seven allocation fixtures. This is not eight network clients. Saved generated-build geometry is still the older hub until initialization.
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/world-progression-results.json|tests/world-progression-results.json]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/eight-player-ranch-results.json|tests/eight-player-ranch-results.json]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/garden-label-results.json|tests/garden-label-results.json]]

These are historical local artifacts, not tests executed by this assistant in this task. Full procedures and provenance limits: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## Open questions and acceptance needs
Confirm Creator Dashboard maximum players and test eight connected users. Do not infer mutation functionality from a forge model.

Back: [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] · [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]


## [2026-10-16] session | Pet selling and bulk cart
Merchant stall installed in the left Enhancement wing at (-30,4,-273), with E / Sell Pets prompt and idempotent installation. Garden pets and the active/saved Mount are protected from sales. [[01 - Game Projects/Fight a Pet/Systems/Pet Selling]]
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]]



## [2026-10-16] session | Garden entities and rarity Power
RanchManager welds massless pet models to anchored pedestals and adds rounded, thick-stroke FredokaOne BillboardGui cards in Mutation/Name/Rarity/PPS order. Normal mutation is hidden; Gold yellow, Diamond cyan, rarity uses RarityConfig. Long names scale within the card. Pedestals have E / Retrieve Pet prompts. GardenService validates ownership, own bed/distance, hub/living/run/busy state and slot capacity; placement/retrieval saves a detached candidate before swapping live state. Failed/throwing saves preserve assignments; placing an equipped pet removes its mount only after success.

PowerService credits the pooled rate every elapsed hub second, refreshes equipped damage/MaxHP while retaining health fraction, and fires per-pet UpdateGardenVisuals payloads. GardenVisuals creates only local popups with UIStroke: + compact amount, rises 4 studs, grows 28 to 32, fades and destroys after 0.8 seconds. Immediate replacement/cleanup keeps one active popup per pet. Server sessions/InRun/InDungeon and locks/pending saves suppress credits. Dungeon epochs plus monotonic sequences/timestamps reject stale events; flag/state changes clear active popups on the next client event cycle. Dungeon elapsed time is not caught up.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Garden entities and rarity Power]]



## [2026-10-16] session | Numbered Garden throne states
The user supplied Garden Throne States and Placement Interactions on 2026-10-16. There are now exactly 12 physical throne models per owner plot (96 across eight plots). Each is tagged GardenThrone, has an IntValue ThroneID 1–12, and shows Locked/Empty/Occupied state. Four unlock by default; thrones 5–12 require Rebirth 1–8. The Garden capacity is capped at 12 even after later rebirths, superseding the previous unlimited 4 + Rebirths slot rule. Pet ownership and existing rewards/currencies are retained.

ThroneManager creates tiered anchored pedestals: dark Slate while locked, bright gold tops with active trim when unlocked. Locked BillboardGui uses the actual red/cyan rebirth cycle image rbxassetid://77773829299430 from the FULL HUD UI PACK Simulator, with Requires Rebirth X text. The board scales with distance; client hides foreign lock labels and foreign/dungeon prompts. Empty enables E / Place Pet. Occupied clones the exact Animal Pack mutation model, welds it to the top, shows floating Mutation (hidden for Normal), Name, rarity-colored Rarity and yellow PPS with FredokaOne/strokes, and changes the prompt to E / Retrieve Pet. CurrentRebirths derives from saved Rebirths. Successful Rebirth immediately refreshes throne states.

OpenThrone drives a responsive client picker containing only owned pets that are neither Garden-assigned nor equipped as saved/actual mounts. A card invokes RequestPlacePet(throneID, petID); the occupied prompt invokes RequestRetrievePet(throneID, expectedPetID). Both are RemoteFunctions, with server ownership/own-plot/distance/living/hub/run/lock/save/unlock/existing-assignment checks. A detached candidate is saved before swapping live state; false/throwing saves and stale/replayed requests cannot consume/move pets. Old SetGarden requests cannot bypass the physical throne flow. Inventory directs players to their thrones.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Numbered Garden throne states]]



## [2026-10-16] clarification | Pet podium design selection
The user corrected the intended object from pet throne to pet podium, then explicitly requested generated designs before implementation so they can choose. Generated a four-panel concept preview: A Classic Square, B Round Display, C Temple Stone, D Neon Hex. Preview only; no gameplay sources, saved assignments or Studio models changed in this clarification task. Selection and implementation remain pending. Preview: C:/Users/user/.codex/generated_images/01a13f89-e49f-7941-bc05-d127e706d3ac/exec-a47a912f-1e0e-43fa-9648-04c49b091675.png. Existing 12-slot/rebirth/placement behavior is the baseline to preserve; do not infer a selected design.



## [2026-10-16] design revision | Taller pet podiums
The user requested taller podiums while reviewing the concepts. Generated a revised A/B/C/D comparison with taller bases, preserving the four design styles. Latest preview: C:/Users/user/.codex/generated_images/01a13f89-e49f-7941-bc05-d127e706d3ac/exec-5e8268b2-bc68-4083-92ec-7532acbce9e2.png. No option or exact Roblox height has been selected; no gameplay/model changes were made. Await the user's design choice before implementation.



## [2026-10-16] implementation | Temple Stone podiums and U-shaped gardens
User selected taller concept C (Temple Stone), then supplied Downloads/podium arrangement.png and requested enhanced garden design and arrangement. Built four-stud-high, ten-stud-square cream stone podiums with gold caps/feet, emerald inlays, meander panels and two-digit plaques. Twelve numbered podiums form a U: 1-5 across the back, 6-7 on the far side, 8-12 returning across the front. Each garden is 70 x 58 studs on a 74 x 64 foundation, with a twelve-stud-wide entrance, paved promenades, gold path edges, low stone curbs, emerald corner caps, laurel planters and flowers. Opposing plots mirror X to face the shared hub. Existing owner-sign instance and spawn remain functional; legacy overlapping plot decor is removed in place without rebuilding the hub.

Four default slots and Rebirth 1-8 unlocks, maximum twelve, saved assignments, placement/retrieval validation, rarity Power and client idle/popups remain. Visible wording is Podium; physical models are Podium1..12 with PodiumID, GardenPodium tag and compatibility ThroneID/GardenThrone tag. Internal module names, OpenThrone remote and schema v7 ThroneID are deliberately retained for saved-data compatibility. GardenDesign upgrades existing plots idempotently; WorldBuilder invokes it for existing and fresh worlds. ThroneManager geometry version 3 replaces former models and recreates occupied models on their new tops without changing saved IDs.

Implemented locally in Studio and the separate build. Current checks: podium-server-results.json 243, podium-client-results.json 42, podium-layout-results.json 768; earlier in this same implementation podium-persistence-results.json 14 (isolated actual backend round trip before the U-layout change). Total 1,067 scoped checks. Final podium-studio-parity-results.json has 63 matching sources plus four cleanup/model checks (67). Build contains 16,012 instances. Normal enabled ServerMain restored, test scripts/review model removed, Studio Edit. No publication. Native screenshot review was stopped by the user with Escape; MCP rendering visually showed the U layout but omits surface/billboard overlays. A final native screenshot was not captured.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Temple Stone podiums and U-shaped gardens]]



## [2026-10-16] correction | Garden pets face the road
User requested pets face the road after inspecting the garden screenshot. GardenLayout.Facing now gives podiums 1-5 inward +Z, 8-12 inward -Z, and 6-7 toward the entrance (-X on right plots, +X on left plots). ThroneManager rotates the cloned pet before welding and gives GardenRoot the same rotation. GardenFacingVersion=1 recreates older occupied visuals on the next render; saved pet IDs/slots and profile data are unchanged.

Verified in an isolated session-only Studio run: tests/garden-facing-results.json has 224 passing checks across all 96 positions and Normal/Gold/Diamond Cat examples, including real head-to-root direction for Normal cats and unchanged podium transforms/weld attachment. This is scoped directional/model verification, not every species' visual playback. The earlier 1,067 podium/garden behavior results were retained and not rerun during this correction. All 63 final Studio sources match the package, with 4 cleanup/model checks (67 total); separate build refreshed with 16,012 instances. Test fixture removed, normal ServerMain restored, Studio Edit. No publication or native screenshot capture. Next: inspect the garden in normal Play; full device/multiplayer and external animation-permission review remain as previously documented.

Files changed: src/GardenLayout.luau, src/ThroneManager.luau, build/scripts.json, build/fightApet-current.rbxl, source hashes/parity results; added tests/garden_facing.server.luau and tests/garden-facing-results.json. Relevant vault context read: AI Instructions, Home, Master Index, Development Log, Fight a Pet Project Overview, Current Development State, Safezone and Garden, and Temple Stone podiums and U-shaped gardens decision.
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



## [2026-10-17] verified locally | Map origin and garden label clutter fixed
Aligned the shifted temple to the canonical gameplay origin, preserved existing canonical stations, and added idempotent startup normalization. All 96 podiums and eight spawns verified stable. Garden labels now shrink, fade, show nearby details and suppress overlaps; nearby owner lock labels and occluded vendor text reduce clutter. Actual client/server tests and 72-source Studio/package/build parity pass. Temporary fixtures removed; normal server/client enabled; Studio Edit. No publication. Riding audit remains paused at RIDE_AUDIT_RESUME.md, with Cassowary visual acceptance still pending. [[01 - Game Projects/Fight a Pet/Map Presentation Fix 2026-10-17]]


## [2026-10-19] Garden pet display enlargement
User approved0.9x normalized display scale and8x8-stud footprint cap, replacing0.65x and6x6. Changed ThroneManager.Occupy only. Proportions retained; GardenInfo/PopupHeight still derive from final scaled height, automatically lifting labels. Ten-stud podium unchanged; riding sizes untouched. Source deployed to Studio, separate81-source/16036-instance build verified; normal Play started for user visual review. No new tests for this small display-only change; no profile edits or publication.


## [2026-10-19] Garden display3x trial
User requested3x after0.9x remained too small. ThroneManager.Occupy now uses3x normalized display scale with30x30-stud footprint allowance, removing the old8-stud restriction for this larger trial. Auto-height labels/proportions preserved. Podiums and riding scales unchanged. Studio source and separate81-source/16036-instance build updated, normal Play restarted for user visual review. No profile edits or publication; crowding/overhang acceptance awaits user.


## [2026-10-19] Garden2x and visible-footprint grounding
User requested2x after3x looked too large and floating. ThroneManager now2x normalized display scale with20-stud footprint allowance. Fixed placement to measure visible BasePart corners in pivot space (excluding transparent rig helpers), and apply pivot-to-bounds offset so visible mesh bottom rests on podium cap. Full model bounds previously hid a real8.45–8.94stud visible gap under current Gold CLASSICDRAGON/Amphiptere. Labels now derive from visible height; GardenDisplayVersion2 ensures stale existing displays rebuild. Riding sizes/podiums unchanged.
Actual normal Play verification: all4 current Gold Dragon/Amphiptere displays have visible bottom gap within0.000001stud of cap; model sizes20x11.26x18.43 and18.96x11.92x20. Evidence: tests/garden-podium-grounding-results.json. Source deployed and separate81-source/16036-instance build refreshed; normal Play ready for user visual review. No account edits or publishing. Other species/animation poses not visually certified by this scoped check.
