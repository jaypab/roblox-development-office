---
type: decision
scope: project
project: Fight a Pet
status: verified-local
created: 2026-10-23
updated: 2026-10-23
tags:
  - roblox
  - fight-a-pet
  - mutation
---

# Shiny Machine batch Forge — verified locally

The existing deterministic pet energy system now supports Auto-Fill and batch infusion, uses the supplied Shiny Machine as the physical Forge, and plays a skippable 5.6-second world celebration on saved Gold or Diamond promotions. The separate local place is `C:/roblox stuff/game/fight a pet/build/fightApet-current.rbxl` (16,857 instances, 105 production sources). Studio is in Edit mode. This work has not been published.

## Context, options and decision

The user supplied `C:/Users/user/.codex/attachments/2dda039d-ed51-46eb-b12a-caaa7fcd031e/pasted-text-1.txt` and the existing imported Shiny Machine. The accepted request expands the preceding deterministic single-shard decision. Keeping only single infusion or retaining the old placeholder would leave that request incomplete. The chosen implementation shares a pure batch planner between client preview and authoritative server validation, binds the exact imported machine, and keeps the celebration entirely on the client after verified save success.

Auto-Fill chooses the least owned shard energy that reaches the next threshold, then the fewest shards for that energy. It never consumes a needless additional shard. Individual shards are indivisible: an unavoidable overage carries from Gold toward Diamond; final Diamond energy becomes zero as explicitly specified. This is an energy-minimizing policy, not a policy of always spending low-rarity shards first. A batch request is independently validated and trimmed by the server. CLEAR restores single-shard selection.

## Implementation and consequences

- `src/ForgeBatch.luau`: bounded inventory subset planner and canonical batch request validation, maximum 260 shards. Unknown tiers, invalid counts, fractions/non-finite values, unavailable ownership and empty requests are rejected.
- `src/ShardConfig.luau` / `MutationService.luau`: single and batch use the same deterministic projector. Ownership, garden/locked/restricted, profile lock/save/wipe, dungeon/range and existing remote throttle remain. A detached candidate commits only after successful save. The response supplies Success, Upgraded, NewMutation, NewEnergy, RequiredEnergy, ConsumedShards and the saved pet.
- `src/ForgeStation.luau`, WorldBuilder and ServerMain: the exact GoldMachine + Part model is bound to the Forge prompt/range and MUTATION FORGE signage. Invisible helper collisions are disabled. The old station, ring, pink crystal/light and old prompt are hidden/disabled. Bind precedes map normalization, and rebuilding preserves the imported model. The native build archive is exported in canonical Temple coordinates so the legacy map in the base place rebuilds with the machine in the correct location.
- `src/MutationForgeUI.luau` / InventoryUIController: themed AUTO-FILL and CLEAR helpers live inside the existing selector grid. Queued counts, actual shard/pet previews and current/preview charge are retained. Main actions read INFUSE (+Z ENERGY), FORGE GOLD! or FORGE DIAMOND!. Partial infusion keeps the Forge open with charge tween and pulse; verified promotion starts MutationCutscene.
- `src/MutationCutscene.luau`: camera/UI/control lock; 4–8 actual shard clones orbit, arc and absorb with spark/audio impacts; exact #FFB800 Gold or #00E5FF Diamond tint on core/tanks/ring; light pillar; black Highlight silhouette with ???; named full 3D pet and rotating rays. Stages run 0–1.5, 1.5–3, 3–3.8, 3.8–4.5 and 4.5–5.6 seconds. The bottom-right Skip control is 148x48, ZIndex10. Mouse/touch and Space can skip. Finish/skip restore the Forge with the saved pet; reset/leave/error return cleanly to gameplay.
- Cleanup disconnects connections, destroys local clones/lights/attachments/GUI/lighting effects, restores original machine colors/particles/signage and avatar visibility, restores GUI enabled states and controls, clears the cinematic lock and sets the camera to Custom. Existing normal fallback movement may resume Scriptable camera on a subsequent frame; tests observe the actual cleanup transition rather than mislabeling that normal behavior as a stuck cinematic.

The exact ten energy values and per-rarity thresholds remain unchanged. Schema11, stored MutationEnergy, ten shard balances, legacy balances, bag base10/+5 per level/max260, prices, drops, weights, original mixed-class ShardUtil assets and saved HUD geometry are preserved. Ninety-four production sources remain byte-identical to the pre-energy baseline; the eight changes include the preceding energy goal, with three new modules for this goal. No account grants, resets or test profile DataStore writes were performed.

## Requirement-by-requirement evidence

All evidence paths below are under `C:/roblox stuff/game/fight a pet/`.

