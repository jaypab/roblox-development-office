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
# Hybrid radial combat

## Context and problem
Authority: user's goal-objective.md, C:/Users/user/.codex/attachments/eafe4a9c-7a48-43ec-bde1-fc2f339aa540/goal-objective.md, read in this session. It requests hybrid pet attacks, mount-targeted enemies, boss warnings and client damage numbers. Existing baseline has radial combat with different timings and anchored imported animal rigs.

## Options
Retain old auto-only combat; replace imported rigs with physical Humanoid rigs; or add Humanoid health/MoveTo targets with the existing pivot adapter. Chosen adapter preserves current skinned assets and procedural animation while implementing requested direct chase. Physical rig conversion remains a separate change.

## Decision
Accepted implementation under the user's task authority, 2026-10-15. 15-stud ground aura, automatic pulse every 1 second, independent manual RequestAttack with server cooldown 1/3 second. Server accepts no target/damage/radius from clients. Damage uses existing rarity/Power base times Normal=1, Gold=5, Diamond=15 via pet.Mutation or pet.Variant; mutation crafting and HP balance are unchanged. Enemy Humanoid.Health is authoritative; HP attributes/cache mirror it. PetHealth and legacy HP are synchronized through MountManager.SetHealth. AI issues MoveTo toward MountRoot at a 0.1-second cadence; anchored skinned rigs retain a server pivot adapter. Melee <=5 studs, per-mob 1.5-second cooldown and 0.3-second pause; Attack animation is attempted if present. Boss freezes for a 1.5-second, locked 20-stud-radius red warning; an undodged hit deals ceil(MaxHP*0.4). Next cast is scheduled 6–8 seconds after resolution.

## Rationale
Shared server pulse keeps auto/manual validation and isolated room filtering identical. Ground-radius filtering after a widened overlap sphere reaches tall animals and excludes hitbox-edge overlaps outside the visible ring. Client-only attachments, particles, sounds, GUI and warning disks avoid server visual parts. Floating numbers rise 5 studs/fade over 0.8 seconds and are capped at 64 active entries per client.

## Consequences
Verified scope is controlled one-client Studio fixtures and build/source inspection. Physical touch/gamepad, adverse network, concurrent real-player isolation, full natural dungeon progression, published parity, and broad terrain/obstacle navigation remain unverified. Direct chase intentionally replaces pathfinding for active combat; do not reuse the historical EnemyNavigation test as combat acceptance. No claim of publication or saved root-place parity. Studio edits remain in the open editor; generated build is build/fightApet-current.rbxl.

## Verification
Evidence: C:/roblox stuff/game/fight a pet/tests/combat-system-results.json (29 server checks), combat-feedback-results.json (11 client checks), combat-stress-results.json (3 client checks); tests/verify_combat_build.py; build/scripts.json. Connected Studio fb29eac7-083e-4c57-92c0-41b2fb3cd068, PlaceId 138632412329123, GameId 10770940074. Isolated Studio tests used generated session-only profiles, without profile Load/Save calls; normal-startup smoke used a temporary Load override returning session-only profiles. Test hooks removed and normal ServerMain restored/enabled. All 31 normalized Studio source hashes match the package. Generated place has 15,959 instances, 31 verified script sources and all 3 new combat remotes. No publishing or profile DataStore writes.
Initial test setup incorrectly checked movement inside an attack pause; fixture corrected and rerun. Client observer initially ran before aura initialization and incorrectly expected Destroy to clear Adornee references; corrected to wait for the aura and inspect destroyed GUI/attachment Parent. Final result files all pass.

## Affected documentation
[[01 - Game Projects/Fight a Pet/Current Development State]] · [[01 - Game Projects/Fight a Pet/Systems/Pet Riding and Combat]] · [[01 - Game Projects/Fight a Pet/Systems/Dungeon Stages and Enemies]] · [[01 - Game Projects/Fight a Pet/Testing and Verification Log]] · [[01 - Game Projects/Fight a Pet/Technical Decisions]]

## Supersession
Replaces combat timing/health details of the historical 2026-10-15 baseline for this local implementation. The working-name/evidence-boundary decision remains in force. Raw Sources snapshots are unchanged.


## [2026-10-15] supersession | Mutation crafting
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]] extends the damage multiplier implementation to mutation MaxHP and Garden generation, and adds actual variant assets/crafting. The prior statement that mutation HP remained unchanged is historical to the combat task; combat timing/routing remains in force.


## [2026-10-15] session | Economy scaling and rebirth
Extended/superseded where applicable by [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]. Current Garden interval/pause, Power stat formula, general Coins migration and rebirth behavior follow that newer user-authorized decision. Preserve this note as historical evidence; typed rare drops, mutation recipes, Index rewards and attack timing otherwise remain unchanged.

