---
type: decision
scope: project
project: Fight a Pet
status: accepted
created: 2026-10-16
updated: 2026-10-16
tags:
  - roblox
  - garden
---

# Garden entities and rarity Power

## Context and authority
The user supplied the active Garden Pet Entities, Power Math and Visual Pop-ups specification on 2026-10-16. Workspace C:/roblox stuff/game/fight a pet; connected Studio place 138632412329123. This extends the existing Garden/rebirth system.

## Decision
PowerConfig now defines base PPS Common 1, Uncommon 3, Rare 10, Epic 35, Legendary 120, Mythic 400, Ancient 1500, Divine 5000, Void 15000, Celestial 50000, multiplied by Normal 1/Gold 5/Diamond 15. Diamond Celestial generates 750,000 base Power/s. Existing additive Index bonuses and active 2x playtime boost multiply each contribution; labels/popups show effective amounts, while BasePPS attributes retain the raw formula.

RanchManager welds massless pet models to anchored pedestals and adds rounded, thick-stroke FredokaOne BillboardGui cards in Mutation/Name/Rarity/PPS order. Normal mutation is hidden; Gold yellow, Diamond cyan, rarity uses RarityConfig. Long names scale within the card. Pedestals have E / Retrieve Pet prompts. GardenService validates ownership, own bed/distance, hub/living/run/busy state and slot capacity; placement/retrieval saves a detached candidate before swapping live state. Failed/throwing saves preserve assignments; placing an equipped pet removes its mount only after success.

PowerService credits the pooled rate every elapsed hub second, refreshes equipped damage/MaxHP while retaining health fraction, and fires per-pet UpdateGardenVisuals payloads. GardenVisuals creates only local popups with UIStroke: + compact amount, rises 4 studs, grows 28 to 32, fades and destroys after 0.8 seconds. Immediate replacement/cleanup keeps one active popup per pet. Server sessions/InRun/InDungeon and locks/pending saves suppress credits. Dungeon epochs plus monotonic sequences/timestamps reject stale events; flag/state changes clear active popups on the next client event cycle. Dungeon elapsed time is not caught up.

## Rationale and consequences
The supplied rarity table replaces the older mutation-only base increment. Existing Index, timed gift, rebirth retention and +1 Garden-only slot rules remain. Effective per-pet labels and events sum to the actual pooled credit. There is no offline or dungeon income catchup. The passive rate change materially changes progression and needs natural balance review.

## Verification
574 current scoped checks passed: garden-power-server-results.json 538 (including all 164 species x 3 mutations), garden-power-client-results.json 18, garden-power-live-results.json 7, garden-power-persistence-results.json 11. Actual live run entry prevented Power for 2.2 seconds and visual events for another 1.2 seconds; return resumed both. Production pedestal callback retrieved the pet and removed its popup. Native Studio window inspection showed the permanent tags; MCP screen_capture omits BillboardGui overlays, demonstrated with a plain diagnostic. Animated movement/fade/growth/lifetime were measured on actual client GUI/tween instances.

Native persistence used copied production InventoryManager/GardenService, namespace FightAPet_GardenVerify_dd248709fb554681, key p_-177002, with no-run/no-mount and plot stubs. Placement and retrieval committed through real Save, uncached GetAsync and production reload preserved Garden state/Power/Coins, lease released and the unique key removed. Normal player stores were untouched; other tests used memory-only profiles/stubbed saves.

Generated build/fightApet-current.rbxl has 16,003 instances and 57 matching production scripts. tests/verify_garden_power_build.py checks behavior evidence, build sources, RemoteEvent and 60 final Studio source/cleanup checks. Test fixtures/diagnostics/camera overrides were removed and normal ServerMain restored/enabled; final Studio Edit, no publication or root-place overwrite.

## Limitations and next action
Unverified: genuine concurrent real clients, native touch/gamepad and low-end performance, adverse service/network failures and natural progression balance at the much higher rarity rates. Imported animation asset-access warnings remain unrelated. Next: private multiplayer/device and progression review before publication. Workspace report GARDEN_POWER_IMPLEMENTATION_STATUS.md contains the requirement audit and evidence inventory.

## Supersession and affected documentation
Supersedes the mutation-only PPS portion of [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]; preserves its pause/scaling/retention rules. Extends [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]].
Affected: [[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth]], [[01 - Game Projects/Fight a Pet/Systems/Safezone and Garden]], [[01 - Game Projects/Fight a Pet/UI and HUD Inventory]], [[01 - Game Projects/Fight a Pet/Testing and Verification Log]]. Raw Sources untouched.


## [2026-10-16] session | Numbered Garden throne states
Extended/superseded in placement/UI/cap by [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Numbered Garden throne states]]. Maximum 12 numbered thrones, exact saved assignments, unequipped-only placement through physical prompts/RPCs and floating stacked stats replace the rectangular info card and inventory toggle/auto-unequip. Existing power math/bonuses/pause retained.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Numbered Garden throne states]]

