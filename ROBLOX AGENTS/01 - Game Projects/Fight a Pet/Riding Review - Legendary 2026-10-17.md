---
type: verification
scope: project
project: "Fight a Pet"
status: reviewed
date: 2026-10-17
---

# Riding review — Legendary — 2026-10-17

24/24 Legendary species (72 Normal/Gold/Diamond variants) reviewed: 19 keepers, 5 design exclusion recommendations, 0 mesh repair blockers. Overall 150/164 species reviewed. Goal remains active.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Current audit is an isolated Play session with temporary RideAuditServer/Client and normal startup disabled. Restore startup and remove fixtures when stopping. Accepted fixes below are saved on disk and tested through live re-rides; later changes may await the next Edit-source/build flush. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| ARCHAEOPTERYX | Recommend excluding from riding |
| ARGENTAVIS | Recommend excluding from riding |
| AZHDARCHID | Keep after fix |
| Ankylosaurus | Keep |
| Brachiosaurus | Keep |
| DIMETRODON | Recommend excluding from riding |
| Gallimimus | Keep |
| MEGALODON | Keep after fix |
| MICRORAPTOR | Recommend excluding from riding |
| Mamoth | Keep after fix |
| Mosasaurus | Keep |
| PLESIOSAUR | Keep after fix |
| PREHISTORIC_DRAGONFLY | Keep after fix |
| PREHISTORIC_MOTH | Keep after fix |
| PTERANODON | Keep after fix |
| PTERODACTYL | Keep after fix |
| QUETZALCOATLUS | Keep after fix |
| SABER_TOOTHED_TIGER | Keep |
| STEGOSAURUS | Recommend excluding from riding |
| Spinosaurus | Keep after fix |
| T-Rex | Keep after fix |
| Triceratops | Keep after fix |
| Velicoraptor | Keep |
| YI_QI | Keep after fix |

## ARCHAEOPTERYX

Large wings dominate requested 3x size and dwarf small upright carrying body. Default rider embedded in body/wing roots; raised trial (0,.18,0) perches among wings rather than giving clear back support through flap cycle. Recommend carry-pose/proportion redesign.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/127-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/127-attempt1.jpg]]

## ARGENTAVIS

Wing-dominated 3x scaling leaves upright core nearly rider-sized. Default and raised trial (0,.14,-.08) surround rider with moving wings and obscure lower body. Recommend carrying-pose/body proportion redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/128-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/128-attempt1.jpg]]

## AZHDARCHID

Default rider was buried near chest. Raised/rear point (0,.15,.28) uses actual back behind long neck, between wing roots. First high trial sat on neck and was rejected. Side/reverse checked; all mutations re-ridden and three Legendary-size R6 cases passed. Wing-span scaling leaves small core, a strong proportion caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/129-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.AZHDARCHID=Vector3.new(0,.15,.28)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/129-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/129-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/129-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/129-attempt2-reverse.jpg]]

## Ankylosaurus

Existing saddle places rider over armor crown between spike rows, clear of head and club tail. All mutation silhouettes readable; broad armor support with a spiked-style comfort caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/130-walk.jpg]]

## Brachiosaurus

Rider rests at shoulder/back behind long neck and ahead of dorsal spike row. Torso clear across mutations at 3x; spikes close behind saddle remain a presentation caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/131-walk.jpg]]

## DIMETRODON

Large sail occupies central carrying region and passes through default rider. Forward trial (0,.12,-.25) puts rider on neck/head with sail immediately behind back; does not produce a convincing saddle. Recommend sail/saddle redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/132-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/132-attempt1.jpg]]

## Gallimimus

Rider sits at back/neck base with clear torso and broad body beneath. Long tail reduces core proportion at 3x but does not obstruct saddle.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/133-walk.jpg]]

## MEGALODON

Original high point hovered rider at dorsal-fin height. Lower/rear normalized saddle (0,.16,.12) rests on actual back behind fin and ahead of tail. All mutations re-ridden and three Legendary-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/134-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.MEGALODON=Vector3.new(0,.16,.12)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/134-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/134-attempt1.jpg]]

## MICRORAPTOR

Wing/tail dominated 3x scale leaves small upright core. Original saddle hides rider inside wing/body region; raised trial (0,.18,0) still perches among moving wings without a clear carrying back. Recommend proportion/carry-pose redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/135-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/135-attempt1.jpg]]

## Mamoth

Default rider buried in broad rectangular back. Raised to (0,.36,.05); earlier higher trials floated and were lowered. Rider now clear behind head cap and tusks. All mutations re-ridden and three Legendary-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/136-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Mamoth=Vector3.new(0,.36,.05)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/136-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/136-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/136-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/136-attempt3.jpg]]

