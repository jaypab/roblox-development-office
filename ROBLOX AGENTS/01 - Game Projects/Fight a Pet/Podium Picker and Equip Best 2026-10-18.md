---
type: implementation
project: "Fight a Pet"
status: verified-local
date: 2026-10-18
---

# Podium picker performance and Equip Best — 2026-10-18

Completed the user's picker performance request and clarified Equip Best behavior: rebalance all unlocked podiums using the strongest owned garden pets, replacing weaker placed pets, with clear handling when the best pets are already placed. This supersedes the initial empty-slots-only interpretation before it was released.

## Picker performance

Measured the pre-change production picker on jayycreation's 230-pet inventory: opening cloned229 model previews synchronously in459ms; an unchanged update cloned all229 again in423ms. Frequent production state updates repeatedly performed this work.

ThroneController now creates at most12 cards per page, sorts eligible pets by actual base Garden PPS, and creates one 3D preview per frame after the panel opens. A generation token cancels stale preview work when closing/changing pages. Relevant inventory keys preserve cards/previews on power-only/unchanged updates. Reopening resumes unfinished previews; pagination keeps every eligible pet reachable. InventoryUIController records state while hidden without constructing its full inventory, so podium placement/state sync does not rebuild a second hidden set of230 previews. Normal inventory opening still renders its inventory on demand; this task does not claim pagination of every other UI.

Final same-host test with a synthetic230-pet copy: opening13.12ms with zero synchronous model clones; initial page12 previews; unchanged update0.99ms with zero clones. Host measurements are not mobile/network guarantees. See before/client result JSONs.

## Equip Best behavior

The picker has EQUIP BEST. My Pets also has EQUIP BEST PODIUMS, usable near any owned unlocked podium even when every podium is occupied. Both call the server-authoritative RequestEquipBestPodiums RemoteFunction.

GardenService.EquipBest considers inventory and currently placed pets together. It ranks actual PowerConfig.PPS (rarity x mutation) and selects up to4+rebirths, capped12. The saved/actual riding mount stays equipped and is excluded. Missing models/invalid production are excluded. Equal-PPS ties prefer already placed pets, then stable ID. Already selected pets retain their valid podium slots; weaker pets return intact to inventory, and stronger selections fill remaining slots. The full change is one detached-candidate save and one Garden render; failure/exception cannot partially replace pets.

If the best available pets are already placed, the server returns a friendly success notice with zero changes and performs no save or Garden rebuild. No eligible pets, distance/ownership/unlock, busy/saving, dungeon/run and save-outage cases provide actionable messages. No user currency, pet ID, inventory count, riding mount or save schema is changed by the feature itself.

## Verification and final state

- tests/podium-picker-server-results.json:31 passing service checks for whole-garden replacement, PPS versus rarity ranking, saved/actual mount exclusion, unavailable models, weak-pet return, atomic save, rollback/exception/concurrency, fewer pets, deterministic ties, rebirth capacity, already-best no-save, and authority guards.
- tests/podium-picker-client-results.json:497 passing checks with the normal production server/client and a synthetic230-pet profile: measured performance, all eligible IDs/page boundaries, stable previews, cancellation/reopen, manual placement, failed-save feedback, whole-garden best score, My Pets full-garden access, no-op notice and distant action guidance.
- tests/podium-picker-interaction-results.json:real E still retrieves a pet after Equip Best; inventory count230 preserved. A further actual E opened the empty podium picker for the screenshot.
- tests/podium-picker-parity-results.json:76 source/cleanup/remote checks pass. All73 production sources match current Studio/package. Exact test fixtures removed; normal ServerMain/ClientMain enabled.
- python tests/verify_podium_picker.py verifies605 recorded checks, benchmark bounds, all73 build/source hashes, RemoteFunction class and rendered screenshot integrity.
- Separate build/fightApet-current.rbxl refreshed:16,023 instances/73 matching production sources. Studio restored to Edit. Root place untouched; not published.

Tests replaced profile load/save and leaderboard submission with memory-only fixtures; no actual account inventory was changed for testing. The original live profile was inspected only for the before benchmark. The initial UI save-failure check hit the normal400ms garden request cooldown; the test now waits before isolating save failure, and final tests pass. Prior podium prompt-rebinding fix remains intact.

Changed production: GardenService, ThroneController, InventoryUIController, ServerMain. Build/deploy tools install RequestEquipBestPodiums. New isolated server/client/bootstrap tests, results, verifier and build/podium-equip-best-picker.jpg.

Vault context: current Podium Retrieval Fix 2026-10-18 read, with previously consulted project state/requirements and vault policy retained in session context. Current local inventory, Garden, Power, podium interaction, build/deploy and test sources inspected. Next step: user review in Play; native mobile/low-end and published verification remain release checks.

[[Podium Retrieval Fix 2026-10-18]]

![[Attachments/Podium Equip Best 2026-10-18/podium-equip-best-picker.jpg]]
