---
type: system
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---

# Pet Inventory and Equipment

## Evidence classification
| Category | Baseline |
| --- | --- |
| Documented Design Intent | Planned — requirements below, not proof of completion |
| Locally Observed Implementation | Implemented — Unverified for the source-visible subset below |
| Runtime or Published-Build Verification | Pending; no fresh runtime or published session in this ingestion |

## Purpose and design rules
GDD P8, P12–14 and P21–24: hatched pets are distinct from carried eggs, equip a pet as mount or assign unequipped pets to Garden.

## Locally observed behavior and scope
InventoryManager.New creates a Common Cat, 100 Shards, 0 Power, capacity 3, empty Eggs and Transactions, and an equipped pet ID. Pet records contain Id, Species, Rarity and Garden; no mutation tier, collection claims or rebirth fields appear in this schema. HatchService caps pets at 100, consumes the first banked egg if present or 25 shards, rolls rarity, appends the pet and enforces 3.3-second cooldown. Equip validates ownership, rejects Garden pets and active-run changes. UI selection sends pet ID to the server.

## Source evidence and dependencies
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/InventoryManager.luau|src/InventoryManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/HatchService.luau|src/HatchService.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/ServerMain.server.luau|src/ServerMain.server.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/InventoryUIController.luau|src/InventoryUIController.luau]]

Dependencies: [[01 - Game Projects/Fight a Pet/Systems/Pet Riding and Combat|Pet Riding and Combat]] · [[01 - Game Projects/Fight a Pet/Systems/Safezone and Garden|Safezone and Garden]] · [[01 - Game Projects/Fight a Pet/Systems/Egg Rarity and Rewards|Egg Rarity and Rewards]] · [[01 - Game Projects/Fight a Pet/Systems/Egg Collection and Extraction|Egg Collection and Extraction]]

## Saved tests and limitations
Saved acceptance reports 40 older integration checks; mobile record observes emulated selection and hatch confirmation. Neither has been rerun. Banked egg Stage is stored but HatchService does not use it to select species or rarity.
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/acceptance-results.json|tests/acceptance-results.json]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/mobile-interaction-results.json|tests/mobile-interaction-results.json]]

These are historical local artifacts, not tests executed by this assistant in this task. Full procedures and provenance limits: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## Open questions and acceptance needs
Decide whether egg identity/stage should control hatch outcome. Current starter is a Cat grant, not an observed Cracked Ancient Egg tutorial.

Back: [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] · [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]


## [2026-10-15] session | Mutation crafting and animal pack variants
Saved pet records now contain Mutation (Normal/Gold/Diamond), with Variant mirrored on crafted records. The forge UI shares the existing inventory grid, displays typed balances, recipes and maximum-tier/insufficient-funds/Garden/run lockout messages. Gold/Diamond inventory previews, equipped mounts and Garden models use the original animal-pack variants. Candidate saves preserve pet IDs, rarity, species, inventory size and equipped ID. Legacy profile fields are migrated additively. See [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Mutation crafting and animal pack variants]].

Evidence: C:/roblox stuff/game/fight a pet/tests/mutation-crafting-results.json (90 passing checks); mutation-ui-results.json (4 controlled renderer checks); mutation-combat-regression-results.json (29 passing combat checks); tests/verify_mutation_build.py. Live session-only forge flow also produced Diamond Cat with 2250 HP / 270 damage from 50 Gold and 25 Diamond shards; screenshot inspected. Studio expected place 138632412329123 connected, 34 normalized source hashes match package; generated build/fightApet-current.rbxl has 15,965 instances and 34 verified script sources. Temporary test/profile-loader hooks removed; normal ServerMain enabled; editor returned to Edit. No publishing, saved root-place overwrite or test profile DataStore writes.


## [2026-10-15] session | Pet Index and collection rewards
Profile version 3 adds independent lifetime discovered/claimed maps. Starter and new hatches register their exact variant; saved crafting candidates register the resulting Gold/Diamond entry without removing previous discoveries or claims. Migration backfills current owned variants only, with no automatic rewards or fabricated earlier variants. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Pet Index collection rewards]].


## [2026-10-15] session | Economy scaling and rebirth
Profile v4 adds Coins and Rebirths, migrates legacy general Shards and retains typed mutation balances/Index. Rebirth retains every pet ID/species/rarity/mutation/Garden assignment and equipped selection, plus eggs and purchased backpack capacity. Snapshot exposes GardenSlots=4+Rebirths. Garden server validation and physical beds use the expanded capacity.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]