## Mosasaurus

Rider rests on broad front back behind head and before small dorsal ridge. Torso clear across mutations; long tail makes core relatively small at 3x.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/137-walk.jpg]]

## PLESIOSAUR

Default seat floated above back at long-neck height. Lowered to body at (0,.02,.08); lowest trial buried legs and was rejected. All mutations re-ridden and three Legendary-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/138-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.PLESIOSAUR=Vector3.new(0,.02,.08)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/138-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/138-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/138-attempt2.jpg]]

## PREHISTORIC_DRAGONFLY

Original saddle sat on slender abdomen. Shifted forward to thorax at normalized (0,.50,-.16); lower trial hid legs and was raised. All mutations re-ridden and nine-case group includes three passing Legendary-size R6 cases. Earlier black interrupted frame is invalid and excluded.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/139-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.PREHISTORIC_DRAGONFLY=Vector3.new(0,.50,-.16)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/139-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/139-attempt1-retake.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/139-attempt2.jpg]]

## PREHISTORIC_MOTH

Original saddle floated rider above body. Intermediate normalized point (0,.25,-.10) contacts upper body behind head; lowest trial buried legs. Wings still partly occlude lower rider during flap, a presentation caution. All mutations re-ridden and three Legendary-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/140-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.PREHISTORIC_MOTH=Vector3.new(0,.25,-.10)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/140-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/140-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/140-attempt2.jpg]]

## PTERANODON

Original saddle crowded chest/wing roots. Rear raised point (0,.15,.28) uses back behind long neck and crest. Side/reverse confirm torso clear; all mutations re-ridden and three Legendary-size R6 cases passed. Small core at wing-span scaling remains a proportion caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/141-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.PTERANODON=Vector3.new(0,.15,.28)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/141-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/141-attempt1-retake.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/141-attempt1-reverse.jpg]]

## PTERODACTYL

Default saddle buried rider by chest/wing roots. Rear raised point (0,.15,.28) uses back behind neck; torso clear across mutations. All mutations re-ridden and three Legendary-size R6 cases passed. Wing-span sizing leaves small core, a proportion caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/142-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.PTERODACTYL=Vector3.new(0,.15,.28)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/142-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/142-attempt1.jpg]]

## QUETZALCOATLUS

Moved rider from low chest/wing-root point to upper rear back at (0,.15,.28). Torso clears long neck and wings. All mutations re-ridden and three Legendary-size R6 cases passed. Small core beneath rider remains a proportion caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/143-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.QUETZALCOATLUS=Vector3.new(0,.15,.28)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/143-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/143-attempt1.jpg]]

## SABER_TOOTHED_TIGER

Broad central feline back supports rider clear of head and teeth. Clean all-mutation riding silhouette at 3x.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/144-walk.jpg]]

## STEGOSAURUS

Large plates occupy saddle region and hide/intersect default rider. Forward raised trial (0,.38,-.22) perches near neck with plates still at carrying area. Recommend plate/saddle redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/145-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/145-attempt1.jpg]]

## Spinosaurus

Original rider waist hidden at sail/body. Forward raised point (0,.30,-.12) uses front shoulder/neck base ahead of sail. All mutations re-ridden and three Legendary-size R6 checks passed; sail proximity remains a presentation caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/146-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Spinosaurus=Vector3.new(0,.30,-.12)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/146-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/146-attempt1.jpg]]

## T-Rex

Default rider crowded tall shoulder spikes. Front trials crowded head; rear normalized saddle (0,.32,.06) uses back behind tall shoulder spines, lifting torso clear of smaller ridge. Side/reverse checked; all mutations re-ridden and three Legendary-size R6 checks passed. Spiked back would benefit from a visible saddle.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides['T-Rex']=Vector3.new(0,.32,.06)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-attempt3.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-attempt4.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-attempt4-reverse.jpg]]

## Triceratops

Original rider waist and legs buried in block back. Raised normalized point to (0,.30,.03), clear behind frill and ahead of tail spikes. Higher trial floated. All mutations re-ridden and three Legendary-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/148-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Triceratops=Vector3.new(0,.30,.03)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/148-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/148-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/148-attempt2.jpg]]

## Velicoraptor

Rider sits at neck/back base with visible torso and carrying body beneath. Back ridge is close behind rider, a presentation caution; no major saddle obstruction observed across mutations.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/149-walk.jpg]]

## YI_QI

Default rider hidden among wing arms/body. Rear raised saddle (0,.25,.12) uses upper rump behind wing roots and clears torso. Side/reverse checked; wings still partially occlude legs. All mutations re-ridden and three Legendary-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/150-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.YI_QI=Vector3.new(0,.25,.12)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/150-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/150-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/150-attempt1-reverse.jpg]]


