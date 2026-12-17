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

# Decisions/2026-10-30 - Voted team matches and style-sword progression

## Context and options
Source: user concept message plus follow-up replies in this chat on 2026-10-30 (Asia/Manila), and REF-005. User asked to establish the core concept, suggest a timer, inspect imported assets/UI before future tweaks, and document the map direction. No development request was made.

## Decision
Decision status: **accepted** for these user requirements:
- Match formats: **3v3 and 5v5**, selected by a vote within the server.
- Following the user's explicit reply, randomly select **6 or 10 players from the whole server**, then randomly assign equal teams. Voting for the losing mode does not exclude a player from the selection pool.
- Players not selected wait until the current match finishes. No bench priority, automatic substitution or mid-match joining rule has been approved.
- Regulation is **time-based**: a goal target does not end it early. Tied scores at regulation expiry lead to **first-goal-wins overtime**, confirmed by the user's follow-up replies. No overtime cap or timeout fallback is chosen.
- Core action categories: kick, sword swing and block. Chosen breathing/style determines matching effects; dash remains a previously accepted style-effect category. Exact action behavior and input mapping are still open.
- New players have **three default breathing/style choices**. **Fire and Water** are confirmed members; the user asked the assistant to suggest a common-looking third.
- Players can earn enough money to buy additional breathing/styles. Earning sources, prices and currency name are not set.
- Swords come from purchased crates with rarity-based odds. Higher-rarity crates improve the chance of higher-rarity swords. Tier names, individual sword assignments, costs and numeric odds are not set.
- Use the imported **Roll GUI** for crate-opening presentation, and analyze the imported HUD before adapting it to this game.
- Map direction: the supplied low-poly island/lobby/field reference with an added arena audience/stands.

Specific user replies confirmed whole-server random selection, overtime instead of a draw at regulation expiry, first goal wins overtime, and Fire/Water among three default style choices.

## Proposals kept separate
- **4:00 regulation for both modes** as a first playtest target. This is a design recommendation, not a confirmed rule or a measured optimum. It gives both modes the same clear expectation while keeping normal bench waits shorter than a long traditional match.
- **Beast Style** as the third default: a physical/slash theme that feels more basic than lightning/moon effects and already has a `BeastStyle` source group. This is an assistant recommendation, not yet user-approved; no rarity/stat rating or completed action set is inferred.
- Optional round staging for later discussion: 20-second vote, 5-second kickoff countdown, 10-second results. These are proposals only; goals/reset clock behavior is undecided.

No exact sword rarity tier list, crate odds/costs, style prices, rewards, sword stats, combat rules or monetization is approved. Asset demo values/labels are evidence, not accepted game settings.

## Rationale and consequences
Short server rounds connect the shared lobby to one selected group of players at a time. Random selection can bench someone repeatedly; golden-goal overtime has no specified upper time bound. These are design questions, not permission to add queue priority or a timeout. Chosen style VFX and sword appearance require a later compatibility decision.

## Evidence and implementation state
Read-only inspection identified `Workspace.Swords` (48 Models), `StarterGui.MainHUD`, `StarterGui.Lootbox` and `StarterGui.Roll` in authored Edit state, after observing an earlier user-started Play session. Full sources of thirteen imported UI scripts were captured without requiring/executing them. [[01 - Game Projects/ANIME SOCCER/IMPORTED SWORDS AND UI ANALYSIS]] documents the difference between early runtime and later Edit snapshots. [[01 - Game Projects/ANIME SOCCER/MAP CONCEPT]] preserves the user PNG and its limits.

## Affected documentation and supersession
[[01 - Game Projects/ANIME SOCCER/CORE GAME CONCEPT]] · [[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]] · [[01 - Game Projects/ANIME SOCCER/GAMEPLAY MECHANICS]] · [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]] · [[01 - Game Projects/ANIME SOCCER/OPEN QUESTIONS]] · [[01 - Game Projects/ANIME SOCCER/VFX AND ASSET CATALOG]] · [[01 - Game Projects/ANIME SOCCER/DEVELOPMENT ROADMAP]]. Supersedes discovery-era claims that match format, match loop and progression are entirely undefined; prior logs remain historical. Supplements [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Consistent style across action VFX]] with three default choices and purchasable additional styles. That prior decision's acquisition-unknown statement is partially superseded; selection UI/switching details remain open.