## [2026-10-16] session | Check-in and playtime gifts
Schema v5 adds Rewards.CheckIn, Rewards.Playtime and BoostUntil. Old saves get empty reward history while existing Coins/pets/Index/rebirth progress is retained. Daily Coin/egg grants and claim stamps are saved in one candidate. Day 7 eggs carry MinRarity=Rare and bank in the existing egg queue, with no Coin hatch charge. Better rarity rolls are retained and new hatches discover Index entries.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Check-in and playtime gifts]]



## [2026-10-16] session | Multi-hatch and Upgrades vendor
Schema v6 adds saved Backpack/Luck levels. Hatch batches validate the 100-pet cap and save all rolled pets/IDs, Index discoveries and currency/egg deductions in one locked candidate before swapping live state. Existing capacities, pet identities/rarities/mutations and reward history are retained on migration. Paid hatches and free banked hatches are explicit separate modes; reward eggs keep MinRarity=Rare. Current task evidence: tests/multihatch-upgrades-results.json — 282 passing server checks; multihatch-live-results.json — 57 passing normal-entrypoint/client/RemoteFunction checks; multihatch-persistence-results.json — 25 passing actual backend checks; multihatch-rewards-regression-results.json — 108 passing current-schema reward checks. Total 472. Coverage includes every cost tier, 100 purchases to level 50, probability boundaries/seeded Luck frequencies, malformed/distant/run/busy requests, save/RNG failures, exact Coin deductions, 7- and 10-egg batches, unique IDs, capacity limits, banked Rare eggs, Mythic GRIFFIN, Index migration, upgrade attributes, rebirth retention and gift regressions. Live UI exercised wallet values 24/25/49/50/174/175/250/1000, all ten model viewports, rarity colors, full viewport bounds, actual paid/banked/upgrade RPCs and max-level/distant/full-inventory rejection. Ten-pet grid and two-panel Upgrades screenshots were inspected.

Real persistence used copies of production InventoryManager/HatchService/UpgradeService with ONLY the DataStore namespace changed, plus a no-run test stub. Namespace: FightAPet_HatchVerify_1e7a61bc496c4376. Normal player stores were untouched. Native UpdateAsync saved the ten-egg batch and both upgrades; GetAsync with UseCache=false verified all ten awarded IDs, eleven owned pets, exact balance 500, capacity 4, Luck level 1, banked Rare Egg and existing reward/boost state. Clearing the test profile table and calling the production Load restored the record. A conflicting lease was rejected, normal lease release succeeded and the unique verification key was removed.

tests/verify_multihatch_build.py passed: build/fightApet-current.rbxl contains 15,991 instances and 48 verified source scripts, with three new RemoteFunctions and two menu events. tests/multihatch-studio-parity-results.json records 48 matching normalized source hashes plus restored/enabled normal server and removed test runtimes (50 checks). Final exact-price formatting and Edit-mode NPC installation were also checked. Studio returned to Edit. Temporary profile/clock/store overrides, cloned runtime modules, control RemoteEvent and acceptance scripts were removed. No publication or root fightApet.rbxl overwrite.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Multi-hatch and upgrade vendor]]



## [2026-10-16] session | Environment and full animal roster expansion
Generated PetDictionary and PetDictionaryBuilder scan all 164 Normal species and exact-name Gold/Diamond counterparts; no Normal species lacks a counterpart. FIREPHOENIX exists only in Gold/Diamond and is excluded from base hatch/spawn pools. GeneratePetDictionary.Generate() is the Studio regeneration utility; its generated 164-name snapshot is accompanied by a fresh scan on require. Hatching, dungeon pools, model resolution and base stats use the dictionary. Mutation HP/damage are dictionary base x 5 Gold/x 15 Diamond x existing Power factor. Models are centered and sized to a playable 4–10-stud longest dimension. Saved pet IDs/rarity labels/mutations and collection claim keys remain; current dictionary base stats can change the combat stats of older pets whose saved rarity label differs.

Rebirth rarity ranks accept Divine/Void/Celestial. Saved rarity labels are retained; this does not freeze old combat stats against dictionary changes.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Environment and full animal roster expansion]]



## [2026-10-16] session | Pet selling and bulk cart
RequestSellPets is a RemoteFunction. Server independently rechecks ownership, saved Equipped AND actual mount ID, Garden status, living character, Merchant proximity, run/busy flags, and bounded/deduplicated ID arrays. Invalid/unowned/protected IDs are ignored; no eligible IDs rejects. Prices use catalog species, validated saved rarity and mutation. Client totals are ignored. One detached candidate Save removes pets and adds Coins together; live state swaps only after success. False/throwing saves preserve pets/Coins. Removed IDs cannot award again. Index discoveries/claims/bonuses, rewards, other currencies, Power, upgrades and rebirth progress remain. No profile schema change.

