---
type: decision
scope: project
project: Upgrade Your Robot
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/upgrade-your-robot
---

# Pilot races and customizable robot dungeon loop

## Context and problem
The user explicitly corrected the player-is-the-robot premise on 2026-10-30 and supplied four image references. Source: this chat; preserved PNG provenance and visual analysis in [[01 - Game Projects/Upgrade Your Robot/Visual References]].

## Decision
Decision status: accepted. Authority: user, 2026-10-30.
- The player is a human/avatar pilot of a separate robot.
- There are multiple races with bonuses such as power, damage, health, speed or other attributes.
- The robot can be ridden/piloted, and riding is required to enter dungeon/stage combat.
- Defeat enemy mobs/aliens/monsters and collect coins and materials.
- Use the anatomy GUI to modify/equip robot head, torso, right arm, left arm, right leg, left leg and weapon.
- Parts contribute power/damage, health and defense.
- Pilot the robot using the equipped parts.
- Robots will be created later or supplied by the user.
- Fight a Pet is an explicit high-level reference for riding-required dungeon/stage structure only.

## Rationale
Preserve the latest explicit user vision. Pilot race bonuses and robot equipment form separate design systems; how they combine remains unresolved.

## Consequences
Update current GDD, overview, UI, state and questions. Do not assume screenshot race roster, stat values, rolls, pity, stars, monetization, or exact mech gun configuration are approved.
Part acquisition, combat controls, reward persistence, stage layout and visual attachment rules remain open.
No implementation is authorized by this design update.

## Affected documentation
[[01 - Game Projects/Upgrade Your Robot/Game Design Document]]
[[01 - Game Projects/Upgrade Your Robot/Project Overview]]
[[01 - Game Projects/Upgrade Your Robot/Current State]]
[[01 - Game Projects/Upgrade Your Robot/UI UX Documentation]]
[[01 - Game Projects/Upgrade Your Robot/Open Questions]]
[[01 - Game Projects/Upgrade Your Robot/Visual References]]

## Supersession
Partially supersedes [[01 - Game Projects/Upgrade Your Robot/Decisions/2026-10-27 - Initial concept and design boundaries]]: replace player-is-robot; resolve combat/reward category and riding gate. Working title, seven slots, robot stat categories, GDD-first workflow and final report gate remain in force.

## Subsequent user clarification — same date, latest authority
Decision status: accepted. Authority: user's later chat replies, 2026-10-30.
- Race bonuses boost robot stats while piloting. Exact formulas remain open.
- Robot parts come from rolling at the base and are modified at the base; they do not drop in the dungeon.
- Dungeon drops are only coins/cash. The user explicitly corrected earlier coins-and-materials wording and clarified that coin/cash are alternative descriptions, not two confirmed currencies.
This clarification supersedes the materials reward in the original decision above and resolves race-bonus target and part-acquisition location. The historical wording is retained for provenance; current GDD and linked notes use this latest requirement.
REF-005 is saved and analyzed in [[01 - Game Projects/Upgrade Your Robot/Visual References#REF-005 — Base part displays and workshop reference]].
## Luck rolls, display stock and skill tree — later clarification
Decision status: accepted. Authority: user in this chat, 2026-10-30.
Part rarity rolls are random and depend on luck. Include a skill tree adapted to Upgrade Your Robot. A displayed item stays until rerolled or acquired; reroll replaces the displayed result and pickup/purchase removes it from that display. Exact costs, targeting and inventory/equip destination remain unresolved. Static REF-006 illustrates a skill-tree layout; source-specific branches and values are not approved.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Luck-based part rolls and display lifecycle]] · [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Game-specific skill tree]].

## All-seven refresh and free rolling — latest clarification
Decision status: accepted. Authority: user, 2026-10-30.
One roll refreshes all seven part displays. Rolling costs nothing; players pay only when buying a displayed part. A bought part clears its display under the prior confirmed lifecycle.
This resolves prior scope/cost questions in the historical entries above. Part prices/currency, inventory-versus-equip destination and reroll timing remain open.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Latest roll scope and cost confirmation — 2026-10-30]]


## Manual robot customization and Equip Best — latest clarification
Decision status: accepted. Authority: user, 2026-10-30.
Provide robot customization using owned parts and an Equip Best option. Manual part equipment remains available through the anatomy interface. Exact ranking metric is not yet chosen; no rarity-only, damage-only or combined formula is assumed.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot customization and Equip Best]]


## Equip Best overall score — latest clarification
Decision status: accepted. Authority: user, 2026-10-30.
Equip Best uses an overall score combining damage, health and defense. This resolves the ranking-category question in the prior entry. Exact formula, normalization, weights and ties remain open; equal weights are not assumed.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot customization and Equip Best]]



## Variable stat rolls by rarity — latest clarification
Decision status: accepted. Authority: user, 2026-10-30.
Robot parts of the same rarity may roll different stats; rarity defines the applicable ranges. Exact stat ranges/distributions, slot rules, cross-tier overlap and luck effects on within-rarity quality are not yet specified.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Variable part stats by rarity]]


## Hybrid dungeon combat — latest clarification
Decision status: accepted. Authority: user, 2026-10-30.
Robot combat supports both automatic and player-triggered manual attacks. This resolves the prior combat-mode question. Exact mechanics and special abilities are not specified.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Hybrid dungeon combat]]


## Clear all enemies to progress — latest clarification
Decision status: accepted. Authority: user, 2026-10-30.
Defeat every enemy in a stage to unlock the next stage, as in the explicitly referenced Fight a Pet rule. Automatic transition, encounter counts, bosses and checkpoints are not established.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Dungeon stage-clear rule]]


## Return to base and retain earnings on defeat — latest clarification
Decision status: accepted. Authority: user, 2026-10-30.
Robot defeat in the dungeon returns the player to base without losing any earned cash, including current-run earnings. User rationale: keep strengthening the robot even after failure. No checkpoint/recovery/repair or disconnect rule is established.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot defeat and cash retention]]


## Restart dungeon attempts at Stage 1 — latest clarification
Decision status: accepted. Authority: user, 2026-10-30.
Each new attempt begins at Stage 1, including re-entry after defeat. This resolves the start-stage/checkpoint question. Prior cash-retention rule remains; no highest-stage tracking or recovery method is established.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Dungeon attempts restart at Stage 1]]


## Boss every five stages — latest clarification
Decision status: accepted. Authority: user, 2026-10-30.
Boss stages occur at 5, 10, 15, 20 and subsequent multiples of five. Supporting enemies, abilities and rewards remain open. The subsequent request for drop suggestions does not approve non-cash drops; those remain proposals.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Boss stage interval]]


## Repair Cells join cash drops — latest clarification
Decision status: accepted. Authority: user, 2026-10-30.
Add Repair Cells to restore robot health during dungeon runs; only this extra drop is selected for now. Supersedes earlier cash-only rule in this decision history. Skill Data, Upgrade Chips and Paint Blueprints remain deferred/unapproved. Use rules and item retention unspecified; cash retention remains confirmed.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Repair Cells — approved additional drop]]


## Automatic Repair Cell healing — latest clarification
Decision status: accepted. Authority: user, 2026-10-30.
Repair Cells heal the robot automatically when collected. This resolves automatic use versus manual-use storage. Healing amount, duration, full-health handling and drop rules remain open.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Repair Cells — approved additional drop]]
