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
# Multi-hatch and upgrade vendor

## Context and problem
The user goal requests 1–10 paid hatch batches, dynamic wallet-based UI, simultaneous pet reveals and a two-path 50-level NPC vendor. Prior implementation had a direct single hatch, an eight-slot one-click vendor and six rarity tiers. The new seven-tier rates total 100.01%; Mythic initially had no model assignment.

## Options
Mixing banked eggs into Coin affordability versus explicit separate modes; preserve the requested Coin-only formula and free egg rewards using separate modes. Reset/reclassify existing GRIFFIN versus future-only Mythic; user chose GRIFFIN and existing saved rarities are retained. Relative-weight normalization resolves the non-unit probability total without silently deleting a tier.

## Decision
The user supplied the Multi-Hatch System & Upgrade Vendor goal and explicitly selected GRIFFIN for FUTURE Mythic hatches; existing saved pet rarities remain unchanged. Safezone NPC is named Upgrades, with Humanoid, anchored vendor model, nameplate and UpgradePrompt. Both the NPC and existing counter prompt open UpgradeUI. Incubator proximity and the HUD hatch action open HatchUI after server proximity/state checks.

Coin hatch price remains 25. Open 1 and dynamic Open X (X=clamp(floor(Coins/25),1,10)) display exact batch costs using the supplied Gold Coin icon_02.png asset mapping. Paid batching never consumes banked eggs. A separate free Banked option preserves extracted and Day 7 reward eggs, up to 10 per batch; Rare-or-better guarantees remain. RequestHatch(amount) is a RemoteFunction returning success, an ID array and pet descriptors. RequestBankedHatch is a separate RemoteFunction. Server validates integer 1–10, living character, hub/no active run, incubator proximity, save/inventory locks, cooldown, CURRENT Coins and all required empty slots in the 100-pet inventory. Oversized batches reject in full with Inventory Full; no partial charge. Every pet roll, Coin/egg deduction and Index discovery is committed in one saved candidate before the live profile swaps. Failed/throwing saves and RNG errors do not partially award/spend.

Multiple pets bypass the single egg shake. A fading CanvasGroup grid displays all received models simultaneously in rarity-colored ViewportFrames, with names, rarities and Continue. The responsive grid accounts for the HUD UIScale; ten actual pets were visually inspected as five columns by two rows with all cards inside the viewport. Single hatches preserve the existing shake/reveal. UpgradeUI has two large vertical Backpack and Luck panels, current stats/levels, exact next Coin price (commas, not rounded estimates), max-level state and Gold Coin icons.

UpgradeConfig defines 50 costs per path: Backpack cost at level L=round-to-nearest-10(100*1.2^(L-1)); Luck=round-to-nearest-10(150*1.25^(L-1)). Each Backpack level adds one slot from base 3, max 53 at level 50; prior capacity converts to purchased levels without loss (legacy capacity 8→level 5). Each Luck level adds 0.05 to the multiplier from 1.0, max 3.5x. These prices/increments are configurable implementation defaults, not numeric values supplied in the task. Upgrade purchases verify current server level/cost, Coins, living hub character and NPC proximity, then save a locked candidate before applying levels/attributes. Stale-tier replays reject. MaxBackpackCapacity and HatchLuck attributes are derived from saved upgrade levels, not trusted client attributes. Both upgrade paths survive rebirth; rebirth still grants ONLY a Garden slot.

Base relative rarity weights are Common 6000, Uncommon 2500, Rare 1000, Epic 400, Legendary 90, Mythic 10, Ancient 1. The supplied percentages sum to 100.01%, so their relative weights are preserved and normalized by the weighted total (10001 at 1x); this choice was disclosed during implementation. Luck multiplies Uncommon through Ancient weights before normalization while leaving Common's weight unchanged. Future Mythic GRIFFIN uses stat multiplier 5 between Legendary 4 and Ancient 6, an implementation default. Epic retains Chupacabra. Existing Epic GRIFFIN records stay Epic. The species/variant Index remains 27 entries and retains discovery/claim keys; GRIFFIN catalog labels now show its future Mythic tier.

Profile schema v6 persists Upgrades.Backpack/Luck alongside existing Coins, pets, mutations, eggs, Index, rewards, boost expiry and rebirth state. Runtime attributes and snapshots expose derived capacity/Luck. Studio and generated builds install/upgrade the vendor idempotently without rebuilding existing gardens.

## Rationale and references
Saved candidates keep a whole batch/upgrade together and protect balance/ownership under failures. Server-owned levels/weights avoid trusting client multipliers or stale prices. A separate banked flow preserves extraction and retention rewards while paid UI remains predictable.

