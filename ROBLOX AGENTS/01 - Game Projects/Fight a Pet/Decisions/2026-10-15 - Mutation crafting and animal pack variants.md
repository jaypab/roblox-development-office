---
type: decision
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---
# Mutation crafting and animal pack variants

## Context and problem
Authority: user asked to implement mutation crafting using the Gold and Diamond animal pack. In the follow-up choice, the user selected separate shards: Gold from normal rooms, Diamond from boss rooms. GDD P56–59 supplies the 50/25 recipes; old forge was a notice.

## Options
Reuse generic shards, recolor normal assets, or add typed balances with actual animal-pack variants. User selected typed balances; actual pack models satisfy the requested asset use.

## Decision
Accepted task implementation, 2026-10-15. Normal pet + 50 GoldShards → Gold; Gold pet + 25 DiamondShards → Diamond. The selected record is upgraded in place, preserving pet Id, species, rarity and inventory count. User explicitly chose Gold shards from normal rooms and Diamond shards from boss rooms. Configurable initial amounts: 10 Gold per normal clear, 5 Diamond per boss clear, collected as an additional physical pickup alongside unchanged general shards. Legacy Shards are not converted; profile version 2 migrates missing typed balances to zero and missing mutation to Normal. Typed shards survive defeat.

MutationService validates owned pet, exact next tier, live character, proximity within 25 studs of the forge, sufficient typed currency, no active run, no Garden assignment and no inventory/save operation in progress. It saves a detached candidate through existing lease-protected InventoryManager.Save before replacing the live profile; failed/throwing save keeps the live pet/balances. Duplicate stale target requests cannot apply a second upgrade. Gold/Diamond models come from ReplicatedStorage['animal pack'].Gold/Diamond for all nine hatchable species, normalized to existing mount sizes and stripped of executable scripts. Shared PetModelResolver supplies mount, Garden and viewport models. Gold=5x and Diamond=15x relative to Normal for damage, MaxHP and passive Garden increment; rarity/Power base formula otherwise unchanged.

The 10/5 pickup quantities are configurable implementation defaults, not an original GDD requirement. Diamond 15x is interpreted relative to Normal, preserving the preceding combat multiplier convention. Each recipe requires one selected pet, not additional duplicate pets. No rebirth, rarity-table or general Garden-level redesign is included.

## Rationale
A shared resolver ensures the same saved mutation is visible throughout mount, inventory and Garden flows. Detached saved candidates plus inventory locking avoid showing a successful craft before persistence accepts it. Existing general shard spending and legacy balances are preserved.

## Consequences and verification
Evidence: C:/roblox stuff/game/fight a pet/tests/mutation-crafting-results.json (90 passing checks); mutation-ui-results.json (4 controlled renderer checks); mutation-combat-regression-results.json (29 passing combat checks); tests/verify_mutation_build.py. Live session-only forge flow also produced Diamond Cat with 2250 HP / 270 damage from 50 Gold and 25 Diamond shards; screenshot inspected. Studio expected place 138632412329123 connected, 34 normalized source hashes match package; generated build/fightApet-current.rbxl has 15,965 instances and 34 verified script sources. Temporary test/profile-loader hooks removed; normal ServerMain enabled; editor returned to Edit. No publishing, saved root-place overwrite or test profile DataStore writes.

Persistence coverage: candidate serialization/restore and simulated success/failure/exception, not a fresh DataStore rejoin/service-outage round-trip. All 18 variant templates passed source-path/size/script-sanitization checks, but not a complete animation/riding audit of every variant. Garden asset and stat multipliers verified; the attempted timed live Garden observation was inconclusive while the player was in a run. Native touch/gamepad, concurrent players and published parity remain unverified. Next: test live isolated profile recovery and timed Garden generation, then review/save/publish the intended revision.

## Affected documentation
[[01 - Game Projects/Fight a Pet/Systems/Mutation and Shards]] · [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment]] · [[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth]] · [[01 - Game Projects/Fight a Pet/Current Development State]] · [[01 - Game Projects/Fight a Pet/Testing and Verification Log]]

## Supersession
Extends [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Hybrid radial combat]]: its damage multipliers remain; its temporary preservation of unmutated MaxHP now gives way to the crafting task's 5x/15x HP multipliers. Old baseline mutation/forge absence statements are historical. Raw Sources retained unchanged.


## [2026-10-15] session | Rare single-shard drops supersede bulk rewards
User explicitly rejected guaranteed 10-Gold/5-Diamond rewards and requested hard-to-obtain single shards, especially Diamond, with improvement at higher stages. Current implementation: successful rolls give exactly ONE shard; failed rolls create no typed pickup. Gold from normal rooms: chance=min(60%,20% + max(0,stage-1)*0.5 percentage points), reaching cap at stage 81. Diamond from boss rooms: chance=min(25%,5% + max(0,stage-5)*0.2 percentage points), reaching cap at stage 105. Higher stages raise probability, never stack size. Chances are implementation balance choices in src/MutationConfig.luau, not values specified by the GDD. Normal/boss source restrictions, recipe costs (50 Gold/25 Diamond), existing balances and shard retention are preserved; general shards and eggs are unchanged.

Verification: tests/mutation-drop-results.json contains 69 passing checks for probability boundaries, increasing/capped rates, seeded frequencies and both successful/failed room loot paths. Updated tests/mutation_crafting.server.luau rerun: 90 checks passed, including one-shard pickup assertions. tests/verify_mutation_build.py passed; generated build/fightApet-current.rbxl rebuilt (34 scripts, 15,965 instances); all 34 Studio source hashes matched the package. Test bootstrap removed, normal ServerMain enabled, Studio returned to Edit. No publishing or profile test DataStore writes. Natural player progression/time-to-craft balance remains unmeasured.
This explicitly supersedes this decision's earlier configurable guaranteed 10/5 drop defaults only. Crafting/assets/persistence decisions remain in effect.


## [2026-10-15] session | Economy scaling and rebirth
Extended/superseded where applicable by [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]. Current Garden interval/pause, Power stat formula, general Coins migration and rebirth behavior follow that newer user-authorized decision. Preserve this note as historical evidence; typed rare drops, mutation recipes, Index rewards and attack timing otherwise remain unchanged.



## [2026-10-16] session | Environment and full animal roster expansion
The model resolver now supports all 164 base species with dictionary-linked Gold/Diamond variants and exact 5x/15x dictionary-based stats. This extends the prior narrow friendly-pet mapping. Recipes and rare single-shard drops are unchanged.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]

