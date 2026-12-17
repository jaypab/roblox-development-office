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

# Automatic dribbling during possession

## Context and options
User was asked to choose automatic dribbling (ball stays close in front while moving) or free ball movement requiring repeated touches. Source: this chat on 2026-10-30 (Asia/Manila).

## Decision
Decision status: **accepted**. Authority: user selected option 1. The ball automatically stays close in front of the player while the player has possession and moves.

## Rationale and consequences
This establishes controlled dribbling behavior. A successful block already stops an incoming ball and grants possession; this rule defines how the controlled ball moves afterward. Clicking swings the sword to strike the ball as previously confirmed. No particular physical attachment/constraint, offset, immunity or ownership/network model is approved. Initial acquisition, loss/stealing and movement interactions still require design choices. No Studio scripts/assets changed or gameplay tests run.

## Supersession and affected documentation
Resolves the dribbling representation question in GDD/mechanics/questions; concept/state/changelog and shared pointers updated. Earlier dribbling-unknown statements are superseded only for this visible behavior; detailed possession rules remain open. Supplements the accepted block-possession and unified sword-strike decisions.
