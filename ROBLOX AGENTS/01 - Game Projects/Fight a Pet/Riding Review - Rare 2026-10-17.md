---
type: verification
scope: project
project: "Fight a Pet"
status: reviewed
date: 2026-10-17
---

# Riding review — Rare — 2026-10-17

15/31 Rare species (45 Normal/Gold/Diamond variants) reviewed: 13 keepers, 1 design exclusion recommendations, 1 mesh repair blockers. Overall 90/164 species reviewed. Goal paused at the user’s request.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Studio is back in Edit mode; temporary audit fixtures removed and normal server/client startup restored. Accepted fixes are saved on disk, in Edit sources, package and separate build. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| Albatross | Keep |
| Bear | Keep |
| Bull | Keep |
| Cassowary | Temporarily blocked by mesh loading |
| Cobra | Recommend excluding from riding |
| Crocodile | Keep |
| Elephant | Keep |
| Emu | Keep after fix |
| FangtoothFish | Keep |
| Giraffee | Keep |
| GoblinShark | Keep |
| Gorilla | Keep after fix |
| Horse | Keep after fix |
| Hyena | Keep after fix |
| Kangaroo | Keep after fix |

## Albatross

Existing normalized saddle places rider on the folded-wing/back region behind long neck; torso and head remain clear at 2.5x.

![[Attachments/Riding by Rarity 2026-10-17/Rare/076-walk.jpg]]

## Bear

Existing saddle supports rider on broad central back behind head; all mutations show clear torso and stable fit at 2.5x.

![[Attachments/Riding by Rarity 2026-10-17/Rare/077-walk.jpg]]

## Bull

Existing seat lies on broad back behind shoulder hump, clear of horns and neck. Clean all-mutation silhouette at 2.5x.

![[Attachments/Riding by Rarity 2026-10-17/Rare/078-walk.jpg]]

## Cassowary

All three actual mounts invisible. Typed MeshPart preloading retried on live clones and actual dictionary templates: mesh rbxassetid://119323091700526 consistently returns Failure while textures succeed. Cannot visually judge saddle or model; inspect asset availability/permissions or repair supplied mesh. Do not treat numerical motion as visual acceptance.

![[Attachments/Riding by Rarity 2026-10-17/Rare/079-walk.jpg]]

Correction/retry: No speculative replacement or deletion; preserve model until asset is available.

## Cobra

Default saddle places rider against upright neck. Lower/rear trial (0,-.12,.06) clears neck but rides a very thin body with feet close to ground and little supporting surface at 2.5x. Recommend a thicker/coiled saddle region or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Rare/080-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Rare/080-attempt1.jpg]]

## Crocodile

Low wide central back supports saddle behind head and ahead of tail ridges. Rider is clear in all mutations; elongated tail reduces body proportion at 2.5x but no seat obstruction.

![[Attachments/Riding by Rarity 2026-10-17/Rare/081-walk.jpg]]

## Elephant

Wide upper back supports rider behind the tall head/ears; saddle clears trunk and tusks in all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Rare/082-walk.jpg]]

## Emu

Default point put rider on head. Moved normalized saddle to (0,.24,.12), placing rider on upper back behind long neck. First low trial buried rider and was rejected. All mutations re-ridden and three Rare-size R6 checks passed; body rocking makes contact vary slightly over walk cycle.

![[Attachments/Riding by Rarity 2026-10-17/Rare/083-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Emu=Vector3.new(0,.24,.12)

![[Attachments/Riding by Rarity 2026-10-17/Rare/083-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/083-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/083-attempt2.jpg]]

## FangtoothFish

Rounded rear upper body supports rider behind the broad head, with no tall fin through torso. Mutation silhouettes remain readable.

![[Attachments/Riding by Rarity 2026-10-17/Rare/084-walk.jpg]]

## Giraffee

Rider sits at upper back behind neck. Long neck makes torso small at 2.5x; preserve as proportion caution, with clear saddle and no torso obstruction.

![[Attachments/Riding by Rarity 2026-10-17/Rare/085-walk.jpg]]

## GoblinShark

Central back carries rider ahead of rear fins; long snout/tail shrink body proportion but rider remains clear and supported across mutations.

![[Attachments/Riding by Rarity 2026-10-17/Rare/086-walk.jpg]]

## Gorilla

Original saddle hid rider behind/inside massive shoulders. High front trial perched on shoulder crown; shifted to rear sloped back at normalized (0,.30,.28). Side/reverse confirm rider clears shoulders and rests on back. All mutations re-ridden and three Rare-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Gorilla=Vector3.new(0,.30,.28)

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-attempt3.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-attempt3-reverse.jpg]]

