---
project: Fight a Pet
type: decision
status: verified-targeted
updated: 2026-10-23
---

# Deterministic mutation energy - verified local

## Context and decision

The latest user specification (`attachments/992e2439-32e9-4bbc-ac28-46e8691d196f/pasted-text-1.txt`) replaces flat Gold/Diamond chance rolls with saved energy per pet. The previous RNG option could consume a shard without progress; the user explicitly selected deterministic infusion. That earlier forging decision is superseded. Dungeon rarity RNG is intentionally retained because the same specification explicitly preserves stage/Luck drops.

## Implemented behavior

- One owned shard per action adds the exact configured energy to the selected pet. Energy is stored in `MutationEnergy`, normalized lazily on migration, snapshot/read and saved writes. Schema v11 remains; no profile wipe or conversion of existing shard balances/upgrades.
- Normal pets cross their Gold requirement deterministically. Gold cost is subtracted and overflow carries into Diamond. Both thresholds can be crossed in one action. Diamond is terminal: its remaining energy is capped to0 and further infusion is rejected without consuming a shard. Energy beyond final Diamond capacity is capped as specified; it is not transferred to other pets.
- Existing Normal/Gold pets without energy initialize at0; existing Diamond pets remain terminal. Unknown pet rarity uses Common requirements. Non-finite, negative and invalid saved energy safely defaults to0.
- Ownership, finite shard counts, selected rarity, garden/locked/restricted pets, profile locks/saving/wiping, temple/run/range restrictions and existing0.75s remote throttle are retained/enforced. Shard deduction, energy and final mutation commit together only after save success. Failure or exception leaves the live pet/shards unchanged.
- Promotion uses existing model lookup, Index discovery, mutation stat calculation (Gold5x / Diamond15x), mounted-pet re-equip on changed mutation and authoritative state sync/HUD pet counts. Partial infusion retains the current model/stats.
- Forge bars now show saved energy plus selected-shard preview. Solid fill is saved charge; pale fill is the prospective charge. Gold completion, Diamond overflow, ready actions, no-pet/no-shard/locked and terminal states are distinct. Charge changes tween; pet viewport promotion pulse reaches1.25 versus1.05 for ordinary infusion and survives viewport rebuilding.
- All existing frame/scroller/footer geometry, Sibling layering, ThematicUITheme bindings, original shard assets/pivot fitting, dungeon drops/weights and backpack upgrades are preserved. Backpack remains10+5*level, maximum260 at50 levels. The action uses one shard; no batch UI was added.

| Rarity | Shard energy | Gold requirement | Diamond requirement |
|---|---:|---:|---:|
| Common |10|30|75|
| Uncommon |20|50|125|
| Rare |35|90|225|
| Epic |60|150|375|
| Legendary |100|250|625|
| Mythic |175|425|1050|
| Ancient |300|700|1750|
| Divine |500|1100|2750|
| Void |850|1700|4250|
| Celestial |1500|2500|6000|

Example: a Normal Common pet infused with a Legendary shard gains100 energy, becomes Gold and retains70 toward its75-energy Diamond requirement. A subsequent Common shard reaches Diamond. A single Celestial shard upgrades that Normal Common pet directly to Diamond.

## Requirement-by-requirement completion audit

| Requirement | Current evidence |
|---|---|
| Exact energy table, rarity thresholds and Common fallback; remove mutation RNG | Shared ShardConfig tables/projector and MutationService inspected;1036 production service assertions include all10x10 Normal/Gold combinations and every threshold boundary. Mutation RNG function/table/Random field removed. Dungeon-only Weights/Odds/Roll wrappers remain unchanged. |
| Persistent per-pet energy and legacy defaults | InventoryManager New/Migrate/Save/Snapshot integrated; service tests cover missing fields, existing energy, invalid values and independent pets.20 additional persistence assertions execute actual production Load/Save with only datastore transport replaced by an in-memory UpdateAsync adapter. |
| Gold overflow, single-action Diamond, terminal protection | Exact boundary cases and repeated infusions pass. Actual Studio button sequence:Normal10,Normal20,Gold25,Diamond0. Terminal click left final spare Celestial shard unchanged. |
| Atomic save, ownership/restrictions/cooldown | Failed/exception/reentrant service saves preserve pet/shard/energy. Actual Save retry stores energy once; saved charge survives release/reload and rebirth. Unchanged production CombatValidator accepts first, rejects immediate repeat, accepts after0.75s. |
| UI current/preview charge and dynamic action labels | All10 real shard-button selections checked for exact model, labels, preview fills and Infuse/Forge actions.47 assertions validate RPC/selection evidence. Final182 UI assertions include exact current/preview fills, Gold/terminal/no-pet/no-shard/locked states, active tween interpolation, stable rerender and settled saved value. |
| Pulse/fill animation and 3D previews | Four live RPCs recorded actual intermediate fill changes. Partial pulses about1.05; Gold/Diamond pet viewport pulses reached1.25. Pulse holder is retained when the pet model changes. Actual shard/pet viewport templates remain. |
| Six responsive layouts and preservation mandates |182 checks include1542x756,750x323,568x262,390x780,320x568,1024x768, charge-label TextFits,44px touch targets, reachable rows/bars and header/footer clearance. Baseline picker/button geometry matches within0.1px in all six cases.96 production sources unchanged; six intentional integrations differ. |
| Drop, bag and native asset preservation | Current75 drop/pickup regression assertions passed. Existing10-to260 merchant capacity/cost tests retained in1036 service suite.276 archive/build comparisons preserve all36 shard nodes and native shared CSG data. |
| Deliverable/build and cleanup | Final package102 sources, separate place16,719 instances, unchanged567-node authored HUD,22,822 decoded GUI checks. Final Studio Edit source parity and fixture removal recorded separately. No publication. |

