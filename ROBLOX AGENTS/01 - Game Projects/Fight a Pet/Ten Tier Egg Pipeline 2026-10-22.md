---
project: Fight a Pet
type: implementation
status: verified-targeted
updated: 2026-10-22
---

# Ten-tier egg pipeline — 2026-10-22

Implemented in the connected Fight a Pet Studio Edit model and the separate `build/fightApet-current.rbxl`. The latest user instruction supersedes the original requirement to keep blue circles: egg cards now have transparent backing. Legendary, Mythic, Ancient, Divine, Void and Celestial **pet reveals** receive a rotating rarity-tinted sunburst. Common through Epic do not.

| Requirement | Implementation and inspected evidence |
|---|---|
| Exact ten assets, including Void BasePart | `EggConfig`, `EggAssets`; exact templates cloned unchanged into `ReplicatedStorage.eggs`. All ten production clone/bounds tests passed, source classes preserved; 58 exported instances. |
| Server stage/Luck weights | `EggConfig.Weights/Odds/Roll`; centralized ordered RarityConfig base weights. Cumulative Rare+ through Celestial probabilities increase with stage; Luck improves upper tiers. Tests cover stages 1–2,147,483,647 and Luck 1–100. |
| Physical 3D drops and rarity labels | Production `DungeonEngine.Loot/Collect` tested with isolated profiles/mounts. Two physical models; label/prompt; source tier matches model; proximity, owner, cleared-room and backpack restrictions; duplicate collection rejected. Typed metadata survives collection and extraction handoff. |
| Server-determined pets | `HatchService` preserves typed egg rarity and server-selects species; legacy Rare guarantees retained. Coins retain existing server Luck roll. Results include EggRarity/PetId/PetRarity and authoritative next-batch budget. |
| Parchment, wood header, 5×2 slots, actual 3D eggs | Live ten-tier captures; orange question placeholder absent. Circular backing removed at user's subsequent request. Model/Part normalization and fitted cameras handle wings. Header moved inside panel bounds. |
| Wobble/cracks/pulse/flash/reveal | Shared default 1.6s sequence: 1.2s accelerating ±18° wobble, final .4s branching cracks and scale pulse. Runtime samples observed wobble, cracks, pulse and burst; completion measured 1.6495s including frame scheduling. Final smoke completed automatically with six loaded sunbursts. |
| Skip | Actual Studio Space and mouse Skip both revealed all ten pets; zero egg WorldModels after reveal. Controls use themed ImageButtons, FredokaOne and black UIStroke. |
| Continue and affordable Coins | Actual Continue click reused the panel; isolated production client/server RPC regression opened 10 banked eggs, then remaining 2, then 2 affordable Coin eggs from 25K, leaving 5K. Exact transaction counts and balances checked. |
| Auto and depleted state | Actual Auto toggle plus production RPC Auto path tested. Repeats after reveal, then stops with disabled Pebble Continue when depleted. Full inventory and out-of-source states also tested. |
| Debounce/save/close protection | Save rejection/exception preserve profile; locks reject nested requests; server cooldown retained; client Pending/Requesting reject rapid repeats. Close cancels queued cooldown requests. An already in-flight result commits once and cannot reopen the closed modal. |
| Cleanup | Egg viewports destroyed on reveal; old grid models destroyed on replacement; close synchronously cancels animation/spin tweens and render/resize/input connections and clears retained closures. Temporary preload ImageLabel destroyed. |

Evidence files:

- `tests/egg-pipeline-server-results.json`: 703 passed assertions, production modules with isolated profiles/save stubs.
- `tests/egg-pipeline-drop-results.json`: 15 passed assertions, production DungeonEngine/RunSessionManager with isolated dependencies.
- `tests/egg-batch-rpc-results.json`: 26 passed assertions, cloned production client controllers and actual Studio RemoteFunctions connected to a fake server profile.
- `tests/egg-layout-results.json`: 145 passed assertions at desktop/tablet/phone landscape/portrait safe areas, including effect/card bounds and 44px controls. Fixed-area fixtures do not certify physical touch devices.
- `tests/egg-animation-metrics.json`, `tests/egg-final-smoke-results.json`: observed sequence and final six loaded effects, helper cleanup and header placement.
- `tests/egg-asset-fetch-results.json`: 119 successful fetch callbacks, zero failures using actual egg instances and a hidden ImageLabel. Raw image-ID-string preloading failed in this Studio session; final code preloads an ImageLabel instead.
- `tests/egg-source-parity-results.json`: all 98 Studio Edit sources match packaged files by normalized UTF-8 length/Adler32.
- Existing saved HUD remains 565 nodes; 22,748 independently decoded GUI assertions passed. Separate build has 16,677 instances and 98 script sources. Native reopening of the generated binary was not performed; LoadLocalAsset is unavailable to the Studio assistant execution context.
- `references/egg-pipeline-review/eggs-no-circle.png` and `legendary-celestial-sunbursts.png`: live visual captures.

Assets/build changes: `references/eggs-template.json`, `tools/export_egg_assets.luau`, `tools/build_egg_model.py`, Shared EggAssets/Config EggConfig packaging, and NumberRange/property-alias encoding for the new egg export. Egg originals remain in Workspace. The new sunburst is a generated transparent 16-ray asset (`assets/egg-effects/Sunburst.svg`, PNG and manifest), uploaded as `rbxassetid://113294902648874`; the tested third-party preview asset is not used.

Vault consulted: `AI Instructions.md`, `Home.md`, `Master Index.md`, `00 - Knowledge Management/Development Log.md`, and Fight a Pet `Project Overview.md`, `Current Development State.md`, `Technical Decisions.md`. Existing HUD, one-second return, toast clearance, roster, economy, storage cap and mutation behavior are preserved.

No game publication, account grants/resets, real hatch purchases or reward claims were performed. Transaction tests used fake profiles and save stubs. Normal passive progress occurred in Play. Studio is left in Edit; temporary Play fixtures ended and the localhost image server was stopped. Published-game verification is outside this local implementation; next step is the user's normal Studio/publish workflow.


## [2026-10-22] All dungeon egg drops highlighted
User requested highlights on every stage-spawned egg. EggAssets.HighlightDrop replaces imported duplicate highlights with one enabled rarity-colored highlight (fill80%transparent, outline10%transparent, Occluded depth). DungeonEngine.Loot applies it to every physical egg. All10production rarity clones verified for enabled highlight, correct Adornee/color, exactlyonehighlight and unchanged original templates. Two sources synced toStudioEdit;98-source16677-instance separate build refreshed. No Play/account transactions/publication. Evidence: tests/egg-drop-highlight-results.json.
