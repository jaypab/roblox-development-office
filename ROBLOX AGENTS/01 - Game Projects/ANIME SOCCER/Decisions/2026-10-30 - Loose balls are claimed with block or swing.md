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

# Loose balls are claimed with block or swing

## Decision
Decision status: **accepted**. Authority: user choice in this chat, 2026-10-30 (Asia/Manila).

A player can gain possession of a loose ball on the ground by pressing block or using sword swing near it. Both inputs are valid pickup actions. Walking into the ball alone does not automatically grant possession. Once possession is acquired, the previously accepted automatic dribbling behavior applies.

## Consequences and unresolved details
Pickup range/eligibility, simultaneous requests, whether a swing that claims a loose ball also immediately strikes it or requires a subsequent swing, and incoming-shot versus loose-ball distinction remain open. An opponent's controlled ball still must first be knocked loose by a valid sword strike; that hit is not an automatic possession award. No numeric parameters or Studio implementation approved.

No Studio code/assets changed and no gameplay tests run.

## Affected documentation
[[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]] · [[01 - Game Projects/ANIME SOCCER/GAMEPLAY MECHANICS]] · [[01 - Game Projects/ANIME SOCCER/OPEN QUESTIONS]] · [[01 - Game Projects/ANIME SOCCER/CORE GAME CONCEPT]] · [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]] · [[01 - Game Projects/ANIME SOCCER/DECISIONS AND CHANGELOG]]
