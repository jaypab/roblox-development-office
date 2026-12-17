---
type: feature
scope: project
project: Upgrade Your Robot
status: draft
created: 2026-10-27
updated: 2026-10-30
tags:
  - roblox
  - project/upgrade-your-robot
---

# UI UX Documentation

## User journeys and intended experience
**Confirmed:** The pilot equips/modifies parts on a separate robot through its anatomy GUI, then rides/pilots that robot using the equipped loadout.

## Screens, navigation, and interaction states
**Confirmed:** Anatomy slots are head, torso, right arm, left arm, right leg, left leg and weapon.
Layout, inventory presentation, input actions, comparison displays, equip/unequip behavior, replacement behavior and feedback are open.
No specific anatomy diagram layout, drag-and-drop behavior or auto-equip feature is approved.

## Device/input/accessibility considerations
Target devices and controls are unresolved; no layout or device acceptance has been tested.

## Relevant feature, system, and reference links
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Anatomy equipment]]
[[01 - Game Projects/Upgrade Your Robot/Visual References]]
[[01 - Game Projects/Upgrade Your Robot/Open Questions]]

## Acceptance and usability evidence
Design requirement: the anatomy GUI must represent all seven confirmed slots and allow the stated direct equipment interaction. Detailed acceptance steps depend on the agreed interaction design.
Implementation status: not-assessed. No UI has been built or tested in this session.

## Project navigation
[[01 - Game Projects/Upgrade Your Robot/Project Overview]] · [[01 - Game Projects/Upgrade Your Robot/Game Design Document]]

Adapted from [[01 - Game Projects/Project Template/UI UX Documentation]].

## Pilot race references — 2026-10-30
REF-001/REF-002 show race information and bonuses. Race bonuses are confirmed; the pictured exact screen layout, rolling, stars, odds, pity and paid slots remain reference-only.
**Proposed:** Clearly separate pilot/race information from the robot anatomy loadout, and distinguish their stat contributions if both modify combat stats. This is a recommendation, not an approved layout.
See [[01 - Game Projects/Upgrade Your Robot/Visual References]] and [[01 - Game Projects/Upgrade Your Robot/Game Design Document#Pilot races]].
The anatomy GUI must configure the robot that is actually piloted. Mount/dismount controls, cockpit/third-person presentation, combat HUD and equipment-change timing remain open.
## Base workshop reference — REF-005
**Confirmed:** Part rolling and modification happen at the base. Race bonuses boost the robot's stats while piloting. The anatomy loadout still has seven slots, including weapon.
**Observed:** REF-005 shows six world-space displays labeled Right Leg, Left Leg, Right Arm, Left Arm, Torso and Head, with small part models, levels/stats and green currency amounts. No weapon display or roll menu is visible in this image.
**Open:** Whether the base uses physical stations, a GUI or both; roll controls/timing, purchase prices, modification flow and owned-part swapping during a dungeon.
**Proposed:** If comparable displays are adopted, give each slot consistent stat comparison and clear roll cost/result feedback. This is a recommendation.
[[01 - Game Projects/Upgrade Your Robot/Visual References#REF-005 — Base part displays and workshop reference]]
## Rolled-part displays and skill tree — 2026-10-30
**Confirmed:** Display a random part with rarity affected by luck; keep that result until rerolled or picked up/bought. Acquisition clears the display slot. One free Roll refreshes all seven displays. Payment occurs only when buying a displayed part; inventory versus direct equip remains open.
**Confirmed:** A game-specific skill tree will be included. REF-006 is the supplied reference.
**Proposed:** Present connected upgrade nodes with readable branch grouping; show selected upgrade level, current benefit, next benefit, prerequisites and cost. These layout details are suggestions drawn from the image.
Screenshot instructions mention drag, scroll/pinch zoom, click to upgrade and K to close; these are observed source text, not confirmed controls for our game.
**Open:** Purchase affordability/confirmation feedback, empty-slot behavior, reroll cooldown/animation, skill costs, input mapping and mobile layout.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Luck-based part rolls and display lifecycle]] · [[01 - Game Projects/Upgrade Your Robot/Visual References#REF-006 — Connected skill tree and upgrade detail panel]]

**Confirmed roll scope/cost:** One free roll replaces all seven displayed results. Buying a part is the paid action and clears that display. Exact button labels and confirmation behavior remain open.



## Robot customization — manual equip and Equip Best
**Confirmed:** Provide owned/purchased parts for robot customization and an Equip Best option alongside manual equipment through the seven anatomy slots.
**Confirmed:** Equip Best uses an overall score combining damage, health and defense. **Open:** Score formula/weights, item comparison presentation, ties, empty slots and auto-equip behavior at purchase.
**Proposed:** Display equipped versus candidate stats and the result of an Equip Best action. Exact layout and controls await design.
[[01 - Game Projects/Upgrade Your Robot/Game Design Document#Robot customization and Equip Best]]