## Horse

Default attachment buried rider waist in broad back. Raised normalized seat to (0,.16,.03), exposing torso and legs behind neck. All three mutations re-ridden; targeted R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/088-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Horse=Vector3.new(0,.16,.03)

![[Attachments/Riding by Rarity 2026-10-17/Rare/088-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/088-attempt1.jpg]]

## Hyena

Back covered rider waist at default height. Raised normalized seat to (0,.25,.02), keeping rider clear of mane and supported by central back. All three mutations re-ridden; targeted R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/089-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Hyena=Vector3.new(0,.25,.02)

![[Attachments/Riding by Rarity 2026-10-17/Rare/089-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/089-attempt1.jpg]]

## Kangaroo

Original saddle perched rider against head. Lower rear point (0,-.08,.12) uses sloped rear body/tail-root support. Higher rear trial floated and was rejected. Side/reverse show clear rider; all mutations re-ridden and targeted R6 cases passed. Unusual rear riding silhouette is a style consideration.

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Kangaroo=Vector3.new(0,-.08,.12)

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-attempt2-reverse.jpg]]


## Follow-up checkpoint

31/31 Rare species (93 Normal/Gold/Diamond variants) reviewed: 27 keepers, 2 design exclusion recommendations, 2 mesh repair blockers. Overall 106/164 species reviewed. Goal remains active.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Current audit is an isolated Play session with temporary RideAuditServer/Client and normal startup disabled. Restore startup and remove fixtures when stopping. Accepted fixes below are saved on disk and tested through live re-rides; later changes may await the next Edit-source/build flush. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| Albatross | Keep |
| Bear | Keep |
| Bull | Keep |
| Cassowary | Temporarily blocked by mesh loading |
| Cobra | Recommend excluding from riding |
| Crocodile | Keep |
| Elephant | Keep |
| Emu | Keep after fix |
| FangtoothFish | Keep |
| Giraffee | Keep |
| GoblinShark | Keep |
| Gorilla | Keep after fix |
| Horse | Keep after fix |
| Hyena | Keep after fix |
| Kangaroo | Keep after fix |
| Lion | Keep after fix |
| Ostrich | Keep |
| Polar Bear | Keep |
| Seal | Keep after fix |
| SecretaryBird | Keep after fix |
| Serval | Keep after fix |
| Shark | Temporarily blocked by mesh loading |
| Shoebill | Keep after fix |
| Snake | Keep |
| Swordfish | Keep after fix |
| Tiger | Keep |
| TripleCobra | Recommend excluding from riding |
| Whale | Keep after fix |
| Wolf | Keep after fix |
| Yak | Keep after fix |
| Zebra | Keep after fix |

## Albatross

Existing normalized saddle places rider on the folded-wing/back region behind long neck; torso and head remain clear at 2.5x.

![[Attachments/Riding by Rarity 2026-10-17/Rare/076-walk.jpg]]

## Bear

Existing saddle supports rider on broad central back behind head; all mutations show clear torso and stable fit at 2.5x.

![[Attachments/Riding by Rarity 2026-10-17/Rare/077-walk.jpg]]

## Bull

Existing seat lies on broad back behind shoulder hump, clear of horns and neck. Clean all-mutation silhouette at 2.5x.

![[Attachments/Riding by Rarity 2026-10-17/Rare/078-walk.jpg]]

## Cassowary

All three actual mounts invisible. Typed MeshPart preloading retried on live clones and actual dictionary templates: mesh rbxassetid://119323091700526 consistently returns Failure while textures succeed. Cannot visually judge saddle or model; inspect asset availability/permissions or repair supplied mesh. Do not treat numerical motion as visual acceptance.

