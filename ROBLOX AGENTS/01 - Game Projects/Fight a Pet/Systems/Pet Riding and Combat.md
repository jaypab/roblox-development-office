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

# Pet Riding and Combat

## Evidence classification
| Category | Baseline |
| --- | --- |
| Documented Design Intent | Planned — requirements below, not proof of completion |
| Locally Observed Implementation | Implemented — Unverified for the source-visible subset below |
| Runtime or Published-Build Verification | Pending; no fresh runtime or published session in this ingestion |

## Purpose and design rules
GDD P22–29: rider is passenger, mount is health/weapon; later end-to-end spec requests radial auto-attacks and dismount lockout during runs.

## Locally observed behavior and scope
MountManager clones Assets.PetModels, creates a server-owned MountRoot, GuardianMover AlignPosition, GuardianTurner AlignOrientation and RiderConstraint RigidConstraint. PetStats uses rarity multipliers and Power bonus. Speed=28; Radius=13; base HP=150; base damage=18. HP and damage are floored after rarity*(1+min(Power,5000)*0.002). DungeonEngine applies server spatial hits every 0.6 seconds, then checks horizontal radius. Room clear heals ceil(MaxHP*0.125), once. Contact damage range is below 7 studs with >1.1-second intervals. Living bosses create a 10-stud-radius telegraph every 3.2 seconds, resolving after 1.4 seconds for boss damage*2. Dismount/equip/Garden changes are rejected during runs.

## Source evidence and dependencies
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/MountManager.luau|src/MountManager.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/PetStatsConfig.luau|src/PetStatsConfig.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/PetMountClient.luau|src/PetMountClient.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/DungeonEngine.luau|src/DungeonEngine.luau]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/src/CombatValidator.luau|src/CombatValidator.luau]]

Dependencies: [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment|Pet Inventory and Equipment]] · [[01 - Game Projects/Fight a Pet/Systems/Dungeon Stages and Enemies|Dungeon Stages and Enemies]] · [[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth|Garden Power and Rebirth]] · [[01 - Game Projects/Fight a Pet/Systems/Egg Collection and Extraction|Egg Collection and Extraction]]

## Saved tests and limitations
Saved movement sample: 12.0006 seconds, 160.2536 studs, max rider error 0 and vertical error about 3.8e-7 studs. Saved camera suite has 14 desktop virtual-input passes; pet animation suite has 27 passes. None proves adverse-network behavior or a current published build.
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/movement-results.json|tests/movement-results.json]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/camera-input-results.json|tests/camera-input-results.json]]
- [[Raw Sources/Code and Project Exports/Fight a Pet/2026-10-15 baseline/tests/pet-animation-results.json|tests/pet-animation-results.json]]

These are historical local artifacts, not tests executed by this assistant in this task. Full procedures and provenance limits: [[01 - Game Projects/Fight a Pet/Testing and Verification Log|Testing and Verification Log]].

## Open questions and acceptance needs
GDD says health entirely depends on rarity/tier while source also uses Power. Touch/gamepad camera changes still need physical-device coverage. Confirm post-death timing: source kills the character and relies on respawn rather than direct instant teleport.

Back: [[01 - Game Projects/Fight a Pet/Systems Index|Systems Index]] · [[01 - Game Projects/Fight a Pet/Project Overview|Project Overview]] · [[01 - Game Projects/Fight a Pet/Known Issues and Bugs|Known Issues and Bugs]]


## [2026-10-15] session | Hybrid radial combat implementation
15-stud ground aura, automatic pulse every 1 second, independent manual RequestAttack with server cooldown 1/3 second. Server accepts no target/damage/radius from clients. Damage uses existing rarity/Power base times Normal=1, Gold=5, Diamond=15 via pet.Mutation or pet.Variant; mutation crafting and HP balance are unchanged. Enemy Humanoid.Health is authoritative; HP attributes/cache mirror it. PetHealth and legacy HP are synchronized through MountManager.SetHealth. AI issues MoveTo toward MountRoot at a 0.1-second cadence; anchored skinned rigs retain a server pivot adapter. Melee <=5 studs, per-mob 1.5-second cooldown and 0.3-second pause; Attack animation is attempted if present. Boss freezes for a 1.5-second, locked 20-stud-radius red warning; an undodged hit deals ceil(MaxHP*0.4). Next cast is scheduled 6–8 seconds after resolution.