Primary API references checked 2026-10-16: [RemoteFunction](https://create.roblox.com/docs/reference/engine/classes/RemoteFunction), [client/server security](https://create.roblox.com/docs/scripting/security/client-server-boundary), [uncached DataStore verification](https://create.roblox.com/docs/cloud-services/data-stores/versioning-listing-and-caching). FULL HUD UI PACK Simulator (1).rbxl was read with the binary inspector (14 UICorners and 226 UIStrokes); existing FredokaOne/dark-stroke/rounded UI helpers were reused. The provided icon_02.png was visually inspected; UIConfig.Coin already maps that source to rbxassetid://124060836382528. No new asset upload was needed.

## Verification
Current task evidence: tests/multihatch-upgrades-results.json — 282 passing server checks; multihatch-live-results.json — 57 passing normal-entrypoint/client/RemoteFunction checks; multihatch-persistence-results.json — 25 passing actual backend checks; multihatch-rewards-regression-results.json — 108 passing current-schema reward checks. Total 472. Coverage includes every cost tier, 100 purchases to level 50, probability boundaries/seeded Luck frequencies, malformed/distant/run/busy requests, save/RNG failures, exact Coin deductions, 7- and 10-egg batches, unique IDs, capacity limits, banked Rare eggs, Mythic GRIFFIN, Index migration, upgrade attributes, rebirth retention and gift regressions. Live UI exercised wallet values 24/25/49/50/174/175/250/1000, all ten model viewports, rarity colors, full viewport bounds, actual paid/banked/upgrade RPCs and max-level/distant/full-inventory rejection. Ten-pet grid and two-panel Upgrades screenshots were inspected.

Real persistence used copies of production InventoryManager/HatchService/UpgradeService with ONLY the DataStore namespace changed, plus a no-run test stub. Namespace: FightAPet_HatchVerify_1e7a61bc496c4376. Normal player stores were untouched. Native UpdateAsync saved the ten-egg batch and both upgrades; GetAsync with UseCache=false verified all ten awarded IDs, eleven owned pets, exact balance 500, capacity 4, Luck level 1, banked Rare Egg and existing reward/boost state. Clearing the test profile table and calling the production Load restored the record. A conflicting lease was rejected, normal lease release succeeded and the unique verification key was removed.

tests/verify_multihatch_build.py passed: build/fightApet-current.rbxl contains 15,991 instances and 48 verified source scripts, with three new RemoteFunctions and two menu events. tests/multihatch-studio-parity-results.json records 48 matching normalized source hashes plus restored/enabled normal server and removed test runtimes (50 checks). Final exact-price formatting and Edit-mode NPC installation were also checked. Studio returned to Edit. Temporary profile/clock/store overrides, cloned runtime modules, control RemoteEvent and acceptance scripts were removed. No publication or root fightApet.rbxl overwrite.

## Consequences
Verified persistence is a real isolated backend round-trip/reload and conflicting-session attempt, not a production-account server hop or two concurrent real clients. Service-outage ambiguity/recovery, native touch/gamepad, adverse networking, full natural progression and long-term upgrade/Luck balance remain unverified. Next: review progression prices/Luck on a private multiplayer/device test before publishing. Existing unrelated tutorial/onboarding work remains planned.

## Affected documentation and supersession
[[01 - Game Projects/Fight a Pet/Systems/Egg Rarity and Rewards]] · [[01 - Game Projects/Fight a Pet/Systems/Backpack and Capacity Upgrades]] · [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment]] · [[01 - Game Projects/Fight a Pet/UI and HUD Inventory]]. Extends [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]] and [[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]]. Supersedes historical six-tier rolls, eight-slot shop cap, one-click vendor and direct-incubator-only single hatching. Does not replace the Garden-only rebirth reward or rare mutation-material drop rules. Raw Sources/history are preserved.


## [2026-10-16] session | Uniform hatch animations
The user's latest chat requests animated multi-egg/Coin openings and then explicitly asks to apply the same animation to one egg. All counts 1–10 now share shaking eggs, cracks, flash and pet pop reveals in src/HatchingAnimations.luau. Single hatches use a larger centered card; batches stagger by 0.055 seconds. Continue stays unavailable until completion. This supersedes the earlier immediate batch grid and independent single shake. Purchase economics and persistence are unchanged.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Uniform hatch animations]]



## [2026-10-16] session | Environment and full animal roster expansion
Nine-species/seven-tier/27-entry statements are superseded for current sources by the approved environment/full-roster expansion: ten populated rarities, 164 Normal species and 492 Index entries. Existing saved rarity labels and old claim keys remain. Coin prices, batching, Luck/vendor behavior and uniform animation decision remain active.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]