![[Attachments/Riding by Rarity 2026-10-17/Rare/079-walk.jpg]]

Correction/retry: No speculative replacement or deletion; preserve model until asset is available.

## Cobra

Default saddle places rider against upright neck. Lower/rear trial (0,-.12,.06) clears neck but rides a very thin body with feet close to ground and little supporting surface at 2.5x. Recommend a thicker/coiled saddle region or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Rare/080-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Rare/080-attempt1.jpg]]

## Crocodile

Low wide central back supports saddle behind head and ahead of tail ridges. Rider is clear in all mutations; elongated tail reduces body proportion at 2.5x but no seat obstruction.

![[Attachments/Riding by Rarity 2026-10-17/Rare/081-walk.jpg]]

## Elephant

Wide upper back supports rider behind the tall head/ears; saddle clears trunk and tusks in all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Rare/082-walk.jpg]]

## Emu

Default point put rider on head. Moved normalized saddle to (0,.24,.12), placing rider on upper back behind long neck. First low trial buried rider and was rejected. All mutations re-ridden and three Rare-size R6 checks passed; body rocking makes contact vary slightly over walk cycle.

![[Attachments/Riding by Rarity 2026-10-17/Rare/083-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Emu=Vector3.new(0,.24,.12)

![[Attachments/Riding by Rarity 2026-10-17/Rare/083-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/083-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/083-attempt2.jpg]]

## FangtoothFish

Rounded rear upper body supports rider behind the broad head, with no tall fin through torso. Mutation silhouettes remain readable.

![[Attachments/Riding by Rarity 2026-10-17/Rare/084-walk.jpg]]

## Giraffee

Rider sits at upper back behind neck. Long neck makes torso small at 2.5x; preserve as proportion caution, with clear saddle and no torso obstruction.

![[Attachments/Riding by Rarity 2026-10-17/Rare/085-walk.jpg]]

## GoblinShark

Central back carries rider ahead of rear fins; long snout/tail shrink body proportion but rider remains clear and supported across mutations.

![[Attachments/Riding by Rarity 2026-10-17/Rare/086-walk.jpg]]

## Gorilla

Original saddle hid rider behind/inside massive shoulders. High front trial perched on shoulder crown; shifted to rear sloped back at normalized (0,.30,.28). Side/reverse confirm rider clears shoulders and rests on back. All mutations re-ridden and three Rare-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Gorilla=Vector3.new(0,.30,.28)

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-attempt3.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-attempt3-reverse.jpg]]

## Horse

Default attachment buried rider waist in broad back. Raised normalized seat to (0,.16,.03), exposing torso and legs behind neck. All three mutations re-ridden; targeted R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/088-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Horse=Vector3.new(0,.16,.03)

![[Attachments/Riding by Rarity 2026-10-17/Rare/088-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/088-attempt1.jpg]]

## Hyena

Back covered rider waist at default height. Raised normalized seat to (0,.25,.02), keeping rider clear of mane and supported by central back. All three mutations re-ridden; targeted R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/089-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Hyena=Vector3.new(0,.25,.02)

![[Attachments/Riding by Rarity 2026-10-17/Rare/089-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/089-attempt1.jpg]]

## Kangaroo

Original saddle perched rider against head. Lower rear point (0,-.08,.12) uses sloped rear body/tail-root support. Higher rear trial floated and was rejected. Side/reverse show clear rider; all mutations re-ridden and targeted R6 cases passed. Unusual rear riding silhouette is a style consideration.

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Kangaroo=Vector3.new(0,-.08,.12)

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-attempt2-reverse.jpg]]

## Lion

Default seat crowds rider against the large mane. Shifted back/up to normalized (0,.24,.12), exposing torso and legs behind mane. All mutations re-ridden and three Rare-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/091-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Lion=Vector3.new(0,.24,.12)

![[Attachments/Riding by Rarity 2026-10-17/Rare/091-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/091-attempt1.jpg]]

## Ostrich

Broad rectangular back supports rider behind the neck. Rider clears head/neck and remains readable in all mutations at 2.5x.

