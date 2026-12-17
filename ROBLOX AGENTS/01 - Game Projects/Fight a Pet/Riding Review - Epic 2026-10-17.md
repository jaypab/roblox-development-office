---
type: verification
scope: project
project: "Fight a Pet"
status: reviewed
date: 2026-10-17
---

# Riding review — Epic — 2026-10-17

20/20 Epic species (60 Normal/Gold/Diamond variants) reviewed: 12 keepers, 8 design exclusion recommendations, 0 mesh repair blockers. Overall 126/164 species reviewed. Goal remains active.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Current audit is an isolated Play session with temporary RideAuditServer/Client and normal startup disabled. Restore startup and remove fixtures when stopping. Accepted fixes below are saved on disk and tested through live re-rides; later changes may await the next Edit-source/build flush. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| Bunyip | Keep |
| CERBERUS | Keep |
| CHIREMA | Keep |
| COCKATRICE | Keep after fix |
| Chupacabra | Keep after fix |
| Fenrir | Keep |
| GARUDA | Recommend excluding from riding |
| HARPY | Recommend excluding from riding |
| Kappa | Keep after fix |
| Kitsune | Keep after fix |
| MANTICORE | Keep after fix |
| MINOTAUR | Recommend excluding from riding |
| ROC | Recommend excluding from riding |
| Raiju | Keep after fix |
| SIMURGH | Recommend excluding from riding |
| SPHINX | Keep |
| STYMPHALIANBIRD | Recommend excluding from riding |
| THUNDERBIRD | Recommend excluding from riding |
| Unicorn | Keep after fix |
| WINGED_IMP | Recommend excluding from riding |

## Bunyip

Existing raised saddle places rider on broad upper back behind head, clear of tusks. Upright body gives a shoulder-riding style; torso remains visible in all mutations at 3x.

![[Attachments/Riding by Rarity 2026-10-17/Epic/107-walk.jpg]]

## CERBERUS

Central canine back supports rider behind three heads and neck spikes. Rider torso remains clear across mutations at 3x.

![[Attachments/Riding by Rarity 2026-10-17/Epic/108-walk.jpg]]

## CHIREMA

Rider sits behind front head cluster, with torso clear of goat horns and snake tail. Horn-to-rider clearance is visually close, so preserve as a presentation caution.

![[Attachments/Riding by Rarity 2026-10-17/Epic/109-walk.jpg]]

## COCKATRICE

Default saddle hid rider in body/wing roots. Raised normalized point to (0,.14,-.08), exposing rider above back; higher trial floated and was rejected. Wings still partially occlude legs in raised pose, a presentation caution. All mutations re-ridden and three Epic-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Epic/110-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.COCKATRICE=Vector3.new(0,.14,-.08)

![[Attachments/Riding by Rarity 2026-10-17/Epic/110-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/110-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/110-attempt2.jpg]]

## Chupacabra

Default point buried waist/legs among back spines. Raised to (0,.25,.18), clearing torso while retaining contact; high first trial floated. Spiked carrying region remains a style/comfort caution and would benefit from a visible saddle. All mutations re-ridden and three Epic-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Epic/111-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Chupacabra=Vector3.new(0,.25,.18)

![[Attachments/Riding by Rarity 2026-10-17/Epic/111-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/111-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/111-attempt2.jpg]]

## Fenrir

Central canine back supports rider behind head and clear of front chains. Torso remains readable across all mutations at 3x.

![[Attachments/Riding by Rarity 2026-10-17/Epic/112-walk.jpg]]

## GARUDA

Wing-span scaling leaves small upright carrying body. Default rider is inside body/wing roots; raised rear trial (0,.24,.18) perches on wing region and loses support as wings flap. Recommend a dedicated carry/flying pose or redesigned saddle/body.

