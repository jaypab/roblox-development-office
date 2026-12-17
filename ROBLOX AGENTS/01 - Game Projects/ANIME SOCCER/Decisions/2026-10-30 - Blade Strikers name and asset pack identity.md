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

# Blade Strikers name and asset pack identity

## Context and options
Source: this chat, 2026-10-30 (Asia/Manila). User chose Blade Strikers over the temporary title, said they created its place, requested a connection check, then confirmed the separately connected Elemental Sword pack is this project's asset source and requested analysis before their transfer.

## Decision
Decision status: **accepted**. Authority: user. Project title: **Blade Strikers**. Asset pack ASSET-001 belongs to this project for documentation and inspection. Only read-only inspection is authorized at this stage; transfer, original asset changes and development remain deferred.

## Observed identity
- `list_roblox_studios`: Blade Strikers (placeId `98732023665160`), session `4275056d-3254-493a-b39c-0ab5f47ad361`.
- `get_studio_state`: target Edit mode, Edit DataModel focused and available.
- Source pack session `02c5b290-233c-4057-b2d9-b7fb363e7049`; source game.Name matches filename, game.PlaceId `0`, Edit mode. Absolute disk source: `C:\roblox stuff\assets\Elemental_Sword_Combat_VFX_Pack_STAFF-1485449218242908200.rbxl`.

## Rationale and consequences
Keep existing documentation/Raw Sources folder paths stable while updating project metadata/title. Session IDs must be rediscovered later. Connection success does not establish target gameplay implementation, cloud-save completion or published readiness. Source ownership is user-provided context; external texture/mesh availability and rights were not independently audited.

## Affected documentation and supersession
Partially supersedes the temporary name in [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Initial concept and documentation boundaries]] with reciprocal link. [[01 - Game Projects/ANIME SOCCER/README]] · [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]] · [[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]] · [[01 - Game Projects/ANIME SOCCER/VFX AND ASSET CATALOG]] · [[01 - Game Projects/ANIME SOCCER/ELEMENTAL SWORD PACK ANALYSIS]]. No gameplay mechanics were finalized.
