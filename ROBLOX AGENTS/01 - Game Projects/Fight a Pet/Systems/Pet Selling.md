---
type: system
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-16
updated: 2026-10-16
tags:
  - roblox
  - project/fight-a-pet
---
# Pet Selling

## Current implementation
Merchant NPC/stall in the Enhancement wing at (-30,4,-273), with E / Sell Pets ProximityPrompt. Idempotent WorldBuilder installation supports existing worlds/new builds. SellController provides inventory cards, grey locked Mount/Garden entries, green checks, Common/Uncommon quick-select toggles, a 50-pet cap, exact Coin cart, Clear and SELL CONFIRM, narrow stacked layout and successful-sale Coin VFX/SFX. Uses UIConfig's Gold Coin mapping from C:/roblox stuff/assets/icon/icon_02.png and established rounded gradients/strokes/FredokaOne styling.

RequestSellPets is a RemoteFunction. Server independently rechecks ownership, saved Equipped AND actual mount ID, Garden status, living character, Merchant proximity, run/busy flags, and bounded/deduplicated ID arrays. Invalid/unowned/protected IDs are ignored; no eligible IDs rejects. Prices use catalog species, validated saved rarity and mutation. Client totals are ignored. One detached candidate Save removes pets and adds Coins together; live state swaps only after success. False/throwing saves preserve pets/Coins. Removed IDs cannot award again. Index discoveries/claims/bonuses, rewards, other currencies, Power, upgrades and rebirth progress remain. No profile schema change.

## Economy
User approved tuning below the 25-Coin hatch economy rather than keeping the supplied examples. Final base prices: Common 4, Uncommon 12, Rare 30, Epic 80, Legendary 200, Mythic 600, Ancient 1500, Divine 5000, Void 15000, Celestial 50000. Gold x5, Diamond x15. Normal-pet expected resale under current weights is 14.59765 at 1x Luck and 22.54365 at max 3.5x. Individual rare results can exceed the egg price; this is an expected-value calculation, not measured natural progression.

## Evidence and limits
Current task evidence: tests/sell-system-results.json 531 server checks; sell-live-results.json 21 actual-client/RemoteFunction checks; sell-layout-results.json 11 capacity/container-layout checks; sell-persistence-results.json 13 actual isolated backend checks. Total 576 passed. Final 57 checks in sell-studio-parity-results.json prove 54 source hashes, restored/enabled Main, removed fixtures and installed Merchant. verify_sell_build.py passed: build/fightApet-current.rbxl contains 15,999 instances and 54 matching production scripts. Final native UI screenshot build/sell-ui-preview.png was inspected with model thumbnails, locked cards, four selected pets and 216-Coin total.

Persistence verification used copies of production InventoryManager/SellService with only a unique store namespace and no-run/no-mount test stubs. Final namespace FightAPet_SellVerify_a9f5b7f90f6a4ff5, key p_-177001. Native Save committed two sold pets for 850 Coins; uncached GetAsync found balance 1350 and only the two protected pets. Clearing the in-memory profile then production Load proved removal/payment persisted. Index, check-in, shards and rebirth state survived; replay rejected, lease released and the unique key removed. Normal player profile stores were untouched. Session UI/security tests used memory-only profiles/stubbed Save; all fixtures/overrides/control remotes were removed and Studio returned to Edit. No publishing/root-place overwrite.

Unverified: genuine concurrent real clients/server hops, adverse networking/service-outage recovery, native phone/gamepad operation and natural progression balance. Narrow layout tests resize the container, not a physical device. Next: private device/multiplayer review before publication. Earlier hatch viewport capture findings remain separate; Merchant thumbnails visibly rendered, without establishing a hatch-rendering fix. Workspace report: PET_SELLING_IMPLEMENTATION_STATUS.md.

## Sources and links
Current sources: C:/roblox stuff/game/fight a pet/src/SellService.luau, SellController.luau, EconomyConfig.luau, WorldBuilder.luau, ServerMain.server.luau, ClientMain.client.luau. User task specification and explicit price-tuning choice in the 2026-10-16 conversation.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]]
[[01 - Game Projects/Fight a Pet/Systems Index]]; [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment]].


## [2026-10-18] verified local | Merchant rebalance and300 pets
User requested Backpack/Luck costs and selling values follow the restructured10K-egg economy,and exactly300 pet storage. UpgradeConfig now derives starting Backpack cost4*eggPrice=40000 and Luck6*eggPrice=60000,preserving1.2x/1.25x growth,nearest10-Coin rounding and50-level caps. Last costs303347940/3363116310. Existing purchased levels preserved,no refunds/reset. Backpack remains only shop-based3+level (max53 banked dungeon eggs),independent of300-owned-pet storage. Speed/range prices unchanged.
Economy.MaxPets100→300 updates HatchService guard/MAX and displayed hatch capacity from shared config. Existing pets are not deleted. Resale ratios now follow10K price:Common1600,Uncommon4800,Rare12000,Epic32000,Legendary80000,Mythic240000,Ancient600000,Divine2000000,Void6000000,Celestial20000000. Gold5x/Diamond15x retained. Preserves previously approved25-Coin economy proportions via400x rescaling. Expected Normal resale5839.0599 at1xLuck and9017.4593 atmax3.5x,below10000 hatch price. No hatch-probability changes. WorldBuilder old100-Coin backpack prompt replaced with generic four-upgrade text.
Changed UpgradeConfig,EconomyConfig,WorldBuilder. tests/merchant_economy.luau and merchant-economy-results.json pass93 scoped checks through cloned production namespaces with save stub:all50 cost tiers,30 rarity/mutation values,expected returns,actual service purchase/deductions/preserved levels,299→300 and291→300 MAX transactions/full rejection,actual12K+24K sale/removal/replay rejection. No normal account-store changes except normal pre-restart save; no new backend transaction test. Client prices/capacity independently reviewed against current profiles. Build refreshed16029instances/76sources;normal Play running,isolated test namespace removed,no publication. Next:user verifies new merchant prices/storage and natural progression balance.
Vault consulted:AI Instructions/current state,Pet Selling system (approved expected-return policy),current UpgradeConfig/EconomyConfig/HatchService/SellService/WorldBuilder and prior session project context. Latest300-pet request supersedes recent explicit100-pet preference.