![[Attachments/Riding by Rarity 2026-10-17/Epic/113-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No deletion or production override.

![[Attachments/Riding by Rarity 2026-10-17/Epic/113-attempt1.jpg]]

## HARPY

Small upright body and large moving wings do not provide a clear horizontal saddle. Default rider is embedded among wing roots; raised rear trial (0,.24,.18) perches among wings. Needs dedicated carry pose/model redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Epic/114-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No deletion or production override.

![[Attachments/Riding by Rarity 2026-10-17/Epic/114-attempt1.jpg]]

## Kappa

Default rider embedded in front torso. Moved to upper shell/shoulder roof at normalized (0,.40,.20). Side/reverse show clear rider behind head plate, supported by shell crown. All mutations re-ridden; three Epic-size R6 checks passed. Shoulder-carry style remains a presentation consideration.

![[Attachments/Riding by Rarity 2026-10-17/Epic/115-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Kappa=Vector3.new(0,.40,.20)

![[Attachments/Riding by Rarity 2026-10-17/Epic/115-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/115-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/115-attempt1-reverse.jpg]]

## Kitsune

Original rider crowded angular neck plates. Shifted to (0,.10,.06), on back behind collar and ahead of tail fan. Higher trial floated. All mutations re-ridden and three Epic-size R6 checks passed. Large tail fan remains a proportion/occlusion consideration.

![[Attachments/Riding by Rarity 2026-10-17/Epic/116-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Kitsune=Vector3.new(0,.10,.06)

![[Attachments/Riding by Rarity 2026-10-17/Epic/116-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/116-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/116-attempt2.jpg]]

## MANTICORE

Adjusted saddle to (0,.30,-.20) over actual back behind mane, lifting torso above wing roots. Rearward trial placed rider on tail and was rejected; side/reverse confirm final back position. Wings partly occlude legs as they rise, a presentation caution. All mutations re-ridden and three Epic-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.MANTICORE=Vector3.new(0,.30,-.20)

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-attempt2-reverse.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-attempt3.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-attempt3-reverse.jpg]]

## MINOTAUR

Upright humanoid body has no horizontal back saddle. Original rider is hidden inside torso. Raised trial (0,.40,.20) perches near head; lower rear (0,.26,.28) buries rider behind shoulders. Needs dedicated shoulder-carry pose or model redesign.

![[Attachments/Riding by Rarity 2026-10-17/Epic/118-walk.jpg]]

Correction/retry: Trials rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Epic/118-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/118-attempt2.jpg]]

## ROC

At requested 3x longest-dimension sizing, wing span dominates and rider is nearly as large as upright carrying body. Default clips into wing/body region; trial (0,.14,-.08) perches on upper neck/wing roots and wings still surround rider. Recommend proportion/saddle or carrying-pose redesign before riding.

![[Attachments/Riding by Rarity 2026-10-17/Epic/119-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Epic/119-attempt1.jpg]]

## Raiju

Original point crowds rider against shoulder crystals and covers waist. Rear raised saddle (0,.24,.08) clears crystal cluster on central back. All mutations re-ridden and three Epic-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Epic/120-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Raiju=Vector3.new(0,.24,.08)

![[Attachments/Riding by Rarity 2026-10-17/Epic/120-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/120-attempt1.jpg]]

## SIMURGH

Wings and tail dominate 3x scaling, leaving small upright core beneath rider. Trial (0,.14,-.08) raises rider but wings occlude/closely surround torso and legs instead of producing a clear back saddle. Recommend carry-pose/proportion redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Epic/121-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Epic/121-attempt1.jpg]]

## SPHINX

Broad lion back provides saddle behind tall headdress, with rider torso clear. All mutation silhouettes remain readable at 3x.

![[Attachments/Riding by Rarity 2026-10-17/Epic/122-walk.jpg]]

## STYMPHALIANBIRD

Wing-dominated 3x scaling leaves small upright body. Default saddle embeds rider among wing roots; raised trial (0,.14,-.08) still surrounds/occludes rider with large wings and does not create a convincing back-carry silhouette. Recommend carry-pose/proportion redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Epic/123-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Epic/123-attempt1.jpg]]

## THUNDERBIRD

Large wings dominate size while rider nearly matches upright core. Trial (0,.14,-.08) raises rider but remains among moving wings with torso/leg occlusion. Recommend a dedicated flying carry pose or broader carrying body.

![[Attachments/Riding by Rarity 2026-10-17/Epic/124-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Epic/124-attempt1.jpg]]

## Unicorn

Default saddle buried rider legs in wide horse back. Raised normalized point to (0,.16,.03), clearing rider behind mane and horn. All mutations re-ridden; three Epic-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Epic/125-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Unicorn=Vector3.new(0,.16,.03)

![[Attachments/Riding by Rarity 2026-10-17/Epic/125-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/125-attempt1.jpg]]

## WINGED_IMP

Upright humanoid body lacks a back saddle. Original rider is inside chest; rear raised trial (0,.30,.20) remains hidden among wing roots instead of supported on a broad surface. Needs dedicated carry pose or model redesign.

