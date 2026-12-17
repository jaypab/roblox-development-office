---
type: verification
project: Fight a Pet
status: verified-local
date: 2026-10-18
---

# Mount Speed merchant upgrade and animation scaling

Implemented the user's Mount Speed goal in connected Studio place138632412329123. Merchant now has Backpack, Luck and Mount Speed panels, with three columns on the reviewed desktop viewport and responsive two/one-column layouts for narrower widths. Existing FredokaOne, thick outlines, rounded frames and Coin icon are reused. Prices use Shared.FormatNumber; physical speed effects retain fractional values such as+1.5 rather than truncating them through the currency formatter.

## Configuration and saved state

UpgradeConfig.MountSpeed:MaxLevel10,BaseCost2500,CostMultiplier2.5,BaseMountSpeed16,SpeedIncrement1.5. Level-n price is round-to-nearest-Coin(2500*2.5^(n-1)); first prices2500/6250/15625 and level10 price9536743. Level0 target16; level10 target31. Current bonus, riding speed, normal foot speed, next effect, next formatted cost and the independent ten-level cap appear in the panel. Other two paths retain their50-level caps. Luck percentages now round before integer formatting so a binary floating-point115% is not displayed as114%; tooltip describes all non-Common hatch odds.

Profile schema9 stores Upgrades.MountSpeed as level0–10 and MountSpeed as its derived numeric bonus. Existing version8 records migrate to level0/bonus0, preserving purchases/pets/progression. Ensure clamps invalid new levels and is idempotent. Server refresh exposes MountSpeed,MountSpeedUpgrade and MountSpeedLevel player attributes. Prices and bonuses are always calculated from server profiles; no client-supplied speed or price is accepted. RequestUpgrade retains proximity/living-character/inventory/run/rate/expected-tier guards and one detached-candidate save; failures preserve Coins and levels.

## Movement and animation

The earlier28 mount baseline is superseded by the requested16. PetStatsConfig provides unboosted16, including for pets outside the mounted controller. MountManager reads the authoritative profile and applies16+bonus only to an actual active mount with IsMounted=true. Mounted and IsMounted remain synchronized during equip/remove. Buying while already mounted updates the current target immediately. Dismount destroys the mount, clears active flags and returns the player's WalkSpeed and effective MountTargetSpeed to16. Purchased levels/bonus remain saved for the next ride. Backpack remains shop-only; rebirth rewards and coin economy are unchanged.

Walk playback uses target speed/base16, reaching31/16=1.9375x at level10. This corrects the former measured-speed/current-target division that would cancel the upgrade effect. Real AnimationTrack.AdjustSpeed receives the ratio while walking. Procedural PetAnimator (used when imported clips cannot play) advances a continuous gait clock at the same ratio, blending transitions and leaving idle at1x. It does not multiply an absolute timestamp when an upgrade changes, so phase does not jump. Only workspace.Mounts are watched; Garden animations and nonmounted pets do not receive the bonus. Movement attribute writes are cached when values are unchanged.

## Evidence

- tests/mount-speed-server-results.json:81 passing final-logic checks. Config/legacy migration, all ten purchases and costs, saved numeric bonus/replicated attributes, no dismounted buff, unchanged Backpack/Luck/Power/rebirth, cap/invalid-kind/stale-tier/insufficient/distance/dungeon guards, false/throwing-save rollback and unlock, actual physics movement, active flags, real imported AnimationTrack playback-rate property, and dismount reset.
- Final actual displacement measurements:base16.1152486481studs/s;max31.0044884898studs/s. These are controlled steady-state Studio measurements, not low-end-device benchmarks. An initial cold-start measurement was slow while scene/physics settled; an independent diagnostic then measured16.0098 at base. The fixture now waits for sustained velocity before measuring rather than weakening production movement rules.
- tests/mount-speed-client-results.json:17 passing checks with normal ServerMain/ClientMain and memory-only profiles. Three panels,2.5K/6.25K prices, ten-level cap, real purchase/failed-save/retry RPCs, fractional effect, live mounted purchase updating target19 at level2, actual Cat bone changes and procedural gait rates at16 and31, increased cadence, and dismounted16. Clock measurements0.9722222 and1.8847182 give approximately1.938x relative acceleration, matching31/16; frame sampling causes a small absolute offset.
- tests/mount-speed-persistence-results.json:13 actual isolated backend checks. Production namespace copies with only InventoryManager's store name changed to unique FAP_SpeedVerify_*. A negative fake test user bought levels1 and2; uncached backend read/reload proves Coins10000→1250, level2, raw bonus3, schema9 and preserved Backpack/Luck. Reloaded target19 mounted/16 unmounted. Lease released and test key removed. No default account data was loaded/written.
- tests/mount-speed-layout-results.json:three same-row tiles, correctly formatted starting2.5K price, buttons and details fit. Actual desktop MCP capture reviewed; additional moving-Cat captures show intact poses/normal rider seating at max speed. Native phone/gamepad and every-species visual review are not claimed.
- tests/mount-speed-percentage-results.json:one passing final display check:Luck115%(+15%). Total112 scoped runtime/backend/display checks.
- tests/mount-speed-parity-results.json:all76 current Studio sources match the package after line-ending/trailing-whitespace normalization; normal ServerMain/ClientMain enabled and exact fixtures removed.
- python tests/verify_mount_speed.py verifies scoped results/layout/cleanup and all76 current source files against build/fightApet-current.rbxl. Separate build16029instances/76sources refreshed, original root place preserved. No publication.

