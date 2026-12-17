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
# Economy scaling and rebirth

## Context and authority
The active Codex goal specifies one-second hub-only Garden generation, proportional Power-scaled mount stats and dual Power/rarity rebirth gating. The user's latest response explicitly keeps pets, requests Coins and +1 Garden slot per rebirth, and rejects backpack rewards.

## Decision
Latest user instructions retain all pets and Garden assignments, convert the general Shards currency to Coins, and grant exactly +1 Garden slot per rebirth. No backpack slot reward is granted; purchased BackpackLimit is retained and upgrades remain in the shop. Power resets to zero; Coins, GoldShards, DiamondShards, eggs and Index discovery/claim rewards are retained. Profile schema v4 migrates the old general Shards balance once into Coins, preferring existing Coins if both fields exist. Gold/Diamond shards remain distinct mutation materials with the existing rare single-shard normal/boss drop rules and 50/25 crafting costs.

PowerService now counts elapsed hub seconds at a 1-second interval and applies the existing mutation-weighted Garden output and additive Index bonus. All dungeon states pause income immediately through InDungeon/InRun plus active-session checks. Failed extraction stays paused; successful extraction/defeat/end clears the flags. Dungeon time never catches up as income. The HUD displays red (Paused) feedback. EconomyConfig.ScalingFactor defaults to 1000; active Health and Damage equal rarity-adjusted base stat * mutation multiplier * max(1, Power/ScalingFactor). CombatValidator and PetMountClient use the shared calculation. Mount stats and replicated attributes refresh on hub income without rebuilding the model, preserving current health fraction, and shrink on rebirth.

Rebirth 1 requires 1,000,000 Power and an owned Epic-or-higher pet; Rebirth 2 requires 10,000,000 and Legendary-or-higher. Ownership includes Garden pets but excludes historical Index discoveries without current ownership; mutation does not increase rarity. The initial balancing configuration uses 100,000,000 + Ancient for tier 3, then tenfold Power increases with Ancient thereafter. The tier-3/continuation defaults and ScalingFactor are configurable implementation choices. Rebirth saves a detached candidate under the existing inventory lock before swapping live progress. Busy/run/dead/stale requests and failed/throwing saves reject without consuming pets or progress. The UI displays Power and Required Rarity (Owned: Yes/No), missing requirements red, and a second confirmation describing the Power reset. Logical Garden capacity is 4 + Rebirths; physical beds grow to the current 100-pet inventory limit.

## Alternatives and rationale
The user selected pet retention over reset/consumption and Garden-only capacity rewards over the GDD's backpack reward. Separate general Coins preserve the approved rare mutation-material economy. Current ownership prevents historical discoveries from granting eligibility after a pet is gone. Shared stat math keeps client display and authoritative combat consistent; detached save candidates prevent failed rebirth requests from partially resetting progress.

## Verification
Current evidence: tests/economy-rebirth-results.json (88 checks), economy-mutation-results.json (90), economy-drops-results.json (69), economy-index-results.json (95), economy-live-results.json (22), economy-combat-results.json (32): 396 passing checks. Live normal-entrypoint fixture measured three consecutive 1-second Power increments, a 2.4-second dungeon pause, resumed extraction income, actual RequestRebirth rejection/confirmation, retained pets/currencies, +1 Garden capacity and a Coin-funded shop backpack upgrade. Functional radial pulses dealt 36 then 72 actual enemy Humanoid damage at Power 2000 then 4000, with MaxHP 600 at 4000. Rebirth UI screenshot was inspected.

tests/verify_economy_build.py passed: generated build/fightApet-current.rbxl contains 15,978 instances and 42 verified source scripts. tests/economy-studio-parity-results.json records all 42 normalized Studio/package hashes matching, normal ServerMain enabled, and temporary control/source backup removed (44 checks). Connected Studio place 138632412329123 was returned to Edit. Isolated profiles and mocked saves avoided profile DataStore reads/writes. No publication or overwrite of root fightApet.rbxl.

## Limitations and next action
Unverified: actual DataStore save/rejoin and service-outage recovery, concurrent real players, native touch/gamepad, adverse networking and natural progression/time-to-rebirth balance. Saved-candidate serialization, simulated failures and one-client Studio execution do not establish those outcomes. Next: exercise isolated real profile recovery and measure progression balance before publication.

## Supersession and affected notes
Supersedes the older 10-second/always-active Garden loop and capped additive Power stat formula in earlier implementation notes. Supersedes the GDD's rebirth backpack reward and historical statement that rebirth is unimplemented. Extends [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Pet Index collection rewards]], [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]] and [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Hybrid radial combat]]; their historical evidence is preserved. Index bonuses and rare typed-material recipes/drops remain unchanged. Raw Sources are immutable and untouched.


## [2026-10-16] session | Check-in and playtime gifts
Extended by [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]]: schema v5 persists check-in/playtime/boost state, retained on rebirth. Timed Garden generation multiplies existing Index-adjusted output by 2 while active; dungeon pause and existing mount formula/retention/slot rules remain unchanged. Older v4 evidence remains historical.



## [2026-10-16] session | Multi-hatch and Upgrades vendor
Extended by [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]: schema v6, explicit Coin/banked batch hatches, future Mythic GRIFFIN and saved 50-level vendor paths. The former eight-slot cap/direct hatch UI is superseded; Garden-only rebirth reward, pet/reward retention and timed Garden boost rules remain unchanged. Current isolated backend evidence is stronger than the historical mocked-save evidence; preserve the original verification boundaries for that revision.



## [2026-10-16] session | Garden entities and rarity Power
Mutation-only base PPS is superseded by [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Garden entities and rarity Power]]. Existing one-second hub cadence, Index/gift multipliers, dungeon pause, mount scaling, retention and +1 Garden-only slot remain.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Garden entities and rarity Power]]



## [2026-10-16] session | Numbered Garden throne states
The former uncapped +1 Garden slot per rebirth is capped at 12 by the newer user specification in [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Numbered Garden throne states]]. Rebirths 1–8 unlock thrones 5–12; later rebirths add no Garden slot. Backpack shop-only and pet/reward retention remain.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Numbered Garden throne states]]