Client ring predicts manual flashes; damage/hit effects only follow server confirmation. ShowDamageText(position, amount, isCritical, isPlayerHurt) produces client BillboardGui + UIStroke, white/red text, 5-stud rise and 0.8-second fade. No critical RNG was added; renderer supports the flag. UI/text-entry input is ignored, and touch uses TouchTapInWorld.

Evidence: C:/roblox stuff/game/fight a pet/tests/combat-system-results.json (29 server checks), combat-feedback-results.json (11 client checks), combat-stress-results.json (3 client checks); tests/verify_combat_build.py; build/scripts.json. Connected Studio fb29eac7-083e-4c57-92c0-41b2fb3cd068, PlaceId 138632412329123, GameId 10770940074. Isolated Studio tests used generated session-only profiles, without profile Load/Save calls; normal-startup smoke used a temporary Load override returning session-only profiles. Test hooks removed and normal ServerMain restored/enabled. All 31 normalized Studio source hashes match the package. Generated place has 15,959 instances, 31 verified script sources and all 3 new combat remotes. No publishing or profile DataStore writes.

Verified scope is controlled one-client Studio fixtures and build/source inspection. Physical touch/gamepad, adverse network, concurrent real-player isolation, full natural dungeon progression, published parity, and broad terrain/obstacle navigation remain unverified. Direct chase intentionally replaces pathfinding for active combat; do not reuse the historical EnemyNavigation test as combat acceptance. No claim of publication or saved root-place parity. Studio edits remain in the open editor; generated build is build/fightApet-current.rbxl.
Decision: [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Hybrid radial combat]].


## [2026-10-15] session | Economy scaling and rebirth
Active mount Health and Damage now use rarity-adjusted base * mutation * max(1, Power/1000), configurable through EconomyConfig. Hub income refreshes server stats/attributes and client display each second while preserving health fraction. Rebirth resets the Power scaling. Actual radial damage 36 then 72 was verified at Power 2000/4000; the remaining 29 combat regression checks also passed.

