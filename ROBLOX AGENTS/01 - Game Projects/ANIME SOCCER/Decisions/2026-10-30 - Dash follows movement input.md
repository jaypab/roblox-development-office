---
type: decision
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# Dash follows movement input

## Decision
Decision status: **accepted**. Authority: user choice in this chat, 2026-10-30 (Asia/Manila).

User selected option 1: dash follows the player's movement input and can go forward, backward or sideways. This confirms directional dash as a movement action, with effects matching the player's chosen breathing/style. Character-facing direction remains the separate aiming rule for shots and passes.

## Consequences and unresolved details
Dash behavior when no movement input is held, exact input bindings/devices, distance, duration/speed, cooldown, diagonal handling, collision/wall behavior, ball-possession interactions, movement during charging and any defensive effect remain open. No invulnerability, automatic steal, ball protection or numeric tuning is inferred. Earlier dash-as-presentation-only uncertainty is superseded for this directional movement behavior. No Studio changes or gameplay tests.

No Studio code/assets changed and no gameplay tests run.

## Affected documentation
[[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]] · [[01 - Game Projects/ANIME SOCCER/GAMEPLAY MECHANICS]] · [[01 - Game Projects/ANIME SOCCER/OPEN QUESTIONS]] · [[01 - Game Projects/ANIME SOCCER/CORE GAME CONCEPT]] · [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]] · [[01 - Game Projects/ANIME SOCCER/DECISIONS AND CHANGELOG]]
