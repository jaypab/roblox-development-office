---
type: log
scope: project
project: Upgrade Your Robot
status: draft
created: 2026-10-27
updated: 2026-10-30
tags:
  - roblox
  - project/upgrade-your-robot
---

# Open Questions

These questions are unresolved, not requirements. Discuss incrementally; the user requested more questions later and intends to provide references.

| Priority | Question | Why it matters |
| --- | --- | --- |
| Resolved, 2026-10-30 | Dungeon drops are only coins/cash. Parts are rolled and modified at the base, not dropped. | Replaces the earlier coins/materials and direct-part-drop possibilities |
| Later | The piloted robot uses equipped parts. How do visible replacement, size compatibility and attachment rules work? | Defines robot customization and asset requirements |
| Later | Are power and damage one stat or separate stats? | Prevents ambiguous equipment comparisons |
| Later | Which stats can each part grant, and how do they combine? | Defines progression and balancing |
| Later | How does the weapon slot interact with the two arms? | Defines equipment compatibility |
| Later | What happens when a slot is replaced or unequipped? | Defines inventory and equipment behavior |
| Later | What are the initial challenge, longer-term goal and loss conditions? | Defines motivation and progression |
| Later | What audience, devices, camera and multiplayer experience are intended? | Defines scope and controls |
| When development files are needed | Where are the Studio project, scripts and assets stored? | Avoids assuming the vault or chat workspace contains the game |

[[01 - Game Projects/Upgrade Your Robot/Project Overview]] · [[01 - Game Projects/Upgrade Your Robot/Game Design Document]]

## New open decisions — 2026-10-30
1. Resolved scope: race bonuses boost robot stats while piloting. Open: how do they combine with equipped-part stats?
2. Which race acquisition/selection mechanics should be adopted from REF-001/002? Roster, odds, rolling, stars, pity and paid slots are not yet approved.
3. How are starter robot and starter parts obtained? Is more than one robot owned?
4. Resolved: both automatic and manual attacks. Open: aiming, range, targeting, cooldowns, attack overlap and whether special abilities exist.
5. Modification is at the base. Is swapping already owned/equipped parts allowed in the dungeon, or must all loadout changes also happen at the base?
6. Resolved: defeat every enemy to unlock the next stage; robot defeat returns the player to base with all earned cash retained. New attempts start at Stage 1. Open: stage transition, robot recovery, and separate pilot defeat/dismount/voluntary exit/disconnect rules.
7. Is the pilot visible seated in/on the robot, hidden inside a cockpit, or represented another way?
8. The references show multiple guns but the design has one weapon slot. Does that slot represent one weapon or a combined weapon assembly?

Confirmed dungeon/riding decisions: [[01 - Game Projects/Upgrade Your Robot/Decisions/2026-10-30 - Pilot races and customizable robot dungeon loop]].
## Next base-system questions
- Resolved: rolling costs nothing. Open: which currency and how much does buying a displayed part cost?
- Resolved: one roll refreshes all seven displays; rarity is randomly rolled based on luck.
- Does modification mean equipping/swapping parts, improving part stats/levels, rerolling stats, or some combination?
- How are unwanted or duplicate parts handled?

## Part rarities confirmed — 2026-10-30
Common → Uncommon → Rare → Epic → Legendary → Mythic → Ancient → Divine → Secret.
Rarity is now confirmed random and luck-based. All seven displays refresh together and rolls are free. Purchase pricing, numerical odds, stat differences and duplicate handling remain open. These part tiers do not define pilot race tiers.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot part rarity tiers]].

## Display lifecycle and skill tree — latest questions
Confirmed: a part stays displayed until rerolled or picked up/bought; acquisition clears the display. A game-specific skill tree is confirmed.
1. Resolved: a reroll refreshes all seven part displays.
2. Resolved: rolls are free; payment occurs only when buying a displayed part. Purchase prices/currency remain open.
3. Does acquiring a result put it in inventory or equip it directly?
4. Does an acquired/empty display wait for a manual roll or refill automatically?
5. Which skill-tree upgrades are wanted, what unlocks them, and how does luck modify rarity odds?
6. Are displayed results private to the player, and should they survive leaving/rejoining?

Latest scope/cost decision: [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Latest roll scope and cost confirmation — 2026-10-30]]. Next: bought part goes into inventory or equips immediately? Also open: reroll cooldown/animation.



## Owned-part customization and Equip Best — 2026-10-30
Confirmed: owned parts are available for robot modification, with manual equipment and an Equip Best option.
Resolved: Equip Best uses an overall score combining damage, health and defense. Open: formula, normalization, relative weights and tie handling. No equal-weight formula or rarity-only ranking is confirmed.
Purchase auto-equip behavior, comparison UI, ties, empty slots and duplicate handling remain open.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot customization and Equip Best]]



## Variable stats by rarity — confirmed
User selected different rolled stats based on rarity; same-rarity parts can vary.
Open: per-rarity/per-slot ranges, stat distributions, cross-tier overlap and whether luck also influences stat quality within a rarity.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Variable part stats by rarity]]


## Boss cadence resolved and additional drops proposed
Confirmed: boss every five stages. Open: boss alone or with supporting enemies, behaviors and reward amounts.
User selected Repair Cells only for now, revising cash-only drops to cash plus Repair Cells. Skill Data, Upgrade Chips and Paint Blueprints remain deferred/unapproved. Repair Cells automatically heal on collection; healing amount/drop chance/full-health behavior still require definition.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Additional dungeon drop ideas — proposed, not approved]]


## Repair Cell behavior to define
Resolved: collecting a Repair Cell automatically heals the robot; no manual-use storage. Open: healing amount/delivery duration, behavior at full health, drop chance/source and world-item lifetime.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Repair Cells — approved additional drop]]
