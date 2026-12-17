---
type: design
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# Game Design Document

## Authority and locators
Source: [[Raw Sources/Documents/Fight a Pet/fight_for_pet_gdd.docx|original GDD]]; full extraction: [[01 - Game Projects/Fight a Pet/Research/GDD Text Extraction|GDD Text Extraction]]. P references below mean extracted OOXML paragraph indices, not rendered pages. This note preserves **Documented Design Intent**. It does not prove implementation. Later local specifications and observed departures are separate in [[01 - Game Projects/Fight a Pet/Technical Decisions|Technical Decisions]] and system notes.

## Identity and loop (P1–8)
Fight For Pet; Roblox; Hybrid Pet Simulator / Action Dungeon Crawler; Ancient Ruins with progressively scaling fantasy biomes. The player rides a pet as weapon and armor. Prepare by equipping the highest-tier mount and assigning other high-tier pets to Garden; push through combat; collect eggs/shards while only healing 10–15% per stage; extract; hatch, mutate duplicates, claim Index rewards and rebirth at the Power threshold. P8 permits automatic combat or manual clicks/auto-attack, without selecting one mode.

## Safezone and world (P9–19)
Ancient Temple hub with limited Garden slots for passive base Power, Mutation Station, Backpack Vendor and Index Board. Backpack starts at **3 unhatched-egg slots**, distinct from hatched pet inventory. Index rewards permanent Power multipliers for new pets. Infinite linear hallway stages use script-controlled barriers that drop immediately when cleared. Clearing a stage spawns a physical unhatched Egg and a cluster of Shards.

## Riding, damage and loss (P20–29)
Player is a passenger; mount provides weapon/armor. Maximum health is dictated entirely by pet rarity and tier. Enemy targeting/damage zones apply to the pet model. At mount zero health, the player is instantly teleported to Safezone, all backpack unhatched eggs are destroyed, and weightless-pouch mutation shards are retained.

## Original egg rarity table (P31–55)
| Rarity Tier | Drop Chance | Visual Indicator |
| --- | --- | --- |
| Common | 60% | White / Gray |
| Uncommon | 25% | Green |
| Rare | 10% | Blue |
| Epic | 4% | Purple |
| Legendary | 0.9% | Orange / Yellow |
| Mythic | 0.1% | Red / Black (Server Announcement) |
| Ancient | 0.01% | Custom Glowing Aura |

**Analysis, not a correction:** these values sum to 100.01%. Whether Drop Chance means egg rarity at collection or a hatch roll is not specified precisely. Current source differs; see [[01 - Game Projects/Fight a Pet/Systems/Egg Rarity and Rewards|Egg Rarity and Rewards]].

## Mutation (P56–59)
- Gold Pet: **1x Base Pet + 50 Gold Shards**, granting **5x Power/Health multiplier**.
- Diamond Pet: **1x Gold Pet + 25 Diamond Shards**, granting **15x Power/Health multiplier**.

The design says mutations solve inventory bloat and mentions duplicates in the loop; the recipes each consume one pet. Whether Diamond 15x is relative to base or Gold, how shard types drop, and effects on damage are unspecified. Do not infer recipes or multipliers.

## Rebirth (P60–63)
Requires a specific total Garden Power generation threshold, but no number is provided. Resets current stage access and Garden level. Permanently grants additional Garden placement slots and Backpack capacity; reward amounts and retained properties are unspecified.

## Retention and onboarding (P64–69)
30-Day Check-in escalates rewards, including **Rare Eggs on Day 7** and **Shard bundles on Days 15/30**. Playtime Gifts offer session rewards (examples **15m, 45m**) giving temporary potions or multipliers. First-five-minutes flow: hatch free **Cracked Ancient Egg** → equip starter → clear Stages **1–3**, collect **3 eggs** → full backpack **3/3**, barrier forces extraction → place **3 pets** in Garden so Power multiplies.

Open questions: how the three eggs become three Garden pets within the tutorial, how forced extraction interacts with extract-anytime rules, and whether Garden production is additive or multiplicative. See [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]].

## Relationship to later design files
[[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/references/specification.md|references/specification.md]] specifies 0.6-second server radial attacks, a 3-second extraction, cooldowns, remote names and the older seven-stage map. [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/references/world-environment-specification.md|references/world-environment-specification.md]] explicitly requires infinite Z-axis biomes and every-fifth circular boss rooms; [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/references/tiered-animal-specification.md|references/tiered-animal-specification.md]] requires five-enemy Normal-only waves and four tiers. Preserve these as later local design sources, not replacements silently applied to the original GDD.

Navigation: [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]]
