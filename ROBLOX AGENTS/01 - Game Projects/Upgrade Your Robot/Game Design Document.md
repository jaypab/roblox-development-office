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

# Game Design Document

Incremental design draft. Confirmed means explicitly supplied by the user; Open Question means unresolved. Implementation status: not-assessed.

## Intended experience and audience
**Confirmed — revised 2026-10-30:** The player is a human/avatar pilot with a race and controls a separate robot. The robot is customizable through equipped parts. This supersedes the earlier player-is-the-robot premise.
Audience, genre subtype, camera and platform priorities remain open.

## Core loop and applicable mechanics
**Confirmed — latest clarification, 2026-10-30:** Roll and modify robot parts at the base → equip the robot through its anatomy GUI → pilot that loadout with race bonuses boosting robot stats → enter riding-required dungeon stages → defeat enemies → collect coins/cash and Repair Cells → return to the base for further part rolling/modification. The return mechanism and exact part purchase currency/prices remain unresolved. Rolls themselves are free.
Riding/piloting is required for dungeon entry. The user explicitly referenced Fight a Pet for the riding-gated dungeon/stage structure; no other mechanics, code, balancing, extraction rules or assets from that game are inherited. Stage layout, attack controls, reward timing and voluntary return behavior remain open. On defeat, return to base and retain all earned cash.

## Anatomy equipment
**Confirmed:** Seven named equipment slots customize the separate robot, not the pilot:

| Slot | Confirmed role | Open details |
| --- | --- | --- |
| Head | Equip a robot part through the anatomy GUI | Compatibility and stat distribution |
| Torso | Equip a robot part through the anatomy GUI | Compatibility and stat distribution |
| Right arm | Equip a robot part through the anatomy GUI | Compatibility and stat distribution |
| Left arm | Equip a robot part through the anatomy GUI | Compatibility and stat distribution |
| Right leg | Equip a robot part through the anatomy GUI | Compatibility and stat distribution |
| Left leg | Equip a robot part through the anatomy GUI | Compatibility and stat distribution |
| Weapon | Equip through the anatomy GUI | Weapon types and interaction with arms |

Do not assume identical left/right parts, multiple weapon slots, sockets or attachment rules.

## Attributes and progression
**Confirmed:** Equipped parts contribute to the robot's power/damage, health and defense.
**Open Question:** Whether power and damage are one attribute or distinct attributes; whether every part grants every attribute; base values, stacking and defense calculations.
**Confirmed:** Obtain robot parts through rolling at the base and modify them there. Parts do not drop in the dungeon.
**Confirmed:** The piloted robot must use the parts equipped through its anatomy GUI. Exact visual attachment/replacement rules, model compatibility and whether additional upgrade processes exist remain open.
**Confirmed — latest revision:** Dungeon drops are coins/cash and Repair Cells. Coin/cash are interchangeable descriptions of one currency; final display name is undecided. Materials and robot anatomy parts are not dungeon drops. Repair Cells are the sole approved addition to the earlier cash-only rule. Part purchase prices, numerical roll odds, item levels, crafting, rebirths and monetization remain undefined. Rolling costs nothing; payment occurs only when buying a displayed part. Rarity rolls depend on luck; see the confirmed rolling lifecycle below.

## Rules and boundaries
Keep this design independent from existing games. The user controls consequential design choices. No numeric balance, technical architecture or implemented behavior is asserted.
Further specification will follow the user's concept details and references.

## Social experience
Multiplayer mode, cooperation and PvP are unresolved.

## Evidence, approved decisions, and unanswered questions
Primary concept evidence: user chat reply on 2026-10-27.
- [[01 - Game Projects/Upgrade Your Robot/Decisions/2026-10-27 - Initial concept and design boundaries]]
- [[01 - Game Projects/Upgrade Your Robot/Open Questions]]
- [[01 - Game Projects/Upgrade Your Robot/Visual References]]

## Project navigation
[[01 - Game Projects/Upgrade Your Robot/Project Overview]] · [[01 - Game Projects/Upgrade Your Robot/UI UX Documentation]] · [[01 - Game Projects/Upgrade Your Robot/Current State]]

Structure adapted from [[01 - Game Projects/Project Template/Game Design Document]].

## Reference preservation and final report
**Confirmed — user, 2026-10-30:** Save every supplied reference in the Obsidian vault for inclusion in the GDD report. Preserve accessible originals in project-specific Raw Sources folders and record their exact paths, source details and analysis in [[01 - Game Projects/Upgrade Your Robot/Visual References]]. Link each reference to the affected GDD section. Use image embeds and file links where appropriate.
For inaccessible or link-only sources, record exactly what is retained and what is missing; do not claim the original was saved or fully inspected.
When the user explicitly says GENERATE THE REPORT, include the source/reference index and relevant saved references. This instruction does not request the final report now.