Voluntary selling is separate from rebirth: rebirth still retains remaining pets. [[01 - Game Projects/Fight a Pet/Systems/Pet Selling]]
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Pet selling and bulk cart]]



## [2026-10-16] session | Numbered Garden throne states
OpenThrone drives a responsive client picker containing only owned pets that are neither Garden-assigned nor equipped as saved/actual mounts. A card invokes RequestPlacePet(throneID, petID); the occupied prompt invokes RequestRetrievePet(throneID, expectedPetID). Both are RemoteFunctions, with server ownership/own-plot/distance/living/hub/run/lock/save/unlock/existing-assignment checks. A detached candidate is saved before swapping live state; false/throwing saves and stale/replayed requests cannot consume/move pets. Old SetGarden requests cannot bypass the physical throne flow. Inventory directs players to their thrones.

Schema v7 saves per-pet ThroneID with Garden. Migration preserves valid IDs, fills available slots for older Garden booleans, resolves conflicting IDs deterministically and returns overflow to inventory without deleting pets. Equipped IDs cannot remain assigned. PowerService counts unique valid unlocked assignments; existing rarity/mutation math, Index/timed gift multipliers, mount scaling and dungeon pause remain.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Numbered Garden throne states]]



## [2026-10-16] in progress | Giant mount riding transition
MountConfig adds MountScaleMultiplier=3.5, using the pet longest dimension divided by the character body height (body-part sizes excluding accessories, stable while seated). MountGeometry uses ScaleTo, snapshots and rescales attached particles/beams/trails and Billboard UI, and preserves authored MountPoint attachments. New physical primary MountRoot exposes MountPoint; absent authored points use torso-family bones and a vertical query capped near the back, because the imported collision hull can include the head/ears/wings. Player MountAttachment is offset to the pelvis; RiderConstraint connects it to MountPoint, while GuardianMover and AlignOrientation remain server authoritative.

RiderAnimation loads the R15/R6 standard seated clip through Humanoid.Animator, looping at Action4, disables Animate when present, stops competing tracks and restores prior humanoid/Animate/collision/mass states on removal. Late-added body/accessory parts receive collision suppression. Pet walking now uses actual assembly velocity; expanded species can borrow Normal clips, with generic EnemyMotion procedural fallback when imported clips cannot play. PetAnimator retains the nine authored profiles. MountCamera focuses the pet primary part and increases minimum zoom from the pet bounds plus rider/padding, restoring original zoom/mode/subject on dismount. Fallback camera also orbits the pet and clamps its mounted pitch above ground.

Confirmed this turn: tests/mount-server-results.json has 552 passing server checks, including all 164 species x 3 mutation variants scaled to 3.5 body-height ratio without template changes, effect-unit scaling, authored mounting position/rotation, eight actual representative equips with Guardian/rider constraints and disabled collision, actual loaded/looping R15 riding clip (length 0.9171s), competing-track suppression, late character parts and dismount restoration. Native inspection showed the giant mount, seated rider and pet-focused camera. The automatic back cap was corrected after the original collision hull seated the rider too high; current source and passing server run include the correction.

Client attempt is NOT passing: tests/mount-client-attempt-results.json records three passes followed by the actual Equip click not completing. The first attempt's exact float comparison for CameraMinZoomDistance was corrected to a tolerance after inspecting actual 29.10355568 vs expected 29.10355532 (camera outside bounds). Remaining click test likely needs correct GuiInset/viewport coordinates; that is a hypothesis, not a proven UI fault. Direct MCP tool require caches are separate from live LocalScript/Script module state, so acceptance must run through actual fixture scripts. Physical Escape stopped Computer Use in this turn; no further computer-use inputs followed. Normal startup restored, fixtures removed and Studio Edit. Separate build refreshed: 71 scripts, 16,020 instances. No publication or normal profile store tests.

Goal remains active. Remaining work: finish actual client Equip/Dismount, movement/rider constraint error, pet idle/walk transitions and skeletal motion; verify R6 clip/transition; inspect back seating on representative expanded species, native camera and restoration; run appropriate combat/movement regressions, final source parity/build verifier and completion audit. Imported external pet clip permissions remain a limitation; fallback supports motion. Current test fixture profile was memory-only. Do not claim complete based solely on the 552 server checks.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Giant mounts and riding transition]]