[[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]



## [2026-10-16] query | Expanded pet animation coverage
User asked whether all expanded pets adopt idle/walk/attack. Current read-only Play hierarchy audit found 164 Normal species with Idle and Walk Animation children on each, zero Attack clips, and only nine custom mount profiles (PetAnimationConfig). Source inspection: EnemyAnimator/EnemyMotion provide procedural idle/walk for dungeon animals. MountManager/PetAnimator use nine custom species profiles; other mounts attempt imported Idle/Walk clips, with prior observed access warnings, so full mount playback is not established. EnemyAnimation.Attack only loads an Attack child if present; none exists in the Normal pack. Player mount attacks currently use radial/impact VFX without a skeletal attack hook. Expansion/equip success does not establish full animation coverage. Evidence: C:/roblox stuff/game/fight a pet/tests/pet-animation-coverage-audit.json and current sources. No gameplay code or current Play state was changed; no new playback test was run. Next: extend mount idle/walk coverage and implement suitable skeletal attacks across rig families if requested.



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



## [2026-10-16] paused by user | Riding audit and direct corrections
47 native before photos (24 species / 72 measured variants), 4 final-pass Studio after photos and 4 final measurement rows saved. Late-skeleton animation initialization fixed; ten species saddle overrides applied, final visual verification still incomplete. User stopped to preserve usage; resume from filesystem checkpoint at species 5. Normal enabled ServerMain restored, fixtures removed, Studio Edit; no publishing. Separate build refresh pending. [[01 - Game Projects/Fight a Pet/Ride Audit 2026-10-16]]


## [2026-10-17] in progress | Riding audit numerical pass completed
164 species / 492 variants pass numerical riding verification; Fish family corrected and all 36 fish re-tested. 138 R6 re-rides / 691 checks and nine replication regressions pass. Fourteen species saddles tuned live. All 71 sources/build match; normal server restored and Studio Edit. Only 21/164 final photo groups accepted; Windows unlock needed for remaining capture/visual approval, especially generic Fish height. Goal remains active; no publishing. [[01 - Game Projects/Fight a Pet/Riding Audit - Runtime Results 2026-10-17]]


## [2026-10-17] verified locally | Rarity-based mount sizes
Supersedes uniform 3.5x ridden pet sizing: Common/Uncommon 2x, Rare 2.5x, Epic/Legendary 3x, Mythic/Ancient/Divine 3.5x, Void/Celestial 4x rider body height, measured on the longest dimension. Saved rarity controls all three mutation versions. Garden unchanged. 1108 isolated runtime checks pass (984 catalog fits across R6/R15; 60 actual equips). Three sources deployed, separate 72-source build refreshed; normal server restored and fixtures removed. Broader riding visual audit stays paused and must be reverified at these new sizes. [[01 - Game Projects/Fight a Pet/Decisions/2026-10-17 - Rarity-based mount sizes]]


## [2026-10-17] active | Rarity-ordered riding audit — Common
19 Common species / 57 mutations measured at 2x; all numerical/client-clip checks pass. Visual classification: 15 retain (four saddles corrected live and re-ridden), Goldfish/Hamster are exclusion recommendations, Pony/Quokka invisible mesh failures need asset repair. Four corrections additionally pass 12 R6 re-rides. Pictures, before/after evidence, reasons and numerical files saved. No assets removed. Audit continues with Uncommon (manifest index 20); 145 species remain. Isolated Play active with temporary fixtures and normal startup disabled during review. [[01 - Game Projects/Fight a Pet/Riding Review - Common 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-17] active | Rarity riding review Uncommon checkpoint 12
12/56 Uncommon species (36 Normal/Gold/Diamond variants) reviewed: 10 keepers, 2 design exclusion recommendations, 0 mesh repair blockers. Overall 31/164 species reviewed. Goal remains active. Design recommendations: Bat, Butterflyfish. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Uncommon 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-17] active | Rarity riding review Uncommon checkpoint 38
38/56 Uncommon species (114 Normal/Gold/Diamond variants) reviewed: 32 keepers, 6 design exclusion recommendations, 0 mesh repair blockers. Overall 57/164 species reviewed. Goal remains active. Design recommendations: Bat, Butterflyfish, LeafySeaDragon, Lionfish, Moorish idol, Owl. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Uncommon 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-17] active | Rarity riding review Uncommon checkpoint 56
56/56 Uncommon species (168 Normal/Gold/Diamond variants) reviewed: 46 keepers, 10 design exclusion recommendations, 0 mesh repair blockers. Overall 75/164 species reviewed. Goal remains active. Design recommendations: Bat, Butterflyfish, LeafySeaDragon, Lionfish, Moorish idol, Owl, Regal, Seahorse, Tanuki, sailfish. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Uncommon 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-17] paused | Rarity riding review Rare checkpoint 15
15/31 Rare species (45 Normal/Gold/Diamond variants) reviewed: 13 keepers, 1 design exclusion recommendations, 1 mesh repair blockers. Overall 90/164 species reviewed. Goal paused at user request. Design recommendations: Cobra. Mesh repair blockers: Cassowary. Screenshots, trials and numerical files saved. No removals. Studio Edit; normal startup restored, fixtures removed. Next index 91 Lion. All accepted source fixes deployed and separate build refreshed. [[01 - Game Projects/Fight a Pet/Riding Review - Rare 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-17] active | Rarity riding review Rare checkpoint 31
31/31 Rare species (93 Normal/Gold/Diamond variants) reviewed: 27 keepers, 2 design exclusion recommendations, 2 mesh repair blockers. Overall 106/164 species reviewed. Goal remains active. Design recommendations: Cobra, TripleCobra. Mesh repair blockers: Cassowary, Shark. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Rare 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-17] active | Rarity riding review Epic checkpoint 20
20/20 Epic species (60 Normal/Gold/Diamond variants) reviewed: 12 keepers, 8 design exclusion recommendations, 0 mesh repair blockers. Overall 126/164 species reviewed. Goal remains active. Design recommendations: GARUDA, HARPY, MINOTAUR, ROC, SIMURGH, STYMPHALIANBIRD, THUNDERBIRD, WINGED_IMP. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Epic 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] active | Rarity riding review Legendary checkpoint 24
24/24 Legendary species (72 Normal/Gold/Diamond variants) reviewed: 19 keepers, 5 design exclusion recommendations, 0 mesh repair blockers. Overall 150/164 species reviewed. Goal remains active. Design recommendations: ARCHAEOPTERYX, ARGENTAVIS, DIMETRODON, MICRORAPTOR, STEGOSAURUS. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Legendary 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] active | Rarity riding review Mythic checkpoint 5
5/5 Mythic species (15 Normal/Gold/Diamond variants) reviewed: 4 keepers, 1 design exclusion recommendations, 0 mesh repair blockers. Overall 155/164 species reviewed. Goal remains active. Design recommendations: HYDRA. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Isolated Play active. [[01 - Game Projects/Fight a Pet/Riding Review - Mythic 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] reviewed | Rarity riding review Ancient checkpoint 1
1/1 Ancient species (3 Normal/Gold/Diamond variants) reviewed: 0 keepers, 1 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats. Design recommendations: LEVIATHAN. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Studio Edit; normal startup restored and fixtures removed. See final all-rarity summary for current state. [[01 - Game Projects/Fight a Pet/Riding Review - Ancient 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] reviewed | Rarity riding review Common checkpoint 19
19/19 Common species (57 Normal/Gold/Diamond variants) reviewed: 17 keepers, 2 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats. Design recommendations: Goldfish, Hamster. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Studio Edit; normal startup restored and fixtures removed. See final all-rarity summary for current state. [[01 - Game Projects/Fight a Pet/Riding Review - Common 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] reviewed | Rarity riding review Void checkpoint 3
3/3 Void species (9 Normal/Gold/Diamond variants) reviewed: 0 keepers, 3 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats. Design recommendations: Dullahan, GARGOYLE_BAT, MOTHMAN. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Studio Edit; normal startup restored and fixtures removed. See final all-rarity summary for current state. [[01 - Game Projects/Fight a Pet/Riding Review - Void 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] reviewed | Rarity riding review Celestial checkpoint 2
2/2 Celestial species (6 Normal/Gold/Diamond variants) reviewed: 2 keepers, 0 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats. Design recommendations: none. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Studio Edit; normal startup restored and fixtures removed. See final all-rarity summary for current state. [[01 - Game Projects/Fight a Pet/Riding Review - Celestial 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] reviewed | Rarity riding review Divine checkpoint 3
3/3 Divine species (9 Normal/Gold/Diamond variants) reviewed: 2 keepers, 1 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats. Design recommendations: CALADRIUS. Mesh repair blockers: none. Screenshots, trials and numerical files saved. No removals. Studio Edit; normal startup restored and fixtures removed. See final all-rarity summary for current state. [[01 - Game Projects/Fight a Pet/Riding Review - Divine 2026-10-17]]; [[01 - Game Projects/Fight a Pet/Riding Exclusion Candidates 2026-10-17]]


## [2026-10-18] reviewed | All-rarity riding suitability audit
164 species / 492 variants assessed: 131 keepers, 33 design candidates including user-confirmed HYDRA, zero unresolved mesh blockers. 55 added saddle corrections, 168 targeted R6 cases, all-species numerical checks, 164 rendered primary screenshot groups, and 72-source Studio/package/build checks pass. Cassowary/Shark blockers withdrawn after successful typed retries and visible re-rides. Strong wing-occlusion/art caveats remain documented. No removals or publishing. Studio Edit; normal startup restored and fixtures removed. See [[01 - Game Projects/Fight a Pet/Riding Suitability Summary 2026-10-18]].

## [2026-10-18] verified local | Universal number formatting and baseline stats
Shared FormatNumber utility now formats K through Dc with rounded two-decimal output. HUD, damage, Garden, prices/rewards and leaderboards use it; StringValue leaderstats retain numeric RawValue attributes. Common production100/s, proportional rarity PPS, Common damage100, standard stage-one HP800 and baseline boss4000. Actual stage-one enemy dies on eighth automatic Common tick. 53 server +6 client checks pass;74 production sources match Studio with whitespace-only normalization, separate build16024instances/74sources verified. Normal startup restored, exact fixtures removed, Studio Edit. No account-store writes or publication. Full evidence and limits: [[Number Formatting and Base Stats 2026-10-18]]. This supersedes earlier 1 PPS/18 damage/20 HP baseline documentation; Index/timed bonuses and stage growth persist. Next: private progression/device review.

## [2026-10-18] verified local | Universal economy calibration and eight rebirth tiers
Latest user specification supersedes prior polynomial HP,25-Coin eggs,three/infinite rebirth gates and earlier formatter rules. Shared.FormatNumber now uses integer-below1000/invalid-negative0 rules with K–Dc and safe scientific overflow fallback; Config compatibility path retained. Standard/boss baseHP800/4000 grows1.18 per stage with authoritative raw double HP and finite Humanoid mirror. Mob defeats pay floor(MaxHP*.125) exactly once:100 each and500 for stage-one clear; legacy room Coin pickup removed. Base hatch1K with Open1/5/10/Max, server cost validation, free banked eggs retained. Eight fixed Rare→Celestial gates1M→2.5Qa; +1 Garden slot each, keep pets/currencies, no backpack reward. HUD adds formatted PPS, coin popup uses existing icon_02, rebirth shows current/target.164 scoped checks pass including actual isolated numeric DataStore save/read/reload with key removed;76-source/16029-instance separate build and Studio parity verified. Normal startup restored, exact fixtures removed, Studio Edit; no normal account data writes or publication. Full evidence, numeric limits and remaining release checks: [[Economy Calibration and Progression 2026-10-18]].

## [2026-10-18] verified local | Mount Speed merchant and proportional gait
Third merchant path Mount Speed:10 levels,2.5K base price,2.5x cost growth rounded to nearest Coin,+1.5 riding speed per level. Requested16 baseline replaces28;max31. Schema9 persists level/bonus; actual shop RPC saves/deducts atomically and applies boost only to active mounted controller. On-foot/default pet speed remains16; Backpack stays shop-only. Walk track ratio uses target/base16; procedural fallback uses a continuous scaled gait clock. Three desktop panels and formatted prices visually reviewed.112 scoped checks pass, including actual isolated backend save/reload/cleanup and real physics16.12→31.00studs/s;relative procedural cadence approximately1.938x. Real imported track rate1.9375 verified, but Length0/asset-permission limitation remains; visible Cat procedural animation verified.76-source/16029-instance separate build and Studio parity checked;normal startup restored, exact fixtures removed,Studio Edit. No normal account writes or publication. Full evidence and limits:[[Mount Speed Upgrade and Animation Scaling 2026-10-18]].


## [2026-10-18] verified local | Faster maximum-level riding
Mount Speed increment is now +3 studs/s per level, superseding +1.5; maximum46 (base/on-foot16). Speed-scaled bounded physics lead fixes previous measured36 ceiling.99 scoped checks pass:81 server,17 client,1 anchored goal-bound check; actual measured max46.0095.76 Studio sources match rebuilt16029-instance artifact; fixtures removed, startup restored,Studio Edit. No account-store edits or publishing. See [[Mount Speed Upgrade and Animation Scaling 2026-10-18]] for evidence and animation-permission limits.


## [2026-10-18] implemented / user testing | Attack Range merchant
Added fourth Attack Range merchant path:10 levels,base radius15,+3.5/level,max50. Normal room width96; centered100-stud-diameter circle extends2 studs beyond each side. This interprets user “slightly overlaps stage” as normal-room width, not full160-stud length or64-radius boss arena. First cost2500,growth2.5x roundednearestCoin,matching Mount Speed. Existing proximity/run/rate/expected-tier/Coin guards and atomic candidate save apply. Schema10 initializes missing AttackRange level0 and clamps invalid/excessive levels. Purchases persist and refresh active mount server radius and replicated model Radius; both aura/click damage already use these stats and active-room-only query. Power refresh preserves range. Client ring reads same attribute. Merchant uses responsive4/2/1-column layout; actual narrow layout/device visual acceptance remains user testing.
Changed UpgradeConfig,UpgradeService,InventoryManager,PetStatsConfig,MountManager,HubShopController,RadialFXRenderer. Seven sources deployed;76-source/16029-instance separate build refreshed. Speed28/30/80 and slower gait retained.
Before user requested taking over testing: tests/attack-range-server-results.json passes all checks covering ten purchases,rollback/migration,actual49.9-hit/50.1-excluded boundaries,manual cooldown/auto pulse,foreign-room exclusion. tests/attack-range-persistence-results.json passes13 actual isolated-backend save/reload/lease-release/key-removal checks (FAP_RangeVerify_a47437d466184fcb9b3e7823). Client fixture passed four assertions:four paths,starting effects/price,and actual RPC purchase+mounted server-radius update. Then timed out awaiting the specific client model Radius attribute; remaining ring/retry visual assertions are UNVERIFIED and user requested to test personally. Preserve failure evidence in tests/attack-range-client-results.json; do not claim full client pass. Temporary fixture bootstrap first had an anchored-character setup error,corrected before server pass; persistence fixture initially misspelled TargetSpeed assertion,corrected and rerun successfully. No production-fix claims based on these fixture errors.
User then explicitly requested99Qa Coins for Jayycreation11762459807. With normal Play stopped, atomically changed only saved Coins to99000000000000000 and uncached read verified331 pets retained. Evidence:tests/jayycreation-99qa-coins-2026-10-18.json. Exact range test scripts/runtime namespace removed from Studio Edit,normal ServerMain restored,normal Play restarted for user review. Normal account range levels were not granted by fixtures. No publication. Next:user tests range ring/merchant behavior.


## [2026-10-18] implemented | Melee damage follows economy stage curve
User observed huge late-stage HP but weak mob damage and requested damage restructuring. Replaced StageConfig old polynomial melee curve with EconomyConfig.MobDamage:floor(MobHealth(stage,false)*(BaseMobDamage[tier]/800)*(boss?2.2:1)),minimum1. BaseMobDamage3/5/8/12,18% per-stage growth matches HP,finite1e300 HP ceiling ensures safe damage. Tier4 normal damage stays1.5% of same-stage normal enemy maxHP; boss melee is2.2x normal,independent of player HP/Power. Stage140 tier4 now117701029521 (117.7B) normal /258942264947 (258.94B) boss melee versus211/465 previously. Early-stage initial3/5/8/12 preserved; HP/Coins/attack cadence/movement/rarity/pet damage unchanged. Boss red-circle still40% pet maxHP.
Changed src/EconomyConfig.luau and StageConfig.luau,deployed both in connected Studio,rebuilt76-source/16029-instance separate build. tests/mob_damage_scaling.luau and mob-damage-scaling-results.json:127 configuration checks pass across4 tiers and10 representative stages up to10000 (finite cap,HP preservation,matched growth,boss multiplier,invalid inputs,cooldown/telegraph). No natural-combat acceptance claim: user preference is to test personally; no temporary bootstrap or account stat grants used. Active account saved before normal Play restart. Normal Play running,not published. Read current EconomyConfig/StageConfig/DungeonEngine,Home/current-state/recent economy-calibration note; earlier vault instructions/system context retained. Next:user tests received damage and natural progression balance.


## [2026-10-19] implemented; performance acceptance pending | Mount responsiveness and map optimization
Rider-owned unanchored atomic mounts now use client PreSimulation horizontal velocity and a height-only GuardianMover; movement remotes removed. Server retains speed/bounds/finite-state checks, freeze ownership and authorized teleports. Real input response19.68ms, requested28 studs/s measured27.956 average. No literal-zero-latency claim.
MapOptimizer command-bar utility and automatic world/template passes preserve structures/interactions, remove nonessential shadows/collision/touch/query work, and retain simplified essential colliders. First scene passes:761 shadows,32 colliders,201 touches,761 query flags removed. Streaming remains enabled, target256/min64, Opportunistic. Distant native streaming probe loaded then unloaded while nearby probe stayed.14 regression checks passed;300-stage room fixture max3rooms/856instances;150-stage actual enemy/loot lifecycle max3rooms/5enemies/1047instances with old folders removed and Lua samples recovering.89 production sources in separate16045-instance build; final parity recorded locally. Original root place preserved; no publishing/account grants/resets.
Further isolated production server soak passed18stages over222seconds,90defeats/611damage events/215pulses/3boss cast-resolve cycles. Max3rooms/762instances; Lua memory recovered; after host cleanup retained-instance count returned to baseline8. Remote delivery counted in fixture adapters; no claim of full network-VFX soak. Capped FPS and fixed-view CPU/GPU measurements did not establish a repeatable gain. User reports PC/laptop as affected platform. Full goal remains active for representative PC performance acceptance. See [[Mount Latency and Map Optimization 2026-10-19]]. Local evidence: C:/roblox stuff/game/fight a pet/tests/optimization-results.json.


## [2026-10-19] verified local | Max-speed PC rendering follow-up
User clarified PC/laptop stutter while riding at maximum speed. Zero server corrections and sub0.000001stud camera-follow error; background Studio sample14-15FPS became55-57FPS in foreground. Matched foreground max80 hub routes proved depth blur cost:55.19→59.74FPS and48.20→59.39FPS with P95 frame time20.20→18.33ms and23.40→18.76ms. WorldAtmosphere now disables FightAPetDepth at start and each biome preset; other biome effects retained. Fresh build59.10FPS with occasional39.16ms frame spike; no perfectly constant FPS/literal0ms claim. Updated89-source parity/current16045-instance separate build, automatic disable and preset behavior verified. Sustained222second server AI/loot cleanup passed; retained instances returned to baseline8 after fixture host destruction. No publication or real profile grants/resets. User max-speed feel review requested; broad multi-client/low-memory behavior remains a release consideration. See [[Mount Latency and Map Optimization 2026-10-19]] and local tests/max-speed-route-results.json.


## [2026-10-19] verified local | Native max-speed room streaming
Actual production room templates streamed through20stage regions with an additional native replication focus moving80studs/s. Primary focus/avatar unchanged;2second initial prefetch;20/20 floors loaded at entry, no missing-floor samples,1.866–1.944second next-room leads across19transitions. Client/server max3rooms;18 obsolete rooms destroyed during progression; final focus/world removed. No enemy-replication/avatar-collision traversal claim. Source/build unchanged89scripts. Evidence: local tests/streaming-route-results.json and [[Mount Latency and Map Optimization 2026-10-19]]. User max-speed riding-feel reply remains pending.


## [2026-10-20] user accepted | Max-speed riding optimization complete
The user answered the fresh Studio build retest at 80 speed: “Smooth now”. This resolves the pending PC/laptop riding-feel acceptance and completes the mount latency/map optimization goal. Recorded source-manifest parity and scoped runtime, rendering, streaming and lifecycle evidence remain verified. No production source changed during acceptance recording, no account changes and no publication. Broader multi-client/low-memory behavior and occasional frame spikes remain within the documented limitations. See [[Mount Latency and Map Optimization 2026-10-19]] and local tests/optimization-user-acceptance.json / tests/optimization-results.json.
