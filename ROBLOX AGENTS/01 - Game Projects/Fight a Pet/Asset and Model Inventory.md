---
type: inventory
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# Asset and Model Inventory

## Local inventory and preserved originals
Complete filenames, hashes and inspection depth: [[01 - Game Projects/Fight a Pet/Research/Source Inventory|Source Inventory]]. No original assets were moved, renamed or modified.

| Artifact | Established | Limitation |
| --- | --- | --- |
| fightApet.rbxl | Exists,124,792 bytes from file metadata | Read returned EPERM; binary contents uninspected |
| [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/build/fightApet-current.rbxl\|build/fightApet-current.rbxl]] | Readable binary;15,955 instances,30 scripts; streamed Workspace boolean true | Partial property decoder; no fresh Studio load/runtime |
| [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/references/fightApet.original.rbxl\|references/fightApet.original.rbxl]] | Readable backup;79 instances; no source-bearing scripts/remotes | Historical backup, not proof current game lacks systems |
| ReplicatedStorage.animal pack in generated build |15,195 nodes;10,260 Bones;328 Animations; Normal/Gold/Diamond groups present | Counts include nested models; eligible gameplay rigs are separately filtered |
| Friendly PetModels | Cat, Bunny, Wolf, Lion, Bear, GRIFFIN, T-Rex, CLASSICDRAGON, Chupacabra | Presence does not prove every animation/mesh loads in current account |

## Exports and references
Nine build pet JSON exports, references/Chupacabra-studio.json and pet-bone-layouts.json are preserved. Massive Animal Pack, Ride A Pet and Simulator HUD JSON exports and reference Luau scripts are archived as reference evidence; their entire content was not deeply reviewed. Their original .rbxm/.rbxl assets outside this game directory were not ingested or executed. Original license/permission documentation is Unknown; accessibility and provenance are not usage authorization. No new asset-rights assertion is made.

Current enemies use authored procedural animation in EnemyMotion/EnemyAnimator. Friendly mounts use PetAnimationConfig/PetAnimator; Chupacabra can use uploaded Walk101839855521067. Source comments/report claims describe inaccessible original tracks; saved tests observed zero-length original Idle in some contexts. They do not establish current account access or a new upload.

## Images actually viewed
- [[Raw Sources/Screenshots and Videos/Fight a Pet/2026-10-15 baseline/references/map ref.png|references/map ref.png]] — schematic Shop/Enhancement → Safezone/Ranch → stages1–7; historical layout reference.
- [[Raw Sources/Screenshots and Videos/Fight a Pet/2026-10-15 baseline/build/world-environment-preview.jpg|build/world-environment-preview.jpg]] — contact sheet labeled Ancient Temple/8 Gardens, Stage5/Ruin, Stages6–9/Desert, Stage10/Oasis. Shows courtyard plots, rectangular desert room and circular arenas. This is screenshot evidence, not direct current scene inspection.
- [[Raw Sources/Screenshots and Videos/Fight a Pet/2026-10-15 baseline/build/tiered-boss-wave.png|build/tiered-boss-wave.png]] — stage35 boss/standard composition shown in one frame; see [[01 - Game Projects/Fight a Pet/UI and HUD Inventory|UI and HUD Inventory]].

Other preview-temple/ruin/desert/oasis images and references/world-reference-sheet.jpg were archived but not separately visually inspected; do not infer their contents from filenames. No videos or audio files were found in the game directory. Sound/texture/mesh/animation ID strings can exist in code/models without proving playback or asset permission.

Back: [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Technical Architecture|Technical Architecture]]


## [2026-10-16] session | Environment and full animal roster expansion
Generated PetDictionary and PetDictionaryBuilder scan all 164 Normal species and exact-name Gold/Diamond counterparts; no Normal species lacks a counterpart. FIREPHOENIX exists only in Gold/Diamond and is excluded from base hatch/spawn pools. GeneratePetDictionary.Generate() is the Studio regeneration utility; its generated 164-name snapshot is accompanied by a fresh scan on require. Hatching, dungeon pools, model resolution and base stats use the dictionary. Mutation HP/damage are dictionary base x 5 Gold/x 15 Diamond x existing Power factor. Models are centered and sized to a playable 4–10-stud longest dimension. Saved pet IDs/rarity labels/mutations and collection claim keys remain; current dictionary base stats can change the combat stats of older pets whose saved rarity label differs.

All twelve local map PNG references were visually inspected and interpreted as procedural geometry; no room .rbxm files were present. The original files were read only. Current source/live counts supersede the old nine-friendly-model runtime scope, while historical asset exports remain intact.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]



## [2026-10-16] query | Expanded pet animation coverage
User asked whether all expanded pets adopt idle/walk/attack. Current read-only Play hierarchy audit found 164 Normal species with Idle and Walk Animation children on each, zero Attack clips, and only nine custom mount profiles (PetAnimationConfig). Source inspection: EnemyAnimator/EnemyMotion provide procedural idle/walk for dungeon animals. MountManager/PetAnimator use nine custom species profiles; other mounts attempt imported Idle/Walk clips, with prior observed access warnings, so full mount playback is not established. EnemyAnimation.Attack only loads an Attack child if present; none exists in the Normal pack. Player mount attacks currently use radial/impact VFX without a skeletal attack hook. Expansion/equip success does not establish full animation coverage. Evidence: C:/roblox stuff/game/fight a pet/tests/pet-animation-coverage-audit.json and current sources. No gameplay code or current Play state was changed; no new playback test was run. Next: extend mount idle/walk coverage and implement suitable skeletal attacks across rig families if requested.