![[Attachments/Riding by Rarity 2026-10-17/Rare/092-walk.jpg]]

## Polar Bear

Broad flat central back supports rider clear of head and shoulders. Clean silhouette in all three mutations.

![[Attachments/Riding by Rarity 2026-10-17/Rare/093-walk.jpg]]

## Seal

Default saddle sank rider waist/legs into wide block body. Initial raised point (.48Y) still hid legs; normalized (0,.78,0) clears the wide crown. All mutations re-ridden and three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/094-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Seal=Vector3.new(0,.78,0)

![[Attachments/Riding by Rarity 2026-10-17/Rare/094-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/094-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/094-attempt2.jpg]]

## SecretaryBird

Default point floated rider above crest feathers. Lower/rear saddle (0,.12,.14) rests on folded-wing/back region clear of long neck. Side/reverse checked, all mutations re-ridden, three R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/095-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.SecretaryBird=Vector3.new(0,.12,.14)

![[Attachments/Riding by Rarity 2026-10-17/Rare/095-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/095-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/095-attempt1-reverse.jpg]]

## Serval

Default back height covered rider waist. Raised normalized saddle to (0,.24,.02), clearing torso and legs while keeping central back support. All mutations re-ridden and three R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/096-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Serval=Vector3.new(0,.24,.02)

![[Attachments/Riding by Rarity 2026-10-17/Rare/096-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/096-attempt1.jpg]]

## Shark

All three actual mounts invisible. Actual typed dictionary MeshPart retry reports Failure for mesh rbxassetid://107807028741605 while textures succeed. Cannot judge visual riding suitability until asset availability/permissions are resolved.

![[Attachments/Riding by Rarity 2026-10-17/Rare/097-walk.jpg]]

Correction/retry: Preserve asset; no speculative replacement or deletion.

## Shoebill

Default seat perched rider on head. Moved to back at normalized (0,.18,.14); first low trial buried legs and was rejected. All mutations re-ridden; three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/098-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Shoebill=Vector3.new(0,.18,.14)

![[Attachments/Riding by Rarity 2026-10-17/Rare/098-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/098-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/098-attempt2.jpg]]

## Snake

Flat low horizontal body carries the rider with torso clear and no neck obstruction. Keep with strong proportion/style caution: elongated body gives a plank-like silhouette and feet close to body/floor at 2.5x. A coiled saddle would improve presentation.

![[Attachments/Riding by Rarity 2026-10-17/Rare/099-walk.jpg]]

## Swordfish

Default saddle crowds front dorsal fin. Shifted rear/up to normalized (0,.22,.12), placing rider behind fin on block body, ahead of tail. Low first trial buried legs. All mutations re-ridden; three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/100-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Swordfish=Vector3.new(0,.22,.12)

![[Attachments/Riding by Rarity 2026-10-17/Rare/100-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/100-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/100-attempt2.jpg]]

## Tiger

Central back supports rider behind head; torso clear and distinct across all mutations, including animated stride.

![[Attachments/Riding by Rarity 2026-10-17/Rare/101-walk.jpg]]

## TripleCobra

Default saddle crowds rider against raised multi-head necks. Lower/rear trial (0,-.12,.06) clears them but leaves a very thin carrying body and feet near ground at 2.5x. Recommend thicker/coiled saddle region or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Rare/102-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Rare/102-attempt1.jpg]]

## Whale

Default point floated rider behind dorsal fin. Lower/rear saddle (0,.24,.14) uses back behind fin; lowest trial buried legs and was rejected. All mutations re-ridden; three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/103-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Whale=Vector3.new(0,.24,.14)

![[Attachments/Riding by Rarity 2026-10-17/Rare/103-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/103-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/103-attempt2.jpg]]

## Wolf

Default saddle crowds shoulders. Shifted rear to (0,.14,.10), clearing torso on central back. Higher trial floated and was lowered. All mutations re-ridden; three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/104-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Wolf=Vector3.new(0,.14,.10)

![[Attachments/Riding by Rarity 2026-10-17/Rare/104-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/104-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/104-attempt2.jpg]]

## Yak