## Pilot races
**Confirmed — 2026-10-30:** The player is a pilot rather than the robot itself. Multiple races contribute bonuses such as power, damage, health, speed or other attributes. The race screenshots REF-001 and REF-002 illustrate this direction.
**Confirmed:** Race bonuses boost robot stats while the player pilots the robot. Exact bonus values, formulas and interaction with part stats remain open. No additional on-foot or reward bonus is established by this clarification.
**Open Question:** Race roster, acquisition/selection and values.
The user's description of a human pilot does not establish that every race must be biologically human. The roster and appearance rules remain to be defined.
Rolling, rarity names, stars, pity, extra slots, luck, server blessings, shell drops, VIP and paid unlocks are visible in the reference but are not confirmed requirements for this game.

## Robot appearance and assets
**Confirmed:** Robots will be created later or supplied by the user. REF-003 and REF-004 are visual robot references: bulky armored bipedal mechs with prominent weapon assemblies and mechanical joints.
**Proposed extraction:** Use clearly distinguishable modular sections to make the seven-slot equipment system readable. Final art style, scale, cockpit visibility, animation and attachment standards await the user's assets and choices.
These are static watermarked reference images, not provided 3D models or verified Roblox assets. Their pictured multiple guns do not establish multiple weapon slots.

## Design acceptance targets from confirmed requirements
These are future verification targets, not tests already run.
- The player character and robot are distinct entities in the design.
- Dungeon entry requires riding/piloting a robot.
- The robot used for piloting reflects the current anatomy loadout.
- Anatomy equipment includes head, torso, right arm, left arm, right leg, left leg and weapon.
- Robot equipment contributes power/damage, health and defense; formulas await specification.
- Race bonuses boost the robot while piloting; formulas await specification.
- Dungeon/stage drops include coins/cash and Repair Cells, with no robot parts or materials.
- Robot part acquisition through rolls and modification take place at the base; purchase prices, odds and modification rules await specification.

