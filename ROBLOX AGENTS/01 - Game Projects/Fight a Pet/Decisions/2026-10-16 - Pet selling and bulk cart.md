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
# Pet selling and bulk cart

## Context and problem
User supplied the Pet Selling System & Bulk Sell UI objective on 2026-10-16. The full 164-species hatch pool needs voluntary inventory clearing while preserving equipped/Garden pets and collection history.

## Options
Keep example prices (approximately 63.24 expected Coins per 25-Coin hatch) or tune prices below hatch return. User explicitly selected tuning. Full candidate save was chosen to commit pet deletion and payment together.

## Decision
User approved tuning below the 25-Coin hatch economy rather than keeping the supplied examples. Final base prices: Common 4, Uncommon 12, Rare 30, Epic 80, Legendary 200, Mythic 600, Ancient 1500, Divine 5000, Void 15000, Celestial 50000. Gold x5, Diamond x15. Normal-pet expected resale under current weights is 14.59765 at 1x Luck and 22.54365 at max 3.5x. Individual rare results can exceed the egg price; this is an expected-value calculation, not measured natural progression.

Merchant NPC/stall in the Enhancement wing at (-30,4,-273), with E / Sell Pets ProximityPrompt. Idempotent WorldBuilder installation supports existing worlds/new builds. SellController provides inventory cards, grey locked Mount/Garden entries, green checks, Common/Uncommon quick-select toggles, a 50-pet cap, exact Coin cart, Clear and SELL CONFIRM, narrow stacked layout and successful-sale Coin VFX/SFX. Uses UIConfig's Gold Coin mapping from C:/roblox stuff/assets/icon/icon_02.png and established rounded gradients/strokes/FredokaOne styling.

RequestSellPets is a RemoteFunction. Server independently rechecks ownership, saved Equipped AND actual mount ID, Garden status, living character, Merchant proximity, run/busy flags, and bounded/deduplicated ID arrays. Invalid/unowned/protected IDs are ignored; no eligible IDs rejects. Prices use catalog species, validated saved rarity and mutation. Client totals are ignored. One detached candidate Save removes pets and adds Coins together; live state swaps only after success. False/throwing saves preserve pets/Coins. Removed IDs cannot award again. Index discoveries/claims/bonuses, rewards, other currencies, Power, upgrades and rebirth progress remain. No profile schema change.

## Rationale
One shared valuation function keeps previews aligned with authoritative pricing, while server revalidation prevents client selections or totals from overriding ownership/protection. Bounded bulk requests and one saved candidate prevent duplicates and partial in-memory sales.

## Verification and consequences
Current task evidence: tests/sell-system-results.json 531 server checks; sell-live-results.json 21 actual-client/RemoteFunction checks; sell-layout-results.json 11 capacity/container-layout checks; sell-persistence-results.json 13 actual isolated backend checks. Total 576 passed. Final 57 checks in sell-studio-parity-results.json prove 54 source hashes, restored/enabled Main, removed fixtures and installed Merchant. verify_sell_build.py passed: build/fightApet-current.rbxl contains 15,999 instances and 54 matching production scripts. Final native UI screenshot build/sell-ui-preview.png was inspected with model thumbnails, locked cards, four selected pets and 216-Coin total.

Persistence verification used copies of production InventoryManager/SellService with only a unique store namespace and no-run/no-mount test stubs. Final namespace FightAPet_SellVerify_a9f5b7f90f6a4ff5, key p_-177001. Native Save committed two sold pets for 850 Coins; uncached GetAsync found balance 1350 and only the two protected pets. Clearing the in-memory profile then production Load proved removal/payment persisted. Index, check-in, shards and rebirth state survived; replay rejected, lease released and the unique key removed. Normal player profile stores were untouched. Session UI/security tests used memory-only profiles/stubbed Save; all fixtures/overrides/control remotes were removed and Studio returned to Edit. No publishing/root-place overwrite.

Unverified: genuine concurrent real clients/server hops, adverse networking/service-outage recovery, native phone/gamepad operation and natural progression balance. Narrow layout tests resize the container, not a physical device. Next: private device/multiplayer review before publication. Earlier hatch viewport capture findings remain separate; Merchant thumbnails visibly rendered, without establishing a hatch-rendering fix. Workspace report: PET_SELLING_IMPLEMENTATION_STATUS.md.

## Affected documentation
[[01 - Game Projects/Fight a Pet/Systems/Pet Selling]]; [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment]]; [[01 - Game Projects/Fight a Pet/Systems/Safezone and Garden]]; [[01 - Game Projects/Fight a Pet/Systems/Egg Rarity and Rewards]]; [[01 - Game Projects/Fight a Pet/Testing and Verification Log]].

## Supersession
Adds voluntary selling to [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]. The user's price tuning supersedes the task's example sell values. Existing hatch cost, mutation recipes, gift/shop behavior, collection claims and pet-retaining rebirth rules remain active.