| Requirement / gate | Inspected current evidence |
|---|---|
| Exact ten energy values and ten Gold/Diamond thresholds; no mutation RNG; Common rarity fallback | `src/ShardConfig.luau`, `src/MutationService.luau`; `tests/shard-system-results.json`: 1,036 passing service assertions, including all rarity/tier combinations and threshold boundaries. Dungeon rarity RNG intentionally remains. |
| Persistent per-pet energy, legacy defaults, Gold overflow/direct Diamond, terminal zero | Same service results and current `tests/shard-energy-persistence-results.json`: 20 passing production Load/Save/rebirth checks using only an in-memory datastore transport. |
| Atomic single/batch shard deductions and saved promotion response | `tests/forge-batch-results.json`: 346 passing checks covering request validation, minimum-energy/count plans against exhaustive small inventories, surplus trimming, partial infusion, save rollback, response fields and max bag planning. Existing 0.75-second throttle remains in ServerMain. |
| Actual physical model, interaction prompt/range, unified label, old placeholder hidden | `build/forge-station-binding-evidence.json`, `tests/forge-old-crystal-results.json`, batch station/range checks: active 25-stud prompt, MUTATION FORGE label, old pad/ring hidden, pink crystal invisible/noncollidable and light off. |
| Current/preview bars and single/Auto-Fill/Clear behavior | `tests/shard-rpc-results.json` and `tests/shard-live-selection-results.json`; `tests/verify_energy_results.py`: 50 passing assertions over real isolated UI clicks and server RPCs. Three Common shards become Gold, a later Common adds saved10 energy, then Auto-Fill promotes to Diamond with terminal button disabled. Auto-Fill/Clear and native Skip were clicked directly. |
| Every shard selection keeps exact original 3D model and correct labels/fills | Ten actual native selector clicks in `tests/shard-live-selection-results.json`, independently checked by the same verifier. |
| Six responsive layouts, preserved frame/scroller/footer bounds, helper reachability/touch size | `tests/shard-layout-results.json`: 206 passing assertions at 1542x756, 750x323, 568x262, 390x780, 320x568 and 1024x768, including >=44px helpers, label fits, action states, preview fills and animated partial charge. Fixed-canvas Studio checks; physical device testing is not claimed. |
| Partial infusion stays open; saved promotion triggers complete scene and restores updated Forge | Fresh isolated RPC result-before-sync flow in `tests/shard-rpc-results.json`: Gold and Diamond both naturally finish with GUI visible/enabled, no scene and no cinematic lock; partial has no scene and visible tween/pulse. |
| Actual shards orbit/absorb; exact tint/pillar; silhouette/name/rays; duration; camera lock | `tests/forge-cinematic-results.json`: 19 passing lifecycle/phase assertions. `references/forge-review/diamond-reveal.jpg` visually inspected after reducing bloom and approaching the pet for a readable reveal. Absorption sound fetch returned Success. |
| Visible Skip, every-phase skip, reset/leave/error, camera replacement and station removal cleanup | Native Skip click removed GUI/lock; cinematic checks cover skips at0.2/1.9/3.2/4/4.9s, reset cleanup path, forced setup error, actual camera replacement and station removal. Leave shares the guarded cleanup handler; disconnecting the real player is not claimed as tested. |
| Preserve schema, counts, bag upgrades, dungeon rates/weights, ShardUtil and HUD | `tests/forge-preservation-results.json`, production persistence tests, actual isolated merchant upgrade10→15 for40K; `tests/shard-build-results.json`: 276 exact native shard property/CSG checks; `tests/editable-hud-build-results.json`: 22,822 authored properties, 567 GUI nodes. |
| Complete place and Studio parity; exact native machine/CSG; canonical position | `tests/forge-build-results.json`: 568 checks, 135 machine nodes, all105 packaged sources matching Edit length/Adler32, correct canonical position and no temporary fixtures. `tools/build_place.py` independently verified every packaged source byte in the 16,857-instance place. |
| Named test outputs refreshed and handoff recorded | All four requested system/RPC/live-selection/layout outputs updated, plus batch/cinematic/build/persistence evidence and this dated report/vault decision. Earlier RNG and single-energy result baselines remain archived. |

## Reference inspection and provenance

Both local screenshots `Screenshot 2026-10-23 131735.png` and `131751.png` were inspected: hierarchy/model and the Temple placement with the old pink crystal behind it. The available video `C:/Users/user/Videos/Screen Recordings/Screen Recording 2026-10-23 130724.mp4` is17.60s at30fps; the contact sheet samples0–17s. Visible sequence: camera approaches, shards orbit/absorb, beam, silhouette/full pet and rays. The implementation condenses those phases to5.6s as requested. The `_2.mp4` reference was not found and has not been claimed as viewed. Contact sheet and metadata are in `tmp/forge-reference/`.

`references/shiny-machine-original.rbxm` retains the original134-node supplied model; `references/shiny-machine-exact.rbxm` is the bound135-node native model in canonical coordinates. Union CSG and all native property payloads are preserved through the build. Raw vault sources are unchanged.

## Test-harness findings and limits

The layout fixture and RPC fixture must run in separate sessions or route layout events to distinct remotes: two initialized InventoryUIControllers on the same test remotes start overlapping celebrations. That fixture-only conflict was identified and the authoritative promotion RPC sequence rerun in a fresh session. Test clones of HubShopController must replace `RS.Remotes` as well as direct ReplicatedStorage.Remotes; the corrected isolated merchant used only fake profiles. Earlier unrouted merchant clicks were rejected by the real range guard and did not buy upgrades.

This is local implementation verification. Published DataStore/rejoin, multiple live clients, physical phone/tablet hardware and natural progression balance remain release follow-ups, not claimed results. Native place reopening/rendering of the rebuilt binary was not tested; serialized property/source/CSG comparisons and the running Studio implementation were tested. The logical next step is player review, followed by authorized publishing and live-device/backend acceptance.

## Supersession and affected documentation

This accepted extension supersedes only the preceding decision's single-shard-only action, placeholder-station binding and viewport-only promotion celebration. The deterministic economy and preservation decisions remain. Reciprocal links are appended to the earlier energy decision, current state, systems, roadmap/backlog, issues, technical decisions and indexes/logs.

Vault files read: AI Instructions; Home; Master Index; Development Log; Knowledge Maintenance Workflow; Decision Record Template; Fight a Pet Project Overview, Current Development State, Technical Decisions, Development Roadmap, Known Issues and Bugs, Systems Index, Feature Backlog, Mutation and Shards, Backpack and Capacity Upgrades, the preceding Deterministic Mutation Energy decision, and Decision Log. Created/modified files are listed in `build/vault-forge-updates.json` and verified after applying. No inaccessible reference has been represented as inspected.
