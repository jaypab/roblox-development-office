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

# Press block once to retain dribble control

## Decision
Decision status: **accepted**. Authority: user choice in this chat, 2026-10-30 (Asia/Manila).

User selected option 2: press block once to take control of an eligible ball; holding the block button is not required to keep dribbling. Automatic dribbling then continues with the ball close in front until the player strikes it for a shot/pass or loses possession, including an opponent knocking it loose with a valid sword strike.

## Consequences and unresolved details
This choice does not approve a second-press toggle/release action. Pickup eligibility/range, incoming-ball control conditions, action timing and cooldowns, shot/pass input and power/aim, simultaneous possession contests, other loss cases and physical/network implementation remain open. Earlier hold-versus-press uncertainty is resolved only for retaining dribble control. No Studio implementation or tests performed.

No Studio code/assets changed and no gameplay tests run.

## Affected documentation
[[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]] · [[01 - Game Projects/ANIME SOCCER/GAMEPLAY MECHANICS]] · [[01 - Game Projects/ANIME SOCCER/OPEN QUESTIONS]] · [[01 - Game Projects/ANIME SOCCER/CORE GAME CONCEPT]] · [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]] · [[01 - Game Projects/ANIME SOCCER/DECISIONS AND CHANGELOG]]