Imported-clip limitation remains explicit:the real imported Walk track in the test had Length0 because of existing asset permissions. Its Speed property correctly received1.9375; imported visual playback is not claimed repaired. Actual visible Cat procedural walking, bone transforms, continuous phase and scaling were verified, so mounts retain the working fallback. No new animation assets or permission changes were made.

Changed production:UpgradeConfig,UpgradeService,InventoryManager,PetStatsConfig,MountManager,PetAnimator,HubShopController. Added three integration/persistence test scripts, five scoped result files plus parity, and verify_mount_speed.py; refreshed package/build. Final next-effect caption reads the configured increment and displays the same selected+1.5 value.

Vault context consulted:AI Instructions,Home,Master Index,Development Log,Project Overview,Current Development State; Systems/Pet Riding and Combat and Backpack and Capacity Upgrades, with the recent shop-only-backpack correction retained. Latest user16-speed requirement supersedes earlier28-speed implementation. Raw Sources unchanged.

Final Studio Edit with normal startup restored; gameplay/client/persistence fixtures and namespace copies removed. Only memory profiles and a cleaned isolated DataStore were used. Next:private multiplayer/device and broader species/animation-permission review before publishing when requested.


# Faster Mount Speed tuning — 2026-10-18

User requested faster riding and a maximum-level test. Supersedes the earlier +1.5/level and maximum31 configuration in [[Mount Speed Upgrade and Animation Scaling 2026-10-18]]. MountSpeed now grants +3 studs/s per level: level0=16, level1=19, level5=31, level10=46. Prices, ten-level cap and normal foot speed16 remain. Existing saved levels automatically derive the new bonus through Ensure; no account-store edits were made.

Changed src/UpgradeConfig.luau and src/MountManager.luau. Initial actual max test requested46 but measured36.07 because the six-stud physics goal bound limited attainable speed. The goal remains bounded, now at max(6, targetSpeed*0.2), reaching9.2 studs at level10. Existing map bounds, collision handling and MaxVelocity85 remain.

Final tests/mount-speed-fast-server-results.json:81 checks pass, including all ten actual production shop purchases using memory-only profiles, prices/deductions, guards, rollback, active-only speed and animation rate. Steady-state displacement: base16.0364831, max46.0094776 studs/s. One cold-scene attempt measured base19.22 before settling; the final fixture explicitly warms for at least4 seconds before sampling, without loosening tolerances. Imported Walk track receives46/16=2.875x but Length0 asset-permission limitation remains.

tests/mount-speed-fast-client-results.json:17 checks pass through actual shop RPC/UI, +3 caption, level2 target22, Cat bone movement, proportional gait and dismount16. Gait clock rates0.97917 base and2.77517 max reflect frame sampling, within the existing0.2 tolerance of1 and2.875. MCP image reviewed the seated Cat/rider; this is not every-species/native-device validation.

tests/mount-speed-fast-lead-results.json:anchored mount with deliberately displaced1000-stud goal is limited to9.2000122 studs (floating-point tolerance0.001). Total99 scoped checks. Old persistence results remain historical; backend was not rerun for this tuning-only change. No normal account data loaded/written.