![[Attachments/Riding by Rarity 2026-10-17/Epic/126-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Epic/126-attempt1.jpg]]


## Follow-up checkpoint

Final review checkpoint: 2026-10-18. Older sections below/above are historical; this checkpoint supersedes their counts and blockers.
20/20 Epic species (60 Normal/Gold/Diamond variants) reviewed: 12 keepers, 8 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Final checkpoint: Studio Edit, temporary fixtures removed, normal server/client startup restored. Accepted fixes are saved in local sources, Studio Edit, package and separate build. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| Bunyip | Keep |
| CERBERUS | Keep |
| CHIREMA | Keep |
| COCKATRICE | Keep after fix |
| Chupacabra | Keep after fix |
| Fenrir | Keep |
| GARUDA | Recommend excluding from riding |
| HARPY | Recommend excluding from riding |
| Kappa | Keep after fix |
| Kitsune | Keep after fix |
| MANTICORE | Keep after fix |
| MINOTAUR | Recommend excluding from riding |
| ROC | Recommend excluding from riding |
| Raiju | Keep after fix |
| SIMURGH | Recommend excluding from riding |
| SPHINX | Keep |
| STYMPHALIANBIRD | Recommend excluding from riding |
| THUNDERBIRD | Recommend excluding from riding |
| Unicorn | Keep after fix |
| WINGED_IMP | Recommend excluding from riding |

## Bunyip

Existing raised saddle places rider on broad upper back behind head, clear of tusks. Upright body gives a shoulder-riding style; torso remains visible in all mutations at 3x.

![[Attachments/Riding by Rarity 2026-10-17/Epic/107-walk.jpg]]

## CERBERUS

Central canine back supports rider behind three heads and neck spikes. Rider torso remains clear across mutations at 3x.

![[Attachments/Riding by Rarity 2026-10-17/Epic/108-walk.jpg]]

## CHIREMA

Rider sits behind front head cluster, with torso clear of goat horns and snake tail. Horn-to-rider clearance is visually close, so preserve as a presentation caution.

![[Attachments/Riding by Rarity 2026-10-17/Epic/109-walk.jpg]]

## COCKATRICE

Default saddle hid rider in body/wing roots. Raised normalized point to (0,.14,-.08), exposing rider above back; higher trial floated and was rejected. Wings still partially occlude legs in raised pose, a presentation caution. All mutations re-ridden and three Epic-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Epic/110-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.COCKATRICE=Vector3.new(0,.14,-.08)

![[Attachments/Riding by Rarity 2026-10-17/Epic/110-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/110-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/110-attempt2.jpg]]

## Chupacabra

Default point buried waist/legs among back spines. Raised to (0,.25,.18), clearing torso while retaining contact; high first trial floated. Spiked carrying region remains a style/comfort caution and would benefit from a visible saddle. All mutations re-ridden and three Epic-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Epic/111-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Chupacabra=Vector3.new(0,.25,.18)

![[Attachments/Riding by Rarity 2026-10-17/Epic/111-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/111-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/111-attempt2.jpg]]

## Fenrir

Central canine back supports rider behind head and clear of front chains. Torso remains readable across all mutations at 3x.

![[Attachments/Riding by Rarity 2026-10-17/Epic/112-walk.jpg]]

## GARUDA

Wing-span scaling leaves small upright carrying body. Default rider is inside body/wing roots; raised rear trial (0,.24,.18) perches on wing region and loses support as wings flap. Recommend a dedicated carry/flying pose or redesigned saddle/body.

