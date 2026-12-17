---
type: decision
scope: project
project: Fight a Pet
status: accepted
created: 2026-10-16
updated: 2026-10-16
---
# Giant mounts and riding transition

## User requirement and current implementation
MountConfig adds MountScaleMultiplier=3.5, using the pet longest dimension divided by the character body height (body-part sizes excluding accessories, stable while seated). MountGeometry uses ScaleTo, snapshots and rescales attached particles/beams/trails and Billboard UI, and preserves authored MountPoint attachments. New physical primary MountRoot exposes MountPoint; absent authored points use torso-family bones and a vertical query capped near the back, because the imported collision hull can include the head/ears/wings. Player MountAttachment is offset to the pelvis; RiderConstraint connects it to MountPoint, while GuardianMover and AlignOrientation remain server authoritative.

RiderAnimation loads the R15/R6 standard seated clip through Humanoid.Animator, looping at Action4, disables Animate when present, stops competing tracks and restores prior humanoid/Animate/collision/mass states on removal. Late-added body/accessory parts receive collision suppression. Pet walking now uses actual assembly velocity; expanded species can borrow Normal clips, with generic EnemyMotion procedural fallback when imported clips cannot play. PetAnimator retains the nine authored profiles. MountCamera focuses the pet primary part and increases minimum zoom from the pet bounds plus rider/padding, restoring original zoom/mode/subject on dismount. Fallback camera also orbits the pet and clamps its mounted pitch above ground.

## Evidence
Confirmed this turn: tests/mount-server-results.json has 552 passing server checks, including all 164 species x 3 mutation variants scaled to 3.5 body-height ratio without template changes, effect-unit scaling, authored mounting position/rotation, eight actual representative equips with Guardian/rider constraints and disabled collision, actual loaded/looping R15 riding clip (length 0.9171s), competing-track suppression, late character parts and dismount restoration. Native inspection showed the giant mount, seated rider and pet-focused camera. The automatic back cap was corrected after the original collision hull seated the rider too high; current source and passing server run include the correction.

Client attempt is NOT passing: tests/mount-client-attempt-results.json records three passes followed by the actual Equip click not completing. The first attempt's exact float comparison for CameraMinZoomDistance was corrected to a tolerance after inspecting actual 29.10355568 vs expected 29.10355532 (camera outside bounds). Remaining click test likely needs correct GuiInset/viewport coordinates; that is a hypothesis, not a proven UI fault. Direct MCP tool require caches are separate from live LocalScript/Script module state, so acceptance must run through actual fixture scripts. Physical Escape stopped Computer Use in this turn; no further computer-use inputs followed. Normal startup restored, fixtures removed and Studio Edit. Separate build refreshed: 71 scripts, 16,020 instances. No publication or normal profile store tests.

## Remaining acceptance
Goal remains active. Remaining work: finish actual client Equip/Dismount, movement/rider constraint error, pet idle/walk transitions and skeletal motion; verify R6 clip/transition; inspect back seating on representative expanded species, native camera and restoration; run appropriate combat/movement regressions, final source parity/build verifier and completion audit. Imported external pet clip permissions remain a limitation; fallback supports motion. Current test fixture profile was memory-only. Do not claim complete based solely on the 552 server checks.

## Related systems
[[01 - Game Projects/Fight a Pet/Systems/Pet Riding and Combat]]
[[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment]]


## [2026-10-16] verified | Giant mount transition completed
Mount transition is implemented and accepted locally. MountConfig.MountScaleMultiplier=3.5 fits each pet's longest dimension to 3.5 times the rider's canonical body height, excluding accessories and avoiding repeated scaling from seated poses. MountGeometry uses Model.ScaleTo with proportional ParticleEmitter/Trail/Beam/Billboard UI handling; authored MountPoint position/rotation are preserved. Fallback points use the torso anatomy and a capped surface query, using the Normal template's skeleton family for every mutation. This fixes Gold/Diamond metadata gaps and tall collision hulls that otherwise seat riders above their backs.

GuardianMover/AlignOrientation remain server controlled. A pelvis-offset MountAttachment is connected by RiderConstraint to the primary part's MountPoint; all character parts, including late additions, become noncolliding/massless while mounted. R6 and R15 riding clips loop at Action4 through Humanoid.Animator, Animate and competing tracks are suppressed, and original humanoid/Animate/collision/mass state is restored on removal. Repeated removal now preserves an already unmounted character's original state. Pet animation changes follow actual assembly velocity; native clips are used when available, while the nine authored profiles and generic EnemyMotion fallback provide idle/walk motion when imported pet clips are inaccessible. MountCamera targets the pet primary part, increases minimum zoom beyond its bounds, and restores humanoid subject/zoom limits on dismount. Mount-only scaling preserves Garden displays and combat stats.

Final current results: mount-server-results.json 555 passes (all 492 fitted species/mutation variants with unchanged templates, effect units, authored point, consistent Wyvern mutation back height, eight actual representative equips/constraints/collision, R15 riding clip and cleanup); mount-client-results.json 17 passes (actual inventory Equip and Dismount button clicks with GUI-inset-correct virtual input, pet camera/zoom, idle bone motion, actual walk skeletal motion, Guardian movement, rigid rider, stop/dismount/re-equip); mount-r6-results.json 9 passes (actual R6 clip playback, Animate suppression, mounting and exact restoration); mount-combat-results.json 29 current combat regressions. Total 610 scoped checks.

Measured client movement: peak speed 28.0935 studs/s; max rider attachment error 0.000003815 studs; walk bone rotation change 0.34418 rad (19.72 degrees). Native Cat, CLASSICDRAGON and Diamond WYVERN seating/scale were inspected; photos saved as build/mount-cat-riding-native.jpg, mount-dragon-riding-native.jpg and mount-wyvern-riding-native.jpg. Those still views use temporary close framing for pose inspection, while the automated client suite verifies the normal production camera behavior. File integrity verified.

Regression review found and fixed one real integration issue: MountRoot must become CanQuery=true after the saddle surface calculation so boss AOE overlap checks can still hit it. All 29 combat checks now pass, including undodged/dodged boss damage. Native review also found and fixed the Diamond Wyvern floating-seat issue: variants lack their own animation metadata, so body-family selection now uses the Normal template before borrowed clips load. The earlier failed UI test was a coordinate issue in the test (GuiInset), not a production Equip failure; it is superseded by the 17 current passing client checks.

Final source/build/cleanup: tests/verify_mount_build.py passed; all 71 production sources match final Studio and build/fightApet-current.rbxl (16,020 instances). mount-studio-parity-results.json has 75 passes: 71 source hashes, normal enabled server restored, no temporary mount fixtures, all 96 Garden podiums and existing global leaderboard retained. Studio Edit; no publishing or root-place overwrite. Mount acceptance used session-only profiles or isolated NPCs, not normal profile DataStore loads/saves.

Remaining release checks: genuine concurrent clients/adverse network, native phone/gamepad, low-end performance and a private full progression session. Imported pet clip permissions remain an external limitation; procedural fallback supplies visible motion. Native animation playback was not individually proved for all 492 variants; all were verified for scale/template preservation, with representative runtime equipping/animation tests. This task does not add skeletal attack clips or change gameplay stats/persistence schema. Logical next step: private multiplayer/device review before publication.
[[01 - Game Projects/Fight a Pet/Decisions/2026-10-16 - Giant mounts and riding transition]]