Default wide back hid rider waist and legs. Raised saddle to normalized (0,.50,.05), keeping rider behind hump and clear of horns. All mutations re-ridden; three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/105-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Yak=Vector3.new(0,.50,.05)

![[Attachments/Riding by Rarity 2026-10-17/Rare/105-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/105-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/105-attempt2.jpg]]

## Zebra

Default saddle buried rider legs/waist in block back. Raised normalized point to (0,.18,.03), clearing torso and legs behind neck. All mutations re-ridden; three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/106-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Zebra=Vector3.new(0,.18,.03)

![[Attachments/Riding by Rarity 2026-10-17/Rare/106-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/106-attempt1.jpg]]


## Follow-up checkpoint

Final review checkpoint: 2026-10-18. Older sections below/above are historical; this checkpoint supersedes their counts and blockers.
31/31 Rare species (93 Normal/Gold/Diamond variants) reviewed: 29 keepers, 2 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Final checkpoint: Studio Edit, temporary fixtures removed, normal server/client startup restored. Accepted fixes are saved in local sources, Studio Edit, package and separate build. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| Albatross | Keep |
| Bear | Keep |
| Bull | Keep |
| Cassowary | Keep |
| Cobra | Recommend excluding from riding |
| Crocodile | Keep |
| Elephant | Keep |
| Emu | Keep after fix |
| FangtoothFish | Keep |
| Giraffee | Keep |
| GoblinShark | Keep |
| Gorilla | Keep after fix |
| Horse | Keep after fix |
| Hyena | Keep after fix |
| Kangaroo | Keep after fix |
| Lion | Keep after fix |
| Ostrich | Keep |
| Polar Bear | Keep |
| Seal | Keep after fix |
| SecretaryBird | Keep after fix |
| Serval | Keep after fix |
| Shark | Keep after fix |
| Shoebill | Keep after fix |
| Snake | Keep |
| Swordfish | Keep after fix |
| Tiger | Keep |
| TripleCobra | Recommend excluding from riding |
| Whale | Keep after fix |
| Wolf | Keep after fix |
| Yak | Keep after fix |
| Zebra | Keep after fix |

## Albatross

Existing normalized saddle places rider on the folded-wing/back region behind long neck; torso and head remain clear at 2.5x.

![[Attachments/Riding by Rarity 2026-10-17/Rare/076-walk.jpg]]

## Bear

Existing saddle supports rider on broad central back behind head; all mutations show clear torso and stable fit at 2.5x.

![[Attachments/Riding by Rarity 2026-10-17/Rare/077-walk.jpg]]

## Bull

Existing seat lies on broad back behind shoulder hump, clear of horns and neck. Clean all-mutation silhouette at 2.5x.

![[Attachments/Riding by Rarity 2026-10-17/Rare/078-walk.jpg]]

## Cassowary

Fresh 2026-10-18 typed mesh retry now returns Success and all three mutations visibly render. Existing saddle (0,.12,.12) supports rider on back behind long neck. All mutations re-ridden and three Rare-size R6 checks pass. Earlier mesh-loading blocker is resolved and withdrawn.

![[Attachments/Riding by Rarity 2026-10-17/Rare/079-walk.jpg]]

Correction/retry: Existing seat retained; no replacement or deletion. Loading retry resolution only.

![[Attachments/Riding by Rarity 2026-10-17/Rare/079-before-mesh-retry.jpg]]

## Cobra

Default saddle places rider against upright neck. Lower/rear trial (0,-.12,.06) clears neck but rides a very thin body with feet close to ground and little supporting surface at 2.5x. Recommend a thicker/coiled saddle region or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Rare/080-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Rare/080-attempt1.jpg]]

## Crocodile

Low wide central back supports saddle behind head and ahead of tail ridges. Rider is clear in all mutations; elongated tail reduces body proportion at 2.5x but no seat obstruction.

![[Attachments/Riding by Rarity 2026-10-17/Rare/081-walk.jpg]]

## Elephant

Wide upper back supports rider behind the tall head/ears; saddle clears trunk and tusks in all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Rare/082-walk.jpg]]

## Emu

