---
type: decision
scope: project
project: Blade Strikers
status: active
created: 2026-10-31
updated: 2026-10-31
tags:
  - roblox
  - project/blade-strikers
---

# Verify slash facing separately for every style

## Context and problem
The user reported backward starter slashes and explicitly requested that future breathing/styles receive the same check. A shared 180-degree carrier turn passed geometry checks but user feedback found Beast still backward.

## Decision
Accepted requirement, user instruction in this chat on 31 October 2026: every style slash must match the forward sword action and be reviewed individually. The assistant implements per-style carrier orientation. Current yaw is Fire/Water 180 degrees, Beast zero. User then confirmed Beast looks correct.

## Rationale and consequences
Imported templates can use different local axes. Offset the carrier in front before applying its own yaw. Do not reverse shot aim, action frame, accent arc, control or dash. Keep original assets intact. A numeric transform test cannot establish visible particle direction; require visual feedback for each future style. Values are asset-specific prototype implementation settings, not gameplay balance.

## Supersession
The initial all-styles 180-degree assumption is superseded for Beast. Earlier evidence is retained; no prior accepted gameplay decision is replaced.

## Evidence and affected documentation
[[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-31 - Per-style slash facing and bounded practice profile]]; [[01 - Game Projects/ANIME SOCCER/VFX AND ASSET CATALOG]]; [[01 - Game Projects/ANIME SOCCER/GAMEPLAY MECHANICS]]; [[01 - Game Projects/ANIME SOCCER/KNOWN ISSUES]]. Local evidence exports/qa/slash-facing-2026-10-31.json and 76 isolated assertions. Full effects/readability and network review remain open.
