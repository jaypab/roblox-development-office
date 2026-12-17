---
type: decision
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-16
updated: 2026-10-16
tags:
  - roblox
  - project/fight-a-pet
---
# Environment and full animal roster expansion

## Context and problem
Source: user objective attachment C:/Users/user/.codex/attachments/2c4f7baf-b909-4207-b4b9-f55ab6553475/goal-objective.md and subsequent user chat. Expand map templates, full asset-pack economy/combat, mutations and ten rarity tiers. The references were images rather than Roblox room models, and the pack had no explicitly named holy/void/cosmic animals.

## Options
Import separate room assets versus build playable interpretations; user chose the latter. Leave new rarity tiers empty versus select current pack animals; the user approved the proposed Divine/Void trios and explicitly chose dragon/wyvern for Celestial.

## Decision
Approved in user chat on 2026-10-16: Divine CALADRIUS/PEGASUS/QILIN; Void MOTHMAN/Dullahan/GARGOYLE_BAT; Celestial CLASSICDRAGON/WYVERN. All ten tiers have species. The ten configured relative weights are 6000/2500/1000/400/90/10/1/0.5/0.1/0.01. Requested percentages total 100.0161%; rolling normalizes by 10001.61 at 1x Luck and boosts non-Common weights with Luck.

Generated PetDictionary and PetDictionaryBuilder scan all 164 Normal species and exact-name Gold/Diamond counterparts; no Normal species lacks a counterpart. FIREPHOENIX exists only in Gold/Diamond and is excluded from base hatch/spawn pools. GeneratePetDictionary.Generate() is the Studio regeneration utility; its generated 164-name snapshot is accompanied by a fresh scan on require. Hatching, dungeon pools, model resolution and base stats use the dictionary. Mutation HP/damage are dictionary base x 5 Gold/x 15 Diamond x existing Power factor. Models are centered and sized to a playable 4–10-stud longest dimension. Saved pet IDs/rarity labels/mutations and collection claim keys remain; current dictionary base stats can change the combat stats of older pets whose saved rarity label differs.

The supplied map expansion directory contained twelve PNGs only; the user explicitly authorized playable interpretations. All twelve images were inspected: Forest, Desert, Snow, Jungle, Lake, Cherry Blossom, Prehistoric, Titan Temple, Volcano, Abyss Ocean, Angels and Demons, Cosmic. StageGenerator v4 materializes 12 Standard/12 Boss templates in ServerStorage.MapTemplates; WorldBuilder installs them at startup, including in the separate generated build. Geometry is procedural, not imported Roblox room files or exact image replicas. Three-room retention, floor/pivots/barriers/exits and circular boss bounds remain. New scenery is non-colliding. Standard enemies unlock higher ranks with depth; every fifth stage uses Mythic–Celestial bosses based on biome/cycle difficulty. WorldAtmosphere now distinguishes Standard/Boss keys for shared theme names, preserving its 1.1-second blends.

Index expands from 27 to 492 species/variant entries. Rebirth ranks include the new tiers without changing rewards. Coin prices, shard recipes/rare single drops, gift/shop systems and uniform hatch animation remain. New rarity base stat factors Divine=8, Void=10, Celestial=12 are configurable implementation defaults.

## Rationale
One generated registry avoids manual per-asset paths and keeps base hatch/enemy pools separate from mutation visuals. Named rarity choices provide all ten live pools. Procedural themed templates preserve proven corridor/culling contracts while adding the requested references.

## Verification and consequences
Current evidence in C:/roblox stuff/game/fight a pet/tests: environment-expansion-results.json (6,165 server checks), environment-expansion-all-spawns-results.json (164 actual per-species dungeon waves), environment-expansion-client-results.json (241 previews/Index/24 lighting transitions). Total 6,570 passing behavior checks. environment-expansion-studio-parity-results.json adds 55 passing source/template/cleanup checks. verify_environment_expansion_build.py passed: 52 matching sources and 15,995 generated instances. Final Edit has 12 Standard/12 Boss version-4 templates. Production Main restored/enabled, all test/diagnostic/review objects removed, no profile DataStore test reads/writes, no publishing or root-place overwrite.

Unverified: low-end/touch performance, genuine concurrent players, natural end-game balance and fresh generated-file Studio launch. Some imported mount animation IDs emitted asset-access warnings; equip/model tests do not prove external clip playback. Next: private device/multiplayer review of maps and rarity/stat balance; grant or replace imported animation clips as needed before publication. See workspace ENVIRONMENT_ROSTER_EXPANSION_STATUS.md for complete file/read/evidence inventory.

## Affected documentation
[[01 - Game Projects/Fight a Pet/Systems/Dungeon Stages and Enemies]]; [[01 - Game Projects/Fight a Pet/Systems/Egg Rarity and Rewards]]; [[01 - Game Projects/Fight a Pet/Systems/Mutation and Shards]]; [[01 - Game Projects/Fight a Pet/Systems/Index and Collection Rewards]]; [[01 - Game Projects/Fight a Pet/Testing and Verification Log]].

## Supersession
Extends/supersedes the nine-species/seven-tier/27-entry portions of [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]], and the narrow model resolver scope of [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]]. Existing rare material drops, prices, currencies and uniform animations remain active. Historical snapshots and Raw Sources are preserved.


## [2026-10-16] audit | Generated dictionary metadata
The generated PetDictionary snapshot now includes all 164 species with assigned rarity, base HP/damage and exact Normal/Gold/Diamond paths. Fresh Studio module read-back validated every field/path against the live scan (tests/environment-expansion-generated-dictionary-results.json), confirming Divine 3, Void 3, Celestial 2. Final regenerated 52-source build and 55 Studio parity/cleanup checks passed.



## [2026-10-16] session | Pet selling and bulk cart
Extended with voluntary Merchant selling for the full catalog. Saved rarity labels determine sale prices; both mutation tiers apply their existing 5x/15x factors. User approved hatch-economy price tuning. Collection history is retained after selling. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]]
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]]