Default point put rider on head. Moved normalized saddle to (0,.24,.12), placing rider on upper back behind long neck. First low trial buried rider and was rejected. All mutations re-ridden and three Rare-size R6 checks passed; body rocking makes contact vary slightly over walk cycle.

![[Attachments/Riding by Rarity 2026-10-17/Rare/083-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Emu=Vector3.new(0,.24,.12)

![[Attachments/Riding by Rarity 2026-10-17/Rare/083-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/083-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/083-attempt2.jpg]]

## FangtoothFish

Rounded rear upper body supports rider behind the broad head, with no tall fin through torso. Mutation silhouettes remain readable.

![[Attachments/Riding by Rarity 2026-10-17/Rare/084-walk.jpg]]

## Giraffee

Rider sits at upper back behind neck. Long neck makes torso small at 2.5x; preserve as proportion caution, with clear saddle and no torso obstruction.

![[Attachments/Riding by Rarity 2026-10-17/Rare/085-walk.jpg]]

## GoblinShark

Central back carries rider ahead of rear fins; long snout/tail shrink body proportion but rider remains clear and supported across mutations.

![[Attachments/Riding by Rarity 2026-10-17/Rare/086-walk.jpg]]

## Gorilla

Original saddle hid rider behind/inside massive shoulders. High front trial perched on shoulder crown; shifted to rear sloped back at normalized (0,.30,.28). Side/reverse confirm rider clears shoulders and rests on back. All mutations re-ridden and three Rare-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Gorilla=Vector3.new(0,.30,.28)

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-attempt3.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/087-attempt3-reverse.jpg]]

## Horse

Default attachment buried rider waist in broad back. Raised normalized seat to (0,.16,.03), exposing torso and legs behind neck. All three mutations re-ridden; targeted R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/088-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Horse=Vector3.new(0,.16,.03)

![[Attachments/Riding by Rarity 2026-10-17/Rare/088-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/088-attempt1.jpg]]

## Hyena

Back covered rider waist at default height. Raised normalized seat to (0,.25,.02), keeping rider clear of mane and supported by central back. All three mutations re-ridden; targeted R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/089-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Hyena=Vector3.new(0,.25,.02)

![[Attachments/Riding by Rarity 2026-10-17/Rare/089-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/089-attempt1.jpg]]

## Kangaroo

Original saddle perched rider against head. Lower rear point (0,-.08,.12) uses sloped rear body/tail-root support. Higher rear trial floated and was rejected. Side/reverse show clear rider; all mutations re-ridden and targeted R6 cases passed. Unusual rear riding silhouette is a style consideration.

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Kangaroo=Vector3.new(0,-.08,.12)

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/090-attempt2-reverse.jpg]]

## Lion

Default seat crowds rider against the large mane. Shifted back/up to normalized (0,.24,.12), exposing torso and legs behind mane. All mutations re-ridden and three Rare-size R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/091-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Lion=Vector3.new(0,.24,.12)

![[Attachments/Riding by Rarity 2026-10-17/Rare/091-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/091-attempt1.jpg]]

## Ostrich

Broad rectangular back supports rider behind the neck. Rider clears head/neck and remains readable in all mutations at 2.5x.

![[Attachments/Riding by Rarity 2026-10-17/Rare/092-walk.jpg]]

## Polar Bear

Broad flat central back supports rider clear of head and shoulders. Clean silhouette in all three mutations.

![[Attachments/Riding by Rarity 2026-10-17/Rare/093-walk.jpg]]

## Seal

Default saddle sank rider waist/legs into wide block body. Initial raised point (.48Y) still hid legs; normalized (0,.78,0) clears the wide crown. All mutations re-ridden and three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/094-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Seal=Vector3.new(0,.78,0)

![[Attachments/Riding by Rarity 2026-10-17/Rare/094-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/094-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/094-attempt2.jpg]]

## SecretaryBird

Default point floated rider above crest feathers. Lower/rear saddle (0,.12,.14) rests on folded-wing/back region clear of long neck. Side/reverse checked, all mutations re-ridden, three R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/095-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.SecretaryBird=Vector3.new(0,.12,.14)

