---
project: Fight a Pet
type: implementation
status: verified-targeted
updated: 2026-10-22
---

# Ten-tier Mutation Shard System — verified local, 2026-10-22

The active shard objective is implemented in Studio Edit and `build/fightApet-current.rbxl`. The latest ten-tier specification supersedes the old 50 Gold / 25 Diamond material recipes and room-specific material types. The original Workspace shard folder is preserved; exact assets are copied to ReplicatedStorage.shards.

## Behavior and decisions

- A successful room roll drops **one** physical shard, never a bulk bundle. Existing rare drop frequency remains: normal rooms 20% rising to60%; boss rooms5% rising to25%. A separate stage/Luck-weighted rarity roll chooses Common–Celestial. Ordered rarity weights share EggConfig's already centralized formula; this does not change Coin hatch odds.
- New schema v11 holds ten zero-default shard counts, ShardBackpackLevel and derived MaxShardCapacity. Capacity starts10, adds5 each purchase, caps at260 at level50. Merchant cost starts40,000 Coins, grows1.2x with nearest10-Coin rounding, matching egg backpack costs. No rebirth backpack grant.
- Old GoldShards/DiamondShards balances remain untouched in profiles; they are not converted or spent by the new Forge. Ancient numeric general Shards migrate to Coins only when Coins is absent; new tables survive repeat migration. Coins/Power/pets/purchased upgrades remain.
- Gold/Diamond HUD figures now count owned mutated pets. New SHARDS counter displays the bag total/capacity. Both merchant and Forge show counts. Shard pickups are saved immediately, retained on defeat/rebirth.
- Forge consumes one selected shard even when the roll gives no upgrade. Normal rolls Diamond first then a conditional Gold fallback. Gold rolls only Diamond; Diamond is terminal. Ownership, temple range, garden status, locks, save failure, missing models and existing remote cooldown are server enforced. The account is committed only after successful save.
- Actual mixed MeshPart/UnionOperation/Model clones are fitted safely. A world-axis pivot reset fixes oversized rotated unions. Drops have rarity highlights/labels/prompts; full bag or failed save leaves the same drop available.
- UI uses ThematicUITheme's slate/parchment/wood/action/Pebble materials. Source pet and selected shard are real3D viewports; exact chance bars update on selection; feedback pulses slots. Short-screen details scroll above a fixed Forge action; header, picker and footer do not overlap. Portrait/landscape HUD counter placement avoids side buttons.

| Shard | Gold fallback | Diamond |
|---|---:|---:|
| Common |25%|0%|
| Uncommon |40%|2%|
| Rare |55%|5%|
| Epic |70%|12%|
| Legendary |85%|25%|
| Mythic |100%|40%|
| Ancient |100%|55%|
| Divine |100%|75%|
| Void |100%|90%|
| Celestial |100%|100%|

For an already-Gold pet, the Gold bar is0% and the listed Diamond chance applies. These are ordered roll probabilities, not additive unconditional probabilities.

## Verification and evidence

| Evidence | Result / exact scope |
|---|---|
| tests/shard-system-results.json |379 assertions: migration, every mixed-class clone, stage odds, full bag, upgrade cost/capacity, exact rolls/multipliers, guarded calls, failed/exception/reentrant saves; cloned production modules, fake profiles/save stub. |
| tests/shard-drop-results.json |75 assertions: all ten physical drops, actual production pickup function, distance/owner/room restrictions, ten-capacity full bag, duplicate/save-failure/retry. Only roll outcomes forced for coverage. |
| tests/shard-rebirth-luck-results.json |101 assertions: actual production RebirthService retains shard counts and purchased capacity, save-candidate JSON/migration roundtrip; Luck cumulative upper-tier checks. |
| tests/shard-live-selection-results.json |Actual Studio button clicks on all ten shard choices; exact bars and correct case-sensitive model names. Client-only owned-count fixture; no grant or Forge RPC to live profile. |
| tests/shard-rpc-results.json |Actual Forge and merchant clicks through cloned production UI/server modules and transient remotes; fake profile and save stub. Celestial2→1, Normal Cat→Diamond, feedback scale observed; capacity10→15, Coins40K→0, one call, next button disabled. |
| tests/shard-layout-results.json |78 assertions at1542x756,750x323,568x262,390x780,320x568,1024x768. Buttons >=44px; shard row and bars reachable through scrollers; information/preview/footer gaps. Fixed canvases with production scaling, not physical touch certification. |
| tests/shard-hud-layout-results.json |395 assertions across five phone safe-area sizes, including new counter bounds/nonoverlap and original desktop restore regression. |
| tests/shard-asset-fetch-results.json |27 successful shard asset fetch callbacks; zero failures in Studio. |
| tests/shard-build-results.json |276 native archive/build property comparisons; all36 asset instances and shared CSG data preserved, all10 exact names/classes. |
| tests/shard-source-parity-results.json |All102 Studio Edit script classes/normalized source bytes match the final package. |
| tests/editable-hud-build-results.json |22,822 decoded authored GUI property checks in both artifacts;567 GUI nodes. |

Final artifact:16,719 instances /102 production script sources. `build/MainHUD.rbxm` and current GUI template include the editable ShardCounter. `references/shards-exact.rbxm` is the exact native shard backup. Runtime test objects are gone after returning to Edit. Normal Play may save ordinary progression or changes the user performs; isolated test operations do not grant/spend/reset the real account.

`tests/shard-captures/forge-phone.jpg` is the final750x323 fixed-canvas render inside the Studio window, using the production Sibling layer mode. Earlier review exposed an instruction/heading overlap and the short-screen footer conflict, both fixed; a test-only Global layer mode initially hid the shard behind its slot and was corrected to match the saved HUD. The final capture shows the pink Rare shard, clean headers and scrolling detail area. Diamond chance is reached by scrolling, above the fixed action.

## Limits and next step

Not published. A fresh published-game DataStore rejoin, physical phone/tablet touch, multiple concurrent players and natural long-session progression balance remain unverified. Save success/failure tests use detached candidates/stubs and JSON migration; they do not prove live backend outage behavior. Native reopening of the generated place is not claimed. The next release step is to save/review the intended Studio revision and test the published build when publication is authorized.

## Files and vault context

New runtime modules:ShardConfig,ShardUtil,ShardService,MutationForgeUI. Integrated:InventoryManager,UpgradeConfig/Service,MutationService,ServerMain,DungeonEngine,InventoryUIController,HubShopController,DungeonHUDController,FantasyHUDLayout. Build/package/native-merge tools and authored HUD export updated. Five existing source files were synchronized only for trailing newline parity.

Vault read:AI Instructions,Home,Master Index,Development Log; Fight a Pet Project Overview,Current Development State,Technical Decisions,Development Roadmap,Known Issues and Bugs,Systems/Mutation and Shards,Systems/Backpack and Capacity Upgrades; prior Ten Tier Egg Pipeline context. Original objective and current pasted ten-tier shard specification were read. This note and dated appendices in the relevant notes record the new state while preserving prior history/raw sources.

Related: [[Systems/Mutation and Shards]] · [[Systems/Backpack and Capacity Upgrades]] · [[Ten Tier Egg Pipeline 2026-10-22]].


## [2026-10-23] Deterministic mutation energy
Supersession:the RNG forging/probability sections of this earlier revision are replaced by deterministic MutationEnergy and infusion meters. Asset mappings, rare one-shard drops, stage/Luck weighting, bag capacity/costs and UI geometry remain. Historical RNG tests preserved under tests/shard-rng-baseline/. [[01 - Game Projects/Fight a Pet/Deterministic Mutation Energy 2026-10-23]]