## Follow-up checkpoint

Final review checkpoint: 2026-10-18. Older sections below/above are historical; this checkpoint supersedes their counts and blockers.
24/24 Legendary species (72 Normal/Gold/Diamond variants) reviewed: 19 keepers, 5 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Final checkpoint: Studio Edit, temporary fixtures removed, normal server/client startup restored. Accepted fixes are saved in local sources, Studio Edit, package and separate build. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| ARCHAEOPTERYX | Recommend excluding from riding |
| ARGENTAVIS | Recommend excluding from riding |
| AZHDARCHID | Keep after fix |
| Ankylosaurus | Keep |
| Brachiosaurus | Keep |
| DIMETRODON | Recommend excluding from riding |
| Gallimimus | Keep |
| MEGALODON | Keep after fix |
| MICRORAPTOR | Recommend excluding from riding |
| Mamoth | Keep after fix |
| Mosasaurus | Keep |
| PLESIOSAUR | Keep after fix |
| PREHISTORIC_DRAGONFLY | Keep after fix |
| PREHISTORIC_MOTH | Keep after fix |
| PTERANODON | Keep after fix |
| PTERODACTYL | Keep after fix |
| QUETZALCOATLUS | Keep after fix |
| SABER_TOOTHED_TIGER | Keep |
| STEGOSAURUS | Recommend excluding from riding |
| Spinosaurus | Keep after fix |
| T-Rex | Keep after fix |
| Triceratops | Keep after fix |
| Velicoraptor | Keep |
| YI_QI | Keep after fix |

## ARCHAEOPTERYX

Large wings dominate requested 3x size and dwarf small upright carrying body. Default rider embedded in body/wing roots; raised trial (0,.18,0) perches among wings rather than giving clear back support through flap cycle. Recommend carry-pose/proportion redesign.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/127-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/127-attempt1.jpg]]

## ARGENTAVIS

Wing-dominated 3x scaling leaves upright core nearly rider-sized. Default and raised trial (0,.14,-.08) surround rider with moving wings and obscure lower body. Recommend carrying-pose/body proportion redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/128-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/128-attempt1.jpg]]

## AZHDARCHID

Default rider was buried near chest. Raised/rear point (0,.15,.28) uses actual back behind long neck, between wing roots. First high trial sat on neck and was rejected. Side/reverse checked; all mutations re-ridden and three Legendary-size R6 cases passed. Wing-span scaling leaves small core, a strong proportion caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/129-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.AZHDARCHID=Vector3.new(0,.15,.28)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/129-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/129-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/129-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/129-attempt2-reverse.jpg]]

## Ankylosaurus

Existing saddle places rider over armor crown between spike rows, clear of head and club tail. All mutation silhouettes readable; broad armor support with a spiked-style comfort caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/130-walk.jpg]]

## Brachiosaurus

Rider rests at shoulder/back behind long neck and ahead of dorsal spike row. Torso clear across mutations at 3x; spikes close behind saddle remain a presentation caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/131-walk.jpg]]

## DIMETRODON

Large sail occupies central carrying region and passes through default rider. Forward trial (0,.12,-.25) puts rider on neck/head with sail immediately behind back; does not produce a convincing saddle. Recommend sail/saddle redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/132-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/132-attempt1.jpg]]

## Gallimimus

Rider sits at back/neck base with clear torso and broad body beneath. Long tail reduces core proportion at 3x but does not obstruct saddle.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/133-walk.jpg]]

## MEGALODON

Original high point hovered rider at dorsal-fin height. Lower/rear normalized saddle (0,.16,.12) rests on actual back behind fin and ahead of tail. All mutations re-ridden and three Legendary-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/134-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.MEGALODON=Vector3.new(0,.16,.12)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/134-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/134-attempt1.jpg]]

## MICRORAPTOR

Wing/tail dominated 3x scale leaves small upright core. Original saddle hides rider inside wing/body region; raised trial (0,.18,0) still perches among moving wings without a clear carrying back. Recommend proportion/carry-pose redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/135-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/135-attempt1.jpg]]

## Mamoth

Default rider buried in broad rectangular back. Raised to (0,.36,.05); earlier higher trials floated and were lowered. Rider now clear behind head cap and tusks. All mutations re-ridden and three Legendary-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/136-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Mamoth=Vector3.new(0,.36,.05)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/136-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/136-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/136-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/136-attempt3.jpg]]

## Mosasaurus

Rider rests on broad front back behind head and before small dorsal ridge. Torso clear across mutations; long tail makes core relatively small at 3x.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/137-walk.jpg]]