![[Attachments/Riding by Rarity 2026-10-17/Rare/095-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/095-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/095-attempt1-reverse.jpg]]

## Serval

Default back height covered rider waist. Raised normalized saddle to (0,.24,.02), clearing torso and legs while keeping central back support. All mutations re-ridden and three R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/096-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Serval=Vector3.new(0,.24,.02)

![[Attachments/Riding by Rarity 2026-10-17/Rare/096-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/096-attempt1.jpg]]

## Shark

Fresh typed mesh retry returns Success and all mutations visibly render. Default rider perched on dorsal fin; rear/lower saddle (0,.16,.12) rests on back behind fin. All mutations re-ridden and three Rare-size R6 checks passed. Earlier mesh-loading blocker resolved and withdrawn.

![[Attachments/Riding by Rarity 2026-10-17/Rare/097-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Shark=Vector3.new(0,.16,.12)

![[Attachments/Riding by Rarity 2026-10-17/Rare/097-before-mesh-retry.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/097-before-seat-fix.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/097-mesh-resolved-seat-attempt.jpg]]

## Shoebill

Default seat perched rider on head. Moved to back at normalized (0,.18,.14); first low trial buried legs and was rejected. All mutations re-ridden; three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/098-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Shoebill=Vector3.new(0,.18,.14)

![[Attachments/Riding by Rarity 2026-10-17/Rare/098-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/098-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/098-attempt2.jpg]]

## Snake

Flat low horizontal body carries the rider with torso clear and no neck obstruction. Keep with strong proportion/style caution: elongated body gives a plank-like silhouette and feet close to body/floor at 2.5x. A coiled saddle would improve presentation.

![[Attachments/Riding by Rarity 2026-10-17/Rare/099-walk.jpg]]

## Swordfish

Default saddle crowds front dorsal fin. Shifted rear/up to normalized (0,.22,.12), placing rider behind fin on block body, ahead of tail. Low first trial buried legs. All mutations re-ridden; three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/100-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Swordfish=Vector3.new(0,.22,.12)

![[Attachments/Riding by Rarity 2026-10-17/Rare/100-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/100-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/100-attempt2.jpg]]

## Tiger

Central back supports rider behind head; torso clear and distinct across all mutations, including animated stride.

![[Attachments/Riding by Rarity 2026-10-17/Rare/101-walk.jpg]]

## TripleCobra

Default saddle crowds rider against raised multi-head necks. Lower/rear trial (0,-.12,.06) clears them but leaves a very thin carrying body and feet near ground at 2.5x. Recommend thicker/coiled saddle region or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Rare/102-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Rare/102-attempt1.jpg]]

## Whale

Default point floated rider behind dorsal fin. Lower/rear saddle (0,.24,.14) uses back behind fin; lowest trial buried legs and was rejected. All mutations re-ridden; three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/103-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Whale=Vector3.new(0,.24,.14)

![[Attachments/Riding by Rarity 2026-10-17/Rare/103-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/103-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/103-attempt2.jpg]]

## Wolf

Default saddle crowds shoulders. Shifted rear to (0,.14,.10), clearing torso on central back. Higher trial floated and was lowered. All mutations re-ridden; three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/104-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Wolf=Vector3.new(0,.14,.10)

![[Attachments/Riding by Rarity 2026-10-17/Rare/104-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/104-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/104-attempt2.jpg]]

## Yak

Default wide back hid rider waist and legs. Raised saddle to normalized (0,.50,.05), keeping rider behind hump and clear of horns. All mutations re-ridden; three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/105-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Yak=Vector3.new(0,.50,.05)

![[Attachments/Riding by Rarity 2026-10-17/Rare/105-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/105-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/105-attempt2.jpg]]

## Zebra

Default saddle buried rider legs/waist in block back. Raised normalized point to (0,.18,.03), clearing torso and legs behind neck. All mutations re-ridden; three Rare-size R6 checks passed.

![[Attachments/Riding by Rarity 2026-10-17/Rare/106-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Zebra=Vector3.new(0,.18,.03)

![[Attachments/Riding by Rarity 2026-10-17/Rare/106-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Rare/106-attempt1.jpg]]
