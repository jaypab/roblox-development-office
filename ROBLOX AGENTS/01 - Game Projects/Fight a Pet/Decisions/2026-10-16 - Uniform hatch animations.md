---
type: decision
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-16
updated: 2026-10-16
tags:
  - roblox
  - project/fight-a-pet
---
# Uniform hatch animations

## Context and problem
User chat on 2026-10-16 requests batch animation and then uniform single hatches. Earlier implementation revealed batches immediately.

## Options
Keep separate single and batch implementations, or share one animation with responsive card sizes and a small batch stagger.

## Decision
Accepted by the user's explicit instructions: share one animation for all hatch entry points.

The user's latest chat requests animated multi-egg/Coin openings and then explicitly asks to apply the same animation to one egg. All counts 1–10 now share shaking eggs, cracks, flash and pet pop reveals in src/HatchingAnimations.luau. Single hatches use a larger centered card; batches stagger by 0.055 seconds. Continue stays unavailable until completion. This supersedes the earlier immediate batch grid and independent single shake. Purchase economics and persistence are unchanged.

43 current Studio acceptance checks passed (tests/hatch-animation-results.json): paid 7/10, banked 2 and paid 1, hidden-pet/Continue gating, changing rotation, card bounds, model reveals, Busy/dismiss lifecycle and exact balances. Tests used memory-only profiles and stubbed Save, with input shielding removed afterward. Build has 48 matching sources and 15,991 instances; final Studio parity/cleanup passed 50 checks. Production ServerMain restored, temporary scripts/remotes removed, Studio in Edit. No publication or original root place overwrite. Native touch/gamepad, low-end performance and multiplayer remain unverified; next test on phone before publishing. Workspace report: HATCH_ANIMATION_IMPLEMENTATION_STATUS.md.

## Rationale
One implementation preserves uniform timing, reveal effects and Continue behavior. Overlay ownership also prevents deferred destruction callbacks from clearing the next animation's Busy state.

## Consequences
Only the visual module changes; device performance remains to be smoke-tested.

## Affected documentation
[[01 - Game Projects/Fight a Pet/UI and HUD Inventory]]; [[01 - Game Projects/Fight a Pet/Systems/Egg Rarity and Rewards]]; [[01 - Game Projects/Fight a Pet/Testing and Verification Log]].

## Supersession
Supersedes only the animation behavior of [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]. Other purchase/vendor decisions remain active.
