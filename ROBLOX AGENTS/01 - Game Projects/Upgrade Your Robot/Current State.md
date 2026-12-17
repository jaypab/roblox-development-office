---
type: session
scope: project
project: Upgrade Your Robot
status: draft
created: 2026-10-27
updated: 2026-10-30
tags:
  - roblox
  - project/upgrade-your-robot
---

# Current State

## Implementation status: not-assessed
Design discovery only. No Studio place, source code or assets have been inspected for this game. No implementation, testing or publication is claimed.

## Inspected code, exports, and evidence dates
2026-10-27: read session instruction attachment, vault policies/navigation, project templates and the user's initial concept in chat. No game code or exports inspected.
Development files and Studio location are unconfirmed; request the actual location when needed.

## Completed work with evidence
Initialized independent documentation from applicable vault templates. Recorded the working title and initial concept. On 2026-10-30 the user superseded player-as-robot with a separate pilot/race system and customizable piloted robot, riding-required dungeon stages and enemies. The subsequent clarification confirms currency-only dungeon drops, base-only part rolling/modification, and race bonuses boosting robot stats while piloting. Seven anatomy slots and robot attribute categories remain confirmed.

## Current focus and blockers
Develop the GDD incrementally. Dungeon combat provides only coins/cash. Robot parts are rolled/modified at the base. Race bonuses boost robot stats while piloting. Purchase economy, roll timing/odds, modification details, combat controls, stage/reward rules and stat formulas await detail.
Six image references supplied and visually inspected on 2026-10-30: two race UI screenshots, two mech images, one base part-display screenshot and one skill-tree screenshot. Original PNGs copied into project-specific Raw Sources, with SHA256 copy equality checked. No robot models or Studio assets supplied.

## Next actions
Clarify purchase destination/prices, roll timing and how base modification works. Preserve and analyze further references as they arrive.
Implementation requires the user's instruction. The final report requires GENERATE THE REPORT.

## Project navigation
[[01 - Game Projects/Upgrade Your Robot/Project Overview]] · [[01 - Game Projects/Upgrade Your Robot/Game Design Document]] · [[01 - Game Projects/Upgrade Your Robot/Open Questions]]

Adapted from [[01 - Game Projects/Project Template/Current State]].

Latest decision: [[01 - Game Projects/Upgrade Your Robot/Decisions/2026-10-30 - Pilot races and customizable robot dungeon loop]]. Saved reference provenance/analysis: [[01 - Game Projects/Upgrade Your Robot/Visual References]].


## Latest design update — part rarities, 2026-10-30
User confirmed nine robot part tiers: Common, Uncommon, Rare, Epic, Legendary, Mythic, Ancient, Divine, Secret. [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot part rarity tiers]]. Update: all seven displays refresh per free roll; part purchases are paid. Next: purchase pricing and probability design. No implementation or balance values supplied.

## Latest design update — luck rolls and displayed stock
The user confirmed random rarity outcomes based on luck, a skill tree tailored to this game, displayed parts staying until rerolled or acquired, and acquisition clearing the display slot. REF-006 original saved and SHA256 matched; static screenshot visually inspected. Reroll scope/cost were subsequently resolved: all seven refresh for free, with payment only on buying parts. Purchase prices, owned-item destination and skill-tree details remain open.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Luck-based part rolls and display lifecycle]] · [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Game-specific skill tree]]

## Latest roll scope and cost confirmation
User confirmed one roll refreshes all seven displays; rolling is free and only buying a displayed part costs currency. Current GDD and questions updated. No implementation. Next: inventory versus immediate equip, purchase pricing and reroll timing.



## Latest design update — Equip Best
User confirmed robot customization with an Equip Best option alongside manual part equipment. Owned-part availability for customization is established; Equip Best now uses an overall damage/health/defense score; its formula/weights and purchase auto-equip behavior remain open. No implementation.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot customization and Equip Best]]



## Latest design update — variable rarity stats
User confirmed parts can roll different stats within the same rarity, using rarity-based stat ranges. Numeric ranges, tier overlap and roll distributions remain open. No implementation.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Variable part stats by rarity]]


## Latest design update — hybrid dungeon combat
User selected both automatic and manual robot attacks. Exact inputs, targeting, range, timing, cooldown interaction and abilities remain open. Focus now shifts to core dungeon rules, starting with stage progression. No implementation.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Hybrid dungeon combat]]


## Latest design update — stage clear
User confirmed every enemy in the current stage must be defeated to unlock the next stage. Transition method, encounter composition and defeat/currency consequences remain open. No implementation.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Dungeon stage-clear rule]]


## Latest design update — defeat retains cash
User confirmed robot defeat returns the player to base with all earned cash retained, allowing continued purchases/upgrades. Re-entry/checkpoints, robot recovery and voluntary exit/disconnect rules remain open. No implementation.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot defeat and cash retention]]


## Latest design update — restart at Stage 1
User confirmed new dungeon attempts start at Stage 1, including re-entry after defeat. All earned cash is retained under the prior decision. Checkpoint resuming is not used for new attempts. Robot recovery, boss cadence and transition method remain open. No implementation.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Dungeon attempts restart at Stage 1]]


## Latest design update — bosses and optional drops
User confirmed a boss every five stages (5/10/15/20...). User requested other drop ideas; Skill Data, Repair Cells, Upgrade Chips and Paint Blueprints are recorded as proposals only. Cash-only is still the approved dungeon drop rule and robot parts still come from base rolls. Await selection before changing drop requirements. No implementation.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Boss stage interval]] · [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Additional dungeon drop ideas — proposed, not approved]]


## Latest design update — Repair Cells selected
User approved Repair Cells as the only extra dungeon drop for now. Current drops: cash and Repair Cells. This supersedes prior cash-only wording; robot parts remain base-only purchases. Other suggested drops deferred/unapproved. Healing/use/drop/retention rules remain open; no implementation.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Repair Cells — approved additional drop]]


## Latest design update — automatic Repair Cell healing
User confirmed Repair Cells automatically heal the robot when collected, rather than being stored for manual use. Healing amount/delivery duration, full-health behavior and drop chances remain open. No implementation.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Repair Cells — approved additional drop]]
