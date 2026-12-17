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

# Character facing aims strikes with Shift Lock support

## Decision
Decision status: **accepted**. Authority: user choice in this chat, 2026-10-30 (Asia/Manila).

User selected character-facing direction for aiming shots and passes, adding that players can use Shift Lock. The sword-struck ball is aimed according to the character's facing direction; Shift Lock support is part of the intended control experience. Tap remains a light pass, and hold/release remains a stronger shot.

## Consequences and unresolved details
Shift Lock is not specified as forced or always enabled. Its actual Studio/control settings, desktop button mappings, other device controls, vertical aim/loft, camera behavior, charge-to-power curve, timing and cooldowns remain open. Do not replace character-facing aim with independent camera/cursor targeting. No Studio settings, scripts or assets changed, and no control/gameplay testing performed.

No Studio code/assets changed and no gameplay tests run.

## Affected documentation
[[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]] · [[01 - Game Projects/ANIME SOCCER/GAMEPLAY MECHANICS]] · [[01 - Game Projects/ANIME SOCCER/OPEN QUESTIONS]] · [[01 - Game Projects/ANIME SOCCER/CORE GAME CONCEPT]] · [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]] · [[01 - Game Projects/ANIME SOCCER/DECISIONS AND CHANGELOG]]