tests/mount-speed-fast-parity-results.json:76 sources match Studio, normal server/client enabled, fixture removed. build/fightApet-current.rbxl rebuilt with16029 instances/76 verified sources; root place untouched. Studio ends in Edit. Not published. Next: private-device/multiplayer and broader species review.

Vault context read: AI Instructions, Home, recent Master Index/Development Log, Project Overview/Current Development State/Technical Decisions, Pet Riding and Combat/Backpack and Capacity Upgrades systems, and Mount Speed Upgrade and Animation Scaling note. Original objective attachment consulted. Historical records preserved.


## [2026-10-18] implemented, user testing | 20 base / +10 mount speed
User chose to try20 base mount speed,+10 each level,maximum120 at level10, superseding the4x proposal and prior46 max. UpgradeConfig now separates OnFootSpeed16; MountManager dismount remains16, walk animation ratio uses base20, physics MaxVelocity permits120 and existing bounded lead scales to24. Merchant shows new configured values. Sources updated in Studio and rebuilt76-source/16029-instance separate artifact. Automated ride testing was interrupted when Studio returned to Edit; user explicitly requested to test personally. No new runtime performance pass is claimed. Test fixture removed and normal ServerMain restored; Studio Edit ready for user Play. Prices/saved levels unchanged. Changed UpgradeConfig,MountManager,HubShopController; added experimental mount_speed_120 server/client fixtures on disk only. No publication.

Final handoff correction: user had resumed Play during cleanup. Stopped that fixture session, removed exact MountSpeedTest in Edit, restored ServerMain and started normal Play for user testing. Final mode Play, not Edit.


## [2026-10-18] tuning | Reduced riding animation cadence
User approved movement20 base/+10 per level/max120 and requested slower animation only. Added MountSpeed.AnimationScale0.2 and MaxAnimationRate2. MountManager walk rate is min(2,1+(target/base20-1)*0.2), giving1x at level0 to2x at level10 rather than6x. The same attribute feeds the existing continuous procedural gait and real Walk.AdjustSpeed receives the same ratio; idle unchanged. Movement/prices/account levels untouched. Studio config checks pass all11 levels: movement20..120 and animation1..2, on-foot16. Evidence:tests/mount-gait-reduced-results.json; this verifies configured rates, not every-species visual playback. Existing imported asset-permission limitation remains. Two sources deployed and separate76-source/16029-instance build refreshed. Saved the active account through InventoryManager before restarting; normal Play running for user review; no publication.


## [2026-10-18] implemented, user testing | 20 / 30 / 80 mount curve
User now requests level0=20,level1=30,then +50/9 (approximately5.56) for levels2–10,exact max80. Supersedes earlier +10/max120 trial. UpgradeConfig.LevelSpeed defines the curve; Ensure recalculates existing purchased levels without resetting them. Status.NextSpeedBonus and rounded two-decimal merchant effect match first+10 and later+5.56; prices unchanged. MountManager physics cap derives from actual LevelSpeed maximum (MaxVelocity85), bounded lead16 at max80. Slower animation scaling retained,now max1.6x; on-foot16. Studio config assertions passed all11 levels, old saved bonuses recalculated, next effects/cap and shop-only backpack unchanged (tests/mount-speed-80-curve-results.json). Actual displacement/every-species visual testing not claimed; user is trying tuning. Active profile saved before restart, three sources deployed, separate76-source/16029-instance build refreshed. Normal Play running; no publication.


## [2026-10-18] tuning | Restore level-zero28, max80
User requested level0 riding speed28 while retaining max80. Preserved previous explicit level1=30 and levels2–10 at+50/9. UpgradeConfig now BaseMountSpeed28,FirstSpeedIncrement2,SpeedIncrement50/9. Saved levels/Coins unchanged; Ensure derives bonus from new base. All11 configured levels,next increments and on-foot16 asserted in Studio (tests/mount-speed-28-to-80-results.json). Slower animation scaling remains0.2 with2x cap and now follows base28. Only UpgradeConfig source changed, deployed to Studio and rebuilt76-source/16029-instance separate artifact. Active account saved before restart; normal Play ready for user review. Actual displacement/every-species visual playback not claimed. No publication.