## [2026-10-16] verified | Giant mount transition completed
Mount transition is implemented and accepted locally. MountConfig.MountScaleMultiplier=3.5 fits each pet's longest dimension to 3.5 times the rider's canonical body height, excluding accessories and avoiding repeated scaling from seated poses. MountGeometry uses Model.ScaleTo with proportional ParticleEmitter/Trail/Beam/Billboard UI handling; authored MountPoint position/rotation are preserved. Fallback points use the torso anatomy and a capped surface query, using the Normal template's skeleton family for every mutation. This fixes Gold/Diamond metadata gaps and tall collision hulls that otherwise seat riders above their backs.

GuardianMover/AlignOrientation remain server controlled. A pelvis-offset MountAttachment is connected by RiderConstraint to the primary part's MountPoint; all character parts, including late additions, become noncolliding/massless while mounted. R6 and R15 riding clips loop at Action4 through Humanoid.Animator, Animate and competing tracks are suppressed, and original humanoid/Animate/collision/mass state is restored on removal. Repeated removal now preserves an already unmounted character's original state. Pet animation changes follow actual assembly velocity; native clips are used when available, while the nine authored profiles and generic EnemyMotion fallback provide idle/walk motion when imported pet clips are inaccessible. MountCamera targets the pet primary part, increases minimum zoom beyond its bounds, and restores humanoid subject/zoom limits on dismount. Mount-only scaling preserves Garden displays and combat stats.

Final current results: mount-server-results.json 555 passes (all 492 fitted species/mutation variants with unchanged templates, effect units, authored point, consistent Wyvern mutation back height, eight actual representative equips/constraints/collision, R15 riding clip and cleanup); mount-client-results.json 17 passes (actual inventory Equip and Dismount button clicks with GUI-inset-correct virtual input, pet camera/zoom, idle bone motion, actual walk skeletal motion, Guardian movement, rigid rider, stop/dismount/re-equip); mount-r6-results.json 9 passes (actual R6 clip playback, Animate suppression, mounting and exact restoration); mount-combat-results.json 29 current combat regressions. Total 610 scoped checks.

Measured client movement: peak speed 28.0935 studs/s; max rider attachment error 0.000003815 studs; walk bone rotation change 0.34418 rad (19.72 degrees). Native Cat, CLASSICDRAGON and Diamond WYVERN seating/scale were inspected; photos saved as build/mount-cat-riding-native.jpg, mount-dragon-riding-native.jpg and mount-wyvern-riding-native.jpg. Those still views use temporary close framing for pose inspection, while the automated client suite verifies the normal production camera behavior. File integrity verified.

Regression review found and fixed one real integration issue: MountRoot must become CanQuery=true after the saddle surface calculation so boss AOE overlap checks can still hit it. All 29 combat checks now pass, including undodged/dodged boss damage. Native review also found and fixed the Diamond Wyvern floating-seat issue: variants lack their own animation metadata, so body-family selection now uses the Normal template before borrowed clips load. The earlier failed UI test was a coordinate issue in the test (GuiInset), not a production Equip failure; it is superseded by the 17 current passing client checks.

Final source/build/cleanup: tests/verify_mount_build.py passed; all 71 production sources match final Studio and build/fightApet-current.rbxl (16,020 instances). mount-studio-parity-results.json has 75 passes: 71 source hashes, normal enabled server restored, no temporary mount fixtures, all 96 Garden podiums and existing global leaderboard retained. Studio Edit; no publishing or root-place overwrite. Mount acceptance used session-only profiles or isolated NPCs, not normal profile DataStore loads/saves.

Remaining release checks: genuine concurrent clients/adverse network, native phone/gamepad, low-end performance and a private full progression session. Imported pet clip permissions remain an external limitation; procedural fallback supplies visible motion. Native animation playback was not individually proved for all 492 variants; all were verified for scale/template preservation, with representative runtime equipping/animation tests. This task does not add skeletal attack clips or change gameplay stats/persistence schema. Logical next step: private multiplayer/device review before publication.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Giant mounts and riding transition]]


## [2026-10-18] verified local | Approved rarity roster implemented

101 hatchable species /303 Index entries: Common20, Uncommon20, Rare15, Epic15, Legendary10, Mythic5, Ancient5, Divine5, Void3, Celestial3. All164 dungeon species retained;33 riding exclusions and30 reserves absent from hatching/Index. Existing owned pets retain saved rarity/stats/mutations; earned retired Index bonuses preserved.3,800 runtime/parity checks pass;73 production sources match Studio/package/build. Studio Edit, normal startup restored;no publishing or player DataStore loads/writes. [[01 - Game Projects/Fight a Pet/Rarity Roster Implementation 2026-10-18]].