![[Attachments/Riding by Rarity 2026-10-17/Epic/113-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No deletion or production override.

![[Attachments/Riding by Rarity 2026-10-17/Epic/113-attempt1.jpg]]

## HARPY

Small upright body and large moving wings do not provide a clear horizontal saddle. Default rider is embedded among wing roots; raised rear trial (0,.24,.18) perches among wings. Needs dedicated carry pose/model redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Epic/114-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No deletion or production override.

![[Attachments/Riding by Rarity 2026-10-17/Epic/114-attempt1.jpg]]

## Kappa

Default rider embedded in front torso. Moved to upper shell/shoulder roof at normalized (0,.40,.20). Side/reverse show clear rider behind head plate, supported by shell crown. All mutations re-ridden; three Epic-size R6 checks passed. Shoulder-carry style remains a presentation consideration.

![[Attachments/Riding by Rarity 2026-10-17/Epic/115-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Kappa=Vector3.new(0,.40,.20)

![[Attachments/Riding by Rarity 2026-10-17/Epic/115-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/115-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/115-attempt1-reverse.jpg]]

## Kitsune

Original rider crowded angular neck plates. Shifted to (0,.10,.06), on back behind collar and ahead of tail fan. Higher trial floated. All mutations re-ridden and three Epic-size R6 checks passed. Large tail fan remains a proportion/occlusion consideration.

![[Attachments/Riding by Rarity 2026-10-17/Epic/116-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Kitsune=Vector3.new(0,.10,.06)

![[Attachments/Riding by Rarity 2026-10-17/Epic/116-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/116-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/116-attempt2.jpg]]

## MANTICORE

Adjusted saddle to (0,.30,-.20) over actual back behind mane, lifting torso above wing roots. Rearward trial placed rider on tail and was rejected; side/reverse confirm final back position. Wings partly occlude legs as they rise, a presentation caution. All mutations re-ridden and three Epic-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.MANTICORE=Vector3.new(0,.30,-.20)

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-attempt2-reverse.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-attempt3.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/117-attempt3-reverse.jpg]]

## MINOTAUR

Upright humanoid body has no horizontal back saddle. Original rider is hidden inside torso. Raised trial (0,.40,.20) perches near head; lower rear (0,.26,.28) buries rider behind shoulders. Needs dedicated shoulder-carry pose or model redesign.

![[Attachments/Riding by Rarity 2026-10-17/Epic/118-walk.jpg]]

Correction/retry: Trials rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Epic/118-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/118-attempt2.jpg]]

## ROC

At requested 3x longest-dimension sizing, wing span dominates and rider is nearly as large as upright carrying body. Default clips into wing/body region; trial (0,.14,-.08) perches on upper neck/wing roots and wings still surround rider. Recommend proportion/saddle or carrying-pose redesign before riding.

![[Attachments/Riding by Rarity 2026-10-17/Epic/119-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Epic/119-attempt1.jpg]]

## Raiju

Original point crowds rider against shoulder crystals and covers waist. Rear raised saddle (0,.24,.08) clears crystal cluster on central back. All mutations re-ridden and three Epic-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Epic/120-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Raiju=Vector3.new(0,.24,.08)

![[Attachments/Riding by Rarity 2026-10-17/Epic/120-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/120-attempt1.jpg]]

## SIMURGH

Wings and tail dominate 3x scaling, leaving small upright core beneath rider. Trial (0,.14,-.08) raises rider but wings occlude/closely surround torso and legs instead of producing a clear back saddle. Recommend carry-pose/proportion redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Epic/121-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Epic/121-attempt1.jpg]]

## SPHINX

Broad lion back provides saddle behind tall headdress, with rider torso clear. All mutation silhouettes remain readable at 3x.

![[Attachments/Riding by Rarity 2026-10-17/Epic/122-walk.jpg]]

## STYMPHALIANBIRD

Wing-dominated 3x scaling leaves small upright body. Default saddle embeds rider among wing roots; raised trial (0,.14,-.08) still surrounds/occludes rider with large wings and does not create a convincing back-carry silhouette. Recommend carry-pose/proportion redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Epic/123-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Epic/123-attempt1.jpg]]

## THUNDERBIRD

Large wings dominate size while rider nearly matches upright core. Trial (0,.14,-.08) raises rider but remains among moving wings with torso/leg occlusion. Recommend a dedicated flying carry pose or broader carrying body.

![[Attachments/Riding by Rarity 2026-10-17/Epic/124-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Epic/124-attempt1.jpg]]

## Unicorn

Default saddle buried rider legs in wide horse back. Raised normalized point to (0,.16,.03), clearing rider behind mane and horn. All mutations re-ridden; three Epic-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Epic/125-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Unicorn=Vector3.new(0,.16,.03)

![[Attachments/Riding by Rarity 2026-10-17/Epic/125-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Epic/125-attempt1.jpg]]

## WINGED_IMP

Upright humanoid body lacks a back saddle. Original rider is inside chest; rear raised trial (0,.30,.20) remains hidden among wing roots instead of supported on a broad surface. Needs dedicated carry pose or model redesign.

![[Attachments/Riding by Rarity 2026-10-17/Epic/126-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Epic/126-attempt1.jpg]]