## Latest authoritative decision and references
[[01 - Game Projects/Upgrade Your Robot/Decisions/2026-10-30 - Pilot races and customizable robot dungeon loop]]
[[01 - Game Projects/Upgrade Your Robot/Visual References#REF-001 — Race odds detail]]
[[01 - Game Projects/Upgrade Your Robot/Visual References#REF-002 — Race selection and bonus screen]]
[[01 - Game Projects/Upgrade Your Robot/Visual References#REF-003 — Dark multi-gun mech]]
[[01 - Game Projects/Upgrade Your Robot/Visual References#REF-004 — Gray armored mech]]
## Base part rolling and modification
**Confirmed — 2026-10-30:** The base is where players roll robot parts and modify them. Robot parts never drop in the dungeon. The existing seven anatomy slots remain in force, including weapon.
REF-005 shows a world-space row of six labeled part displays and their stat/price labels. It supports the user's base workshop direction; exact tire pedestals, part names, displayed values, display layout and interaction behavior are not automatically requirements.
**Confirmed:** One free roll refreshes all seven anatomy displays. Players pay only when buying a displayed part.
**Open:** Part prices/currency, roll timing, modification rules, unwanted part handling, and whether bought parts go to inventory or equip directly. No material-based crafting system has been approved.
Reference: [[01 - Game Projects/Upgrade Your Robot/Visual References#REF-005 — Base part displays and workshop reference]].
## Robot part rarity tiers
**Confirmed — user, 2026-10-30:** Robot parts use these nine tiers in the supplied order:

| Order | Rarity |
| --- | --- |
| 1 | Common |
| 2 | Uncommon |
| 3 | Rare |
| 4 | Epic |
| 5 | Legendary |
| 6 | Mythic |
| 7 | Ancient |
| 8 | Divine |
| 9 | Secret |

This list applies to robot parts. It does not establish the pilot race rarity roster.
**Open:** Roll probabilities, rarity colors/effects, stat differences, part catalog per tier, purchase prices, numerical luck effects/pity and duplicate handling. No values or mechanics in those areas are approved by the tier list alone.
Source: user's rarity list in this chat. Implementation status remains not-assessed.

## Luck-based part rolls and display lifecycle
**Confirmed — user, 2026-10-30:** Part rolls are random, and rarity outcomes depend on luck. The nine confirmed part rarities apply. A skill tree will be designed specifically for Upgrade Your Robot; the user introduced it in the context of luck-based rolling.
**Open:** Base odds, luck formula, sources of luck, exact skill-tree upgrades/values and how the skill tree changes luck. One roll refreshes all seven displays: head, torso, right arm, left arm, right leg, left leg and weapon. Rolling is free; players pay only to buy displayed parts.

| Current display | Event | Confirmed result |
| --- | --- | --- |
| Any mix of occupied/empty displays | One free Roll | Refresh all seven anatomy displays with random results whose rarity depends on luck |
| Part displayed | No reroll or acquisition | The displayed part stays available |
| Part displayed | Roll again, at no cost | Replace the previous result as part of refreshing all seven displays |
| Part displayed | Buy that part | Charge the purchase price; acquired part disappears from its display slot |

The above is display-slot behavior, not removal of an owned or equipped part. The latest user clarification establishes paid part purchases and free rolls; the earlier pickup wording does not establish a separate free acquisition mode. Purchased parts are available in robot customization with manual equipment and Equip Best. Whether a purchase also auto-equips is not explicitly settled.
**Open:** What an empty display does after acquisition, ownership/public access, displayed-stock persistence on rejoin, purchase prices/currency and reroll cooldown/animation. No expiry timer, automatic refill or lock/keep feature is confirmed.
Future design checks: no passive replacement before reroll/acquisition; reroll replaces the prior result; successful acquisition clears that result; rarity selection follows the agreed luck rules. No implementation tests have run.

## Game-specific skill tree
**Confirmed:** Include a skill tree adapted to this game's pilot/robot, dungeon and base-rolling design. REF-006 is visual/interaction inspiration, not an approved skill list.
**Observed in reference:** Connected hexagonal nodes, colored branches and a selected-node panel showing level, current/next effect and cost.
**Proposed adaptation:** Use a readable connected-node layout and an upgrade-detail panel. A robot-part luck branch is a candidate consistent with the user's rolling discussion; final node names, effects, dependencies, level caps, unlock resources and balance require confirmation.
The source's Steal, Hatching, Defense and Economy branches, egg mechanics, offline income, traps and exact prices are not automatically features of this game.
[[01 - Game Projects/Upgrade Your Robot/Visual References#REF-006 — Connected skill tree and upgrade detail panel]]

## Latest roll scope and cost confirmation — 2026-10-30
**Confirmed by user:** A single roll refreshes all seven part displays. Rolling has no cost. Players pay only when buying a displayed part, which then clears its display slot. Unbought results remain until rerolled.
Purchase prices/currency, cooldown, animation and automatic equipment on purchase are still open; owned-part customization and Equip Best are confirmed. This resolves earlier questions about single-slot versus all-slot rerolls and roll charges.
## Robot customization and Equip Best
**Confirmed — user, 2026-10-30:** Purchased/owned robot parts are available for robot customization through the anatomy equipment interface. Players can manually modify their robot's equipped parts and have an **Equip Best** option.
Equip Best selects from owned robot parts; rolling-station display stock remains separate and buying a displayed part still clears its display slot.
**Confirmed — user, 2026-10-30:** Equip Best ranks parts using an overall score combining damage, health and defense. It does not prioritize damage alone or rarity alone. **Open:** Exact formula, stat normalization and weights; equal weighting is not assumed. Tie handling, empty-slot behavior, part restrictions and whether newly bought parts ever equip automatically remain unspecified.
**Proposed:** Select compatible owned parts for the seven anatomy slots using the agreed comparison rule, and show the resulting stat changes. Final replacement behavior requires the ranking rule to be defined.
No equipment logic is implemented or tested.



## Variable part stats by rarity
**Confirmed — user, 2026-10-30:** Parts of the same rarity can have different rolled stats. Rarity determines the applicable stat ranges rather than one identical fixed stat package for every part in that tier.
This applies to the robot part rolling system. Equip Best compares the resulting parts using the confirmed overall damage/health/defense score once its formula is defined.
**Open:** Numerical ranges, roll distributions, stat assignment by anatomy slot, whether higher-rarity ranges overlap lower ones, and whether luck affects only rarity or also within-rarity stat quality. No particular multipliers, guaranteed tier superiority or post-purchase stat reroll is established.

## Hybrid dungeon combat
**Confirmed — user, 2026-10-30:** The robot supports both automatic attacks and player-triggered manual attacks while piloting in dungeon stages.
This answers the automatic/manual/both choice. It does not yet approve Fight a Pet's exact combat implementation or additional special abilities.
**Open:** Automatic targeting/range/cadence, manual aiming/input, whether attacks can overlap, shared or separate cooldowns, attack damage formulas, weapon behavior and any abilities.
Existing rules remain: riding/piloting required for entry; enemies include mobs/aliens/monsters; dungeon drops coins/cash and Repair Cells.
**Next core dungeon decisions:** Transition after stage clear, enemy counts and boss behavior, recovery and voluntary return behavior. New attempts restart at Stage 1. Defeat now returns the player to base with all earned cash retained.
Design acceptance target: both automatic and manual attack paths are available under the agreed piloting/combat rules. No implementation or runtime test is claimed.

## Dungeon stage-clear rule
**Confirmed — user, 2026-10-30:** Defeat every enemy in the current stage to unlock the next stage, using Fight a Pet as the stated high-level reference for this rule.
The next stage remains locked while any required stage enemy remains undefeated.
**Open:** Enemy counts/waves, boss-stage composition, automatic versus player-driven transition after unlock, stage replay details, final-stage behavior and how cooperative clears work if multiplayer is chosen.
Design acceptance targets: an uncleared stage does not unlock progression; defeating its final required enemy unlocks the next stage. These are future requirements, not executed tests.
Robot defeat returns the player to base with all earned cash retained. Re-entry starts a new attempt at Stage 1; robot recovery behavior remains open.

## Robot defeat and cash retention
**Confirmed — user, 2026-10-30:** When the robot is defeated in the dungeon, return the player to base and keep all earned coins/cash, including earnings from that run. Defeat does not deduct or forfeit earned cash.
**Rationale supplied by user:** The player can still use earnings to strengthen the robot and make further progress after a failed attempt.
This does not establish a repair system, a robot/part loss rule, full-health restoration timing, how voluntary exits/disconnects behave. New attempts start at Stage 1 rather than using stage checkpoints.
**Confirmed:** The next attempt starts at Stage 1.
**Open:** How the robot recovers before re-entry and exact timing of the return.
Future acceptance targets: defeat returns the player to base; the cash balance retains pre-existing cash and all cash already earned during the run; the player can continue the base customization/purchasing loop. No implementation tests have run.

## Dungeon attempts restart at Stage 1
**Confirmed — user, 2026-10-30:** Each new dungeon attempt starts at Stage 1. After defeat, return to base with all earned cash retained; re-entering begins at Stage 1 rather than resuming an unlocked stage/checkpoint.
This resets the attempt's stage position, not earned cash. A saved highest-stage record, leaderboard, robot recovery method and other persistence rules are not established by this decision.
Future acceptance target: after defeat on a later stage, the next dungeon entry starts at Stage 1 and retained cash remains available. No implementation test has run.

## Boss stage interval
**Confirmed — user, 2026-10-30:** A boss appears every five stages: 5, 10, 15, 20 and subsequent multiples of five.
**Open:** Whether the boss fights alone or with supporting enemies, boss abilities, stats and rewards. The clear-all-enemies progression gate remains in force.

## Additional dungeon drop ideas — proposed, not approved
User requested suggestions after confirming boss frequency. Historical proposal list below; subsequent selection approves Repair Cells only. Skill Data, Upgrade Chips and Paint Blueprints are deferred/unapproved. Robot anatomy parts remain base-roll purchases, not dungeon drops.

| Proposed item | Possible purpose | Decision needed |
| --- | --- | --- |
| Skill Data | Spend on game-specific skill-tree upgrades | Whether this funds the tree, how earned points/data are spent and retained |
| Repair Cells — approved | Automatically heal the robot when collected during a run | Healing amount, delivery duration, full-health behavior and drop chance |
| Upgrade Chips | Improve an owned part at the base | Whether part upgrading is desired, caps, costs and effect on rolled stats |
| Paint Blueprints | Unlock cosmetic robot paint options | Whether cosmetics are desired and whether blueprints unlock directly |

**Latest scope selection:** User chose Repair Cells as the only additional drop for now. The earlier suggestion to include Skill Data was not accepted; Skill Data, Upgrade Chips and Paint Blueprints remain deferred/unapproved.
The Repair Cell decision below explicitly revises cash-only drops. Normal-enemy versus boss drop chances and pickup rules still require definition. Repair Cells heal automatically on collection rather than being carried for manual use.

## Repair Cells — approved additional drop
**Confirmed — user, 2026-10-30:** Add Repair Cells to dungeon drops alongside cash. They restore robot health during a dungeon run. This is the only additional drop selected for now.
**Supersession:** Replaces the previous cash-only restriction with cash plus Repair Cells. Base-only anatomy-part rolling/purchases and no dungeon part/material drops remain in force.
**Deferred/unapproved:** Skill Data, Upgrade Chips and Paint Blueprints.
**Confirmed — user, 2026-10-30:** Collecting a Repair Cell automatically heals the piloted robot; no manual-use inventory is required for this item.
**Open:** Healing amount, healing delivery duration, full-health pickup behavior, pickup/drop chance/source, cooldown if any and world-item lifetime.
All earned cash is retained on defeat under the existing rule. Repair Cells heal on collection rather than becoming stored manual-use items. Bosses remain every five stages, and new dungeon attempts start at Stage 1.
No implementation or healing test has run.
