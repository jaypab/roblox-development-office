---
type: source-analysis
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# GDD Text Extraction

## Provenance and method
Source: [[Raw Sources/Documents/Fight a Pet/fight_for_pet_gdd.docx]]. SHA-256: 15d9ccf508d768967428df735660535cc74a9bbca6aece71dfebe231bcc6793c. Original location: C:/Users/user/Downloads/fight_for_pet_gdd.docx. Inspected 2026-10-15 using read-only ZIP decompression and word/document.xml paragraph/text extraction, including table cells. No embedded image references or tracked insertions/deletions were detected in document.xml. Layout was not rendered; page numbers, comments, headers and footers were not assessed. The paragraph text below is an extraction, not a replacement original. Source paragraphs preserve the spelling, percentages and wording; analysis belongs in [[01 - Game Projects/Fight a Pet/Game Design Document|Game Design Document]] and [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]].

## Paragraph 1
Game Design Document: Fight For Pet

## Paragraph 2
Platform: Roblox

## Paragraph 3
Genre: Hybrid Pet Simulator / Action Dungeon Crawler

## Paragraph 4
Visual Style: Ancient Ruins, progressively scaling fantasy biomes

## Paragraph 5
1. Executive Summary

## Paragraph 6
Fight For Pet combines the visual prestige and passive economy of a Roblox pet simulator with the high-stakes, fast-paced action of a linear dungeon crawler. Players ride their collected pets into battle, using them as living weapons to clear sequential stages. The core tension relies on a "push-your-luck" extraction mechanic: players must extract to the Safezone before their backpack fills or their pet's health depletes, as dying results in the loss of all unhatched eggs from that run.

## Paragraph 7
2. Core Gameplay Loop

## Paragraph 8
1. Prepare: Equip the highest-tier pet as a mount and assign remaining high-tier pets to the Garden to generate passive Power.2. Push: Enter the linear combat stages, clearing enemy waves automatically (or via manual clicks/auto-attack) to reach the end-stage egg.3. Collect & Survive: Grab the egg and mutation shards. Survive the continuous health attrition (only 10-15% heal per stage).4. Extract: Use the "Return to Ranch" function before the backpack is full or the mount is killed.5. Upgrade: Hatch eggs, mutate duplicates using shards, claim Index rewards, and Rebirth when the Power threshold is met.

## Paragraph 9
3. World & Level Architecture

## Paragraph 10
The Safezone (Ancient Temple Hub)

## Paragraph 11
The central hub where all non-combat activities occur.

## Paragraph 12
The Garden: A limited-slot zone where players place pets to generate passive base Power.

## Paragraph 13
Mutation Station: The crafting area for upgrading pets to Gold and Diamond tiers using Shards.

## Paragraph 14
Backpack Vendor: An upgrade shop where players spend currency to increase their maximum unhatched egg capacity (starts at 3 slots). Note: The backpack is strictly for carrying unhatched eggs during a dungeon run, separate from the hatched pet inventory.

## Paragraph 15
Index Board: A collection log rewarding permanent Power multipliers for discovering new pets.

## Paragraph 16
Linear Combat Stages

## Paragraph 17
An infinite hallway design separated by script-controlled barriers.

## Paragraph 18
Stage Transitions: Frictionless entry. Barriers drop immediately upon clearing the previous stage.

## Paragraph 19
Loot Phase: Clearing a stage spawns the physical unhatched Egg and a cluster of Shards.

## Paragraph 20
4. Combat & Entity Mechanics

## Paragraph 21
Pet Riding System

## Paragraph 22
The player acts as a passenger; the pet is the physical weapon and armor.

## Paragraph 23
Health Pool: The maximum health is dictated entirely by the equipped pet's rarity and tier.

## Paragraph 24
Hitboxes: Damage zones and enemy targeting apply directly to the pet's model.

## Paragraph 25
The Extraction Penalty

## Paragraph 26
If a mount's health reaches zero:

## Paragraph 27
The player is instantly teleported to the Safezone.

## Paragraph 28
All unhatched eggs currently stored in the Backpack are permanently destroyed.

## Paragraph 29
Mutation shards (stored in a separate, weightless currency pouch) are retained.

## Paragraph 30
5. Economy & Progression

## Paragraph 31
Egg Rarity Table

## Paragraph 32
Rarity Tier

## Paragraph 33
Drop Chance

## Paragraph 34
Visual Indicator

## Paragraph 35
Common

## Paragraph 36
60%

## Paragraph 37
White / Gray

## Paragraph 38
Uncommon

## Paragraph 39
25%

## Paragraph 40
Green

## Paragraph 41
Rare

## Paragraph 42
10%

## Paragraph 43
Blue

## Paragraph 44
Epic

## Paragraph 45
4%

## Paragraph 46
Purple

## Paragraph 47
Legendary

## Paragraph 48
0.9%

## Paragraph 49
Orange / Yellow

## Paragraph 50
Mythic

## Paragraph 51
0.1%

## Paragraph 52
Red / Black (Server Announcement)

## Paragraph 53
Ancient

## Paragraph 54
0.01%

## Paragraph 55
Custom Glowing Aura

## Paragraph 56
Mutation System

## Paragraph 57
Solves inventory bloat by upgrading base pets into powerful variants.

## Paragraph 58
Gold Pet: Requires 1x Base Pet + 50 Gold Shards (Grants 5x Power/Health multiplier).

## Paragraph 59
Diamond Pet: Requires 1x Gold Pet + 25 Diamond Shards (Grants 15x Power/Health multiplier).

## Paragraph 60
Rebirth System

## Paragraph 61
Requirement: Reach a specific total Garden Power generation threshold.

## Paragraph 62
Cost: Resets current stage access and Garden level.

## Paragraph 63
Reward: Permanently grants additional Garden placement slots and Backpack capacity.

## Paragraph 64
6. Retention & Onboarding

## Paragraph 65
Daily Hooks

## Paragraph 66
30-Day Check-in: Escalating daily rewards yielding Rare Eggs on Day 7 and Shard bundles on Days 15/30.

## Paragraph 67
Playtime Gifts: Session-based rewards (e.g., 15m, 45m) granting temporary potions or multipliers.

## Paragraph 68
The First 5 Minutes (Tutorial Flow)

## Paragraph 69
1. Spawn: Hatch free "Cracked Ancient Egg".2. Equip: Mount the starter pet.3. Push: Clear Stages 1-3, collect 3 eggs.4. Block: Backpack full (3/3), barrier forces extraction.5. Hook: Place 3 pets in Garden, Power multiplies.

Navigation: [[01 - Game Projects/Fight a Pet/Research and References|Research and References]]