## Evidence files and changed artifacts

All paths below are relative to `C:/roblox stuff/game/fight a pet`:

- `tests/shard-system-results.json`:1036 passed server assertions; fake profiles/save stub.
- `tests/shard-energy-persistence-results.json`:20 actual Load/Save/reload/rebirth checks using an isolated memory datastore adapter, including retry and simulated failure. Initial fixture forgot to return its fake character to the Forge after rebirth; position was corrected and the complete test rerun passed. No production change was made for that fixture mistake.
- `tests/shard-rpc-results.json`, `tests/shard-live-selection-results.json`, `tests/shard-energy-ui-verification-results.json`:live button/RPC records and47 independent assertions. RPC fixture uses fake profiles and a save stub; real handler throttle is checked separately in `tests/shard-energy-cooldown-results.json`.
- `tests/shard-layout-results.json`:182 assertions, fixed-canvas production controller/scaling exercises rather than physical-device certification.
- `tests/shard-drop-results.json`:75 current pickup/drop assertions; only roll outcomes forced for coverage.
- `tests/shard-energy-preservation-results.json`:96 unchanged sources and six-case baseline layout comparison.
- `tests/shard-source-parity-results.json`, `tests/shard-build-results.json`, `tests/editable-hud-build-results.json`:final source/asset/artifact checks.
- `tests/shard-captures/energy-charge-phone.jpg`:scaled750x323 preview in the Studio window, showing saved10/30 and selected+10 preview; not a hardware phone capture.
- Previous RNG test scripts/results are preserved in `tests/shard-rng-baseline/`. Earlier status notes/PDF remain historical evidence of the superseded RNG revision.

Changed runtime sources:ShardConfig,MutationService,InventoryManager,MutationForgeUI,InventoryUIController,ServerMain. No ShardUtil,ShardService,DungeonEngine,UpgradeConfig/UpgradeService,drop-weight,asset mapping or saved HUD geometry changes. Current place and standalone HUD builds refreshed.

## Consequences, limits and next step

Every accepted infusion makes predictable progress until terminal Diamond. A high-energy shard may intentionally cap at Diamond, as required. Existing saved charge is pet-specific and survives ordinary persistence/rebirth. The old probability balance should no longer be used to estimate mutation progression.

Local Studio verification is complete at the scopes above. No game publication, fresh published-game DataStore roundtrip, real service outage, concurrent clients or physical-device touch test is claimed. No admin currency/pet grants or progress resets were performed. Normal Play can save ordinary account progression/default migration.

Logical next step: player review of the infusion progression, then publication and published-device/backend verification when authorized. Root saved place was not overwritten; the separate generated build is `build/fightApet-current.rbxl`.

## Vault context consulted

Read AI Instructions, Home, Master Index and recent Development Log entries; latest Fight a Pet Project Overview, Current Development State, Technical Decisions, Development Roadmap, Known Issues and Bugs, Mutation and Shards, Backpack and Capacity Upgrades; Decision Record Template and the current code/test evidence. Project implementation is separated from shared knowledge. Original raw sources are preserved.

## Supersession and affected documentation

Supersedes only the RNG forging part of [[Ten Tier Mutation Shards 2026-10-22]]. That note receives a reciprocal update. Drop rarity weighting, shard asset mapping, bag upgrades and existing UI geometry remain current. Related: [[Systems/Mutation and Shards]], [[Systems/Backpack and Capacity Upgrades]], [[Current Development State]], [[Technical Decisions]].


## [2026-10-23] Accepted extension
The subsequent user specification supersedes the single-shard-only limitation, placeholder station and viewport-only promotion effect. Deterministic energy values/thresholds, saved per-pet charge and preservation remain. Batch Auto-Fill/Clear, exact Shiny Machine binding and verified5.6-second client cinematic are documented in [[01 - Game Projects/Fight a Pet/Shiny Machine Batch Forge 2026-10-23]]. Earlier evidence is retained as history.
