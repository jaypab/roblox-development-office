---
type: implementation
project: "Fight a Pet"
status: verified-local
date: 2026-10-18
---

# Pet GUI rarity organization — 2026-10-18

Implemented the user's revised objective: My Pets and Place Pet / Podium sort highest rarity first; remove the redundant Manage your garden pets interaction; Pet Index remains lowest rarity first with clear separators for all ten tiers.

RarityConfig.ComparePets provides a shared display comparator: Celestial, Void, Divine, Ancient, Mythic, Legendary, Epic, Rare, Uncommon, Common. Within one rarity, Diamond precedes Gold then Normal; species and unique ID stabilize ties. Inventory sorts a copy, preserving saved pet array order. Its refresh key includes species and saved rarity. The podium picker retains its12-card pages, deferred previews and stable refresh key, but now uses rarity before production. Its description says highest rarity first. Equip Best's server algorithm still ranks actual Garden PPS; this display change does not alter production or hatch probabilities.

WorldBuilder no longer creates GardenPrompt. Its existing-world path removes saved legacy GardenPrompt instances. Removed the old ServerMain GardenPrompt listener, and deleted eight existing instances from Studio Edit. The96 podium prompts, retrieval and Equip Best remain available.

Pet Index now has ten full-width colored headers, Common through Celestial, with discovered/total counts. Each header owns its rarity's grid of Normal/Gold/Diamond entries. All303 entries and claim keys remain unchanged. Section heights account for the responsive UIScale so headers cannot overlap prior cards. Visible-only, frame-spread previews avoid eagerly cloning all303 discovered models. Labels in My Pets/podium cards scale to keep full long pet names within their bounds.

## Current evidence

- tests/rarity-gui-client-results.json:1,649 passing checks on a synthetic331-pet profile using the normal production client/server. Every adjacent My Pets/podium pair is rarity-descending; first/last tiers correct; all eligible pets reachable across pages; original profile order unchanged; all303 Index entries match their headers and fit within section bounds; all ten section headers ascending and non-overlapping; last header reachable; old Garden prompts absent and96 podium prompts retained. Picker opening measured14.58ms and initially10 visible Index previews.
- tests/rarity-gui-garden-results.json:31 unchanged Equip Best/authority/atomic-save regression checks pass.
- tests/rarity-gui-scale-results.json:20 section/card-fit checks pass at HUD scales0.7 and1.0, in addition to the normal0.76 test host scale.
- tests/rarity-gui-label-results.json:343 inventory/podium labels verified to fit their card bounds.
- tests/rarity-gui-parity-results.json:77 checks pass for all73 source hashes, fixture cleanup, normal startup, zero GardenPrompt instances and96 podium prompts in Edit.
- python tests/verify_rarity_gui.py passes:1,778 recorded checks, exact73-source Studio/package/separate-build parity, and three nonblank rendered Index screenshots.
- Final accepted screenshot files: build/rarity-index-common-final.jpg, rarity-index-uncommon-final.jpg, rarity-index-celestial-final.jpg. Initial captures and unscaled section attempts are diagnostic only; they are not final evidence. A screenshot review caught responsive double-scaling before completion; corrected and every card bound rechecked.

All verification profiles were memory-only copies; actual account pets/progress/discoveries/claims were not edited for testing. Studio is restored to Edit with normal ServerMain/ClientMain enabled and exact test fixtures removed. Separate build/fightApet-current.rbxl refreshed:16,023 instances/73 matching production sources. This separate build inherits older saved geometry, with the legacy prompt removed by startup cleanup; current Studio Edit already has zero such prompts. No publishing or root-place overwrite.

Changed production: RarityConfig, InventoryUIController, ThroneController, PetIndexController, WorldBuilder, ServerMain. Added isolated GUI/bootstrap tests, saved results, verifier and accepted screenshots. No rarity assignments, hatch pools, Garden PPS or account save schemas changed.

Vault context: read Podium Picker and Equip Best 2026-10-18; prior vault policy/project overview/state/decisions remain session context. Inspected current source files for the affected displays, world prompt creation and server hookup. This supersedes only the previous picker display PPS sort, not Equip Best selection behavior. Next step: user review in Play. Published/mobile/low-end verification is not claimed.

[[Podium Picker and Equip Best 2026-10-18]]

![[Attachments/Pet GUI Rarity 2026-10-18/rarity-index-common-final.jpg]]

![[Attachments/Pet GUI Rarity 2026-10-18/rarity-index-uncommon-final.jpg]]

![[Attachments/Pet GUI Rarity 2026-10-18/rarity-index-celestial-final.jpg]]
