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

# Consistent style across action VFX

## Context and options
After the pack audit, the user clarified that each breathing/style should have its own coherent effect set, using fire for kick, sword swing, block and dash as the example. Alternative mixed-element per-action styling was not selected.

## Decision
Decision status: **accepted**. Authority: user, 2026-10-30 (Asia/Manila).

## Accepted visual organization — 2026-10-30
Source: user clarification in this chat. Organize effects **by breathing/style, then by action**. Every style's kick, sword swing, block and dash visuals must match that style. For the user's Fire example, all four actions must be fire-themed. Do not assemble its action set using unrelated elemental appearances.

The four action categories are confirmed visual-planning categories; exact input/physics/combat behavior, player style selection, unlocks, roster, stats and skill count remain undecided. Fire is the user's example, not approval of a complete style roster. Internal logical action labels may be Kick, SwordSwing, Block and Dash; this does not authorize reorganizing the original assets.


## Rationale and consequences
Maintain one recognizable visual identity across a style's actions. Source `FlameBreathing` is the relevant inspected fire group; it contains M1 templates and other effects, but no dedicated children named Block or Dash. Suitable fire block/dash presentation still requires mapping/adaptation; no ready-made complete Fire kit is claimed. Generic source effects may be candidates only after they are adapted to the same fire identity. Exact mappings, scaling, color/texture changes and playback remain proposed.

Suggested logical organization for documentation: Fire Style / Kick, SwordSwing, Block, Dash. Final displayed naming (Fire/Flame/Breathing), assets, folder layout and roster remain open. No original assets moved, renamed or changed; no Studio access or implementation in this decision task.

## Affected documentation
[[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]] · [[01 - Game Projects/ANIME SOCCER/GAMEPLAY MECHANICS]] · [[01 - Game Projects/ANIME SOCCER/VFX AND ASSET CATALOG]] · [[01 - Game Projects/ANIME SOCCER/ELEMENTAL SWORD PACK ANALYSIS]] · [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]] · [[01 - Game Projects/ANIME SOCCER/DECISIONS AND CHANGELOG]].

## Supersession
No earlier accepted decision is replaced. This clarifies the visual organization; the prior cross-style review shortlist remains an asset-review proposal, not a mixed-style gameplay loadout.


## [2026-10-30] Accepted clarification — chosen style determines action VFX
Source: latest user confirmation in this chat. The action visuals depend on the style/breathing the player chooses. A player choosing Fire uses fire-themed kick, sword swing, block and dash effects; other chosen styles use their own matching visual set. Player choice of style is confirmed; how styles are obtained/selected, when switching is allowed, whether selection persists, the full roster and any gameplay/stat differences remain open. This supersedes only earlier statements that player choice of style itself was undecided. No Studio/source-asset changes or implementation authorized.
Decision: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Consistent style across action VFX]].


## Partial supersession — style acquisition details
[[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Voted team matches and style-sword progression]] now confirms three default style choices including Fire/Water and purchase of additional styles with earned money. This supersedes only the earlier claim that all acquisition direction was unknown. Beast is an assistant recommendation for the third default; exact full roster, prices, earning methods and switching remain open. Chosen-style consistency across kick/swing/block/dash remains accepted.