## PLESIOSAUR

Default seat floated above back at long-neck height. Lowered to body at (0,.02,.08); lowest trial buried legs and was rejected. All mutations re-ridden and three Legendary-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/138-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.PLESIOSAUR=Vector3.new(0,.02,.08)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/138-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/138-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/138-attempt2.jpg]]

## PREHISTORIC_DRAGONFLY

Original saddle sat on slender abdomen. Shifted forward to thorax at normalized (0,.50,-.16); lower trial hid legs and was raised. All mutations re-ridden and nine-case group includes three passing Legendary-size R6 cases. Earlier black interrupted frame is invalid and excluded.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/139-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.PREHISTORIC_DRAGONFLY=Vector3.new(0,.50,-.16)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/139-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/139-attempt1-retake.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/139-attempt2.jpg]]

## PREHISTORIC_MOTH

Original saddle floated rider above body. Intermediate normalized point (0,.25,-.10) contacts upper body behind head; lowest trial buried legs. Wings still partly occlude lower rider during flap, a presentation caution. All mutations re-ridden and three Legendary-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/140-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.PREHISTORIC_MOTH=Vector3.new(0,.25,-.10)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/140-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/140-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/140-attempt2.jpg]]

## PTERANODON

Original saddle crowded chest/wing roots. Rear raised point (0,.15,.28) uses back behind long neck and crest. Side/reverse confirm torso clear; all mutations re-ridden and three Legendary-size R6 cases passed. Small core at wing-span scaling remains a proportion caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/141-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.PTERANODON=Vector3.new(0,.15,.28)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/141-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/141-attempt1-retake.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/141-attempt1-reverse.jpg]]

## PTERODACTYL

Default saddle buried rider by chest/wing roots. Rear raised point (0,.15,.28) uses back behind neck; torso clear across mutations. All mutations re-ridden and three Legendary-size R6 cases passed. Wing-span sizing leaves small core, a proportion caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/142-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.PTERODACTYL=Vector3.new(0,.15,.28)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/142-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/142-attempt1.jpg]]

## QUETZALCOATLUS

Moved rider from low chest/wing-root point to upper rear back at (0,.15,.28). Torso clears long neck and wings. All mutations re-ridden and three Legendary-size R6 cases passed. Small core beneath rider remains a proportion caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/143-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.QUETZALCOATLUS=Vector3.new(0,.15,.28)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/143-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/143-attempt1.jpg]]

## SABER_TOOTHED_TIGER

Broad central feline back supports rider clear of head and teeth. Clean all-mutation riding silhouette at 3x.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/144-walk.jpg]]

## STEGOSAURUS

Large plates occupy saddle region and hide/intersect default rider. Forward raised trial (0,.38,-.22) perches near neck with plates still at carrying area. Recommend plate/saddle redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/145-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/145-attempt1.jpg]]

## Spinosaurus

Original rider waist hidden at sail/body. Forward raised point (0,.30,-.12) uses front shoulder/neck base ahead of sail. All mutations re-ridden and three Legendary-size R6 checks passed; sail proximity remains a presentation caution.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/146-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Spinosaurus=Vector3.new(0,.30,-.12)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/146-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/146-attempt1.jpg]]

## T-Rex

Default rider crowded tall shoulder spikes. Front trials crowded head; rear normalized saddle (0,.32,.06) uses back behind tall shoulder spines, lifting torso clear of smaller ridge. Side/reverse checked; all mutations re-ridden and three Legendary-size R6 checks passed. Spiked back would benefit from a visible saddle.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides['T-Rex']=Vector3.new(0,.32,.06)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-attempt3.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-attempt4.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/147-attempt4-reverse.jpg]]

## Triceratops

Original rider waist and legs buried in block back. Raised normalized point to (0,.30,.03), clear behind frill and ahead of tail spikes. Higher trial floated. All mutations re-ridden and three Legendary-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/148-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Triceratops=Vector3.new(0,.30,.03)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/148-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/148-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/148-attempt2.jpg]]

## Velicoraptor

Rider sits at neck/back base with visible torso and carrying body beneath. Back ridge is close behind rider, a presentation caution; no major saddle obstruction observed across mutations.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/149-walk.jpg]]

## YI_QI

Default rider hidden among wing arms/body. Rear raised saddle (0,.25,.12) uses upper rump behind wing roots and clears torso. Side/reverse checked; wings still partially occlude legs. All mutations re-ridden and three Legendary-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Legendary/150-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.YI_QI=Vector3.new(0,.25,.12)

![[Attachments/Riding by Rarity 2026-10-17/Legendary/150-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/150-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Legendary/150-attempt1-reverse.jpg]]
