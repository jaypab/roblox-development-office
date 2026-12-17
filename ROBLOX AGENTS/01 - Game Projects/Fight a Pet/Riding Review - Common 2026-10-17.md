---
type: verification
scope: project
project: "Fight a Pet"
status: reviewed
date: 2026-10-17
---

# Riding review — Common — 2026-10-17

19 species / 57 mutations reviewed at current rarity sizes. Normal, Gold and Diamond appear together in each primary picture. All screenshots are genuine Studio captures. No assets or hatch entries were deleted.

The primary images show animated walking poses with translation held after real movement was sampled; mutation effects are muted for saddle visibility. Numerical records include actual idle, moving and stopped phases, bone motion, attachment error and client rider-clip advancement. Server AnimationTrack.Length was zero while clients had the 0.917-second clip loaded and advancing; client observations are the rider playback evidence. Pet clips used the procedural fallback in this session.

The 19 Common species have 57 measured R15 variants. Fifteen species are retained visually (including four corrected saddles); Goldfish and Hamster are design exclusion recommendations; Pony and Quokka are mesh-fetch failures and cannot be visually approved. These latter outcomes remain problems, even though their metadata/physics tests pass. Four corrected Common saddles also passed 12 actual R6 re-rides. The other 145 species still require their own visual review.

Idle raw captures are retained locally as diagnostics; some first-pass idle images retain a stale effects caption and are not used as approved visual evidence here. Primary walking pictures below have effects deliberately muted. Goldfish full-effects trial with a stale caption is also excluded; its muted trial is the evidence used.

Production change: only MountConfig adds Chicken (0,.24,.10), GuiennaPig (0,.24,.10), Muscovy Duck (0,.14,.03) and Pigeon (0,0,.12). Accepted poses were re-ridden after correction; before pictures remain attached. Goldfish/Hamster trial offsets were discarded when restarting the isolated session. Studio Edit source and separate 72-source build contain the four accepted corrections.

Current goal remains active. At this checkpoint an isolated playtest is running for the next rarity; normal ServerMain/ClientMain are temporarily disabled and RideAuditServer/Client are test-only fixtures. No profiles are loaded/saved or publication performed. Restore normal startup and remove fixtures when stopping the audit.

| Species | Assessment |
| --- | --- |
| Australian Cattle Dog | Keep |
| Boston Terrier | Keep |
| Bunny | Keep |
| Capybara | Keep |
| Cat | Keep |
| Chicken | Keep after fix |
| Cow | Keep |
| English Bulldog | Keep |
| Frog | Keep |
| Goat | Keep |
| GoldenRetriver | Keep |
| Goldfish | Recommend excluding from riding |
| GuiennaPig | Keep after fix |
| Hamster | Recommend excluding from riding |
| Muscovy Duck | Keep after fix |
| Pigeon | Keep after fix |
| Pony | Temporarily exclude â€” mesh repair required |
| Quokka | Temporarily exclude â€” mesh repair required |
| Snail | Keep |

## Australian Cattle Dog

Keep. All three mutations place the pelvis on the upper back with a clear forward riding silhouette. Walk bones and physical motion observed. Client rider clip loaded (0.917 s), played and advanced on the actual re-ride.

![[Attachments/Riding by Rarity 2026-10-17/Common/001-walk.jpg]]

## Boston Terrier

Keep. Existing saddle correction still aligns all three pelvises on the back at 2x. Clear head and limb silhouette; walking bones move. Client rider clip loaded (0.917 s), played and advanced on the actual re-ride.

![[Attachments/Riding by Rarity 2026-10-17/Common/002-walk.jpg]]

## Bunny

Keep. Existing lowered rear-body saddle supports the rider behind the tall head across all mutations. Hop-like body motion measured, no severe contact clipping visible. Client rider clip loaded (0.917 s), played and advanced on the actual re-ride.

![[Attachments/Riding by Rarity 2026-10-17/Common/003-walk.jpg]]

## Capybara

Keep. Broad back and stable forward seated pose. Normal rider partly hidden by the large head in the primary side photo; reverse view required before final visual acceptance. Reverse view now verifies supported pelvis contact in all three mutations.

![[Attachments/Riding by Rarity 2026-10-17/Common/004-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/004-reverse.jpg]]

## Cat

Keep. All mutations have supported pelvises on the back, clear forward posture and visible leg motion. Actual client rider clip loaded and advanced.

![[Attachments/Riding by Rarity 2026-10-17/Common/005-walk.jpg]]

## Chicken

Keep after fix. Original anatomy point placed the rider against the head/neck. Corrected saddle to normalized (0,.24,.10), re-rode all mutations and inspected both sides. Rider now rests behind head above body. Before and reverse photos retained.

![[Attachments/Riding by Rarity 2026-10-17/Common/006-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Chicken=Vector3.new(0,.24,.10)

![[Attachments/Riding by Rarity 2026-10-17/Common/006-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/006-reverse.jpg]]

## Cow

Keep. Broad back supports rider across all mutations. Legs and tail remain readable during procedural motion; actual rider clip plays.

![[Attachments/Riding by Rarity 2026-10-17/Common/007-walk.jpg]]

## English Bulldog

Keep. Supported centered pelvis, clear head and tail, consistent posture across all three mutations. No severe geometry defect seen.

![[Attachments/Riding by Rarity 2026-10-17/Common/008-walk.jpg]]

## Frog

Keep. Broad upper body can carry rider behind the head. Normal rider partly hidden in primary side view; reverse view pending. A more distinct hop is an optional gait enhancement, not evidence of a broken mesh. Reverse view now verifies supported pelvis contact in all three mutations.

![[Attachments/Riding by Rarity 2026-10-17/Common/009-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/009-reverse.jpg]]

## Goat

Keep. Rider supported on broad back behind horns in all three variants; forward alignment and limb movement are readable.

![[Attachments/Riding by Rarity 2026-10-17/Common/010-walk.jpg]]

## GoldenRetriver

Keep. Rider supported between shoulders and raised tail across mutations; no tail/head intersection visible. Actual client clip advanced.

![[Attachments/Riding by Rarity 2026-10-17/Common/011-walk.jpg]]

## Goldfish

Recommend excluding from riding. Central dorsal fin occupies the normal saddle area; default placement perches rider at the fin. A lower forward saddle trial (0,.24,-.20) avoids the fin by putting rider on the head. Side and overhead views do not show a convincing broad body seat. Recommend collection/garden use unless the mesh or a proper saddle is redesigned. This is a visual design recommendation, not a technical mount failure or asset deletion.

![[Attachments/Riding by Rarity 2026-10-17/Common/012-walk.jpg]]

Correction/retry: Live trial only; no production Goldfish override or asset changes.

![[Attachments/Riding by Rarity 2026-10-17/Common/012-before-overhead.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/012-seat-attempt-muted.jpg]]

## GuiennaPig

Keep after fix. Default saddle buried torso inside body. Raised to normalized (0,.24,.10), re-rode all mutations; rider now sits above broad back behind head. Reverse contact view pending. Reverse view now verifies all three contacts.

![[Attachments/Riding by Rarity 2026-10-17/Common/013-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.GuiennaPig=Vector3.new(0,.24,.10)

![[Attachments/Riding by Rarity 2026-10-17/Common/013-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/013-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/013-reverse.jpg]]

## Hamster

Recommend excluding from riding. Upright mesh has no convincing horizontal back for this seated riding pose. Default point perches on top of the head. Lower/rear trial (0,.15,.18) hides rider inside body from both side and reverse views. Requires an alternate piggyback/shoulder pose or mesh redesign rather than another height offset. Recommend collection/garden use; no production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Common/014-walk.jpg]]

Correction/retry: Live trial rejected; returned to original normalized (0,.5,0) for baseline re-ride; no production override.

![[Attachments/Riding by Rarity 2026-10-17/Common/014-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/014-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/014-attempt1-reverse.jpg]]

## Muscovy Duck

Keep after fix. Default point floated rider far above the rendered back. Lowered to normalized (0,.14,.03); rider is now supported on back behind neck, consistent across all mutations. First lower trial was inside body and was rejected.

![[Attachments/Riding by Rarity 2026-10-17/Common/015-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides['Muscovy Duck']=Vector3.new(0,.14,.03)

![[Attachments/Riding by Rarity 2026-10-17/Common/015-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/015-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/015-attempt2.jpg]]

## Pigeon

Keep after fix. Original attachment was offset toward neck/side. Centered on broad back at normalized (0,0,.12), re-rode all three mutations. First raised trial floated slightly and was rejected.

![[Attachments/Riding by Rarity 2026-10-17/Common/016-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Pigeon=Vector3.new(0,0,.12)

![[Attachments/Riding by Rarity 2026-10-17/Common/016-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/016-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/016-attempt2.jpg]]

## Pony

Temporarily exclude â€” mesh repair required. All three mutations render no pet. Client mesh 117590423894560 remained Loading then reported AssetFetchStatus.Failure after targeted retry. Rider and skeletal metadata alone do not prove model appearance. Asset loading must be repaired and all variants re-reviewed before riding approval; this is not a judgement that the visible model is ugly.

![[Attachments/Riding by Rarity 2026-10-17/Common/017-walk.jpg]]

Correction/retry: Targeted asset warmup attempted; exact failure cause not proven. No replacement or deletion.

## Quokka

Temporarily exclude â€” mesh repair required. All three mutations render no pet. Client mesh 103270062790336 remained Loading then reported AssetFetchStatus.Failure after targeted retry. Cannot approve riding appearance without the mesh; repair access/loading and repeat review.

![[Attachments/Riding by Rarity 2026-10-17/Common/018-walk.jpg]]

Correction/retry: Targeted asset warmup attempted; exact failure cause not proven. No replacement or deletion.

## Snail

Keep. Broad flat shell supports the rider cleanly across mutations; head and shell spiral remain readable. Slow body/shell procedural motion is consistent with its silhouette and actual motion/clip advancement is recorded.

![[Attachments/Riding by Rarity 2026-10-17/Common/019-walk.jpg]]


## [2026-10-17] loading correction | Pony and Quokka blockers resolved
Actual MeshPart instance preloading resolved the invisible/gray results. URL-only preloading had produced misleading asset-type failures; those failures do not prove corrupt meshes or missing permissions. Pony and Quokka were re-ridden in Normal/Gold/Diamond and are keepers (Quokka has a torso/tail proportion note). Common now has 17 keepers and two design exclusion recommendations (Goldfish/Hamster), with no remaining mesh blocker from this pass. The earlier loading-blocker entries are historical and withdrawn. DumboOctopus, Fossa, Great Dane, HoneyBadger and Jackal also render after typed retry; fresh proof is attached in [[01 - Game Projects/Fight a Pet/Riding Mesh Loading Retest 2026-10-17]].


## Follow-up checkpoint

Final review checkpoint: 2026-10-18. Older sections below/above are historical; this checkpoint supersedes their counts and blockers.
19/19 Common species (57 Normal/Gold/Diamond variants) reviewed: 17 keepers, 2 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Final checkpoint: Studio Edit, temporary fixtures removed, normal server/client startup restored. Accepted fixes are saved in local sources, Studio Edit, package and separate build. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| Australian Cattle Dog | Keep |
| Boston Terrier | Keep |
| Bunny | Keep |
| Capybara | Keep |
| Cat | Keep |
| Chicken | Keep after fix |
| Cow | Keep |
| English Bulldog | Keep |
| Frog | Keep |
| Goat | Keep |
| GoldenRetriver | Keep |
| Goldfish | Recommend excluding from riding |
| GuiennaPig | Keep after fix |
| Hamster | Recommend excluding from riding |
| Muscovy Duck | Keep after fix |
| Pigeon | Keep after fix |
| Pony | Keep |
| Quokka | Keep â€” body proportion caution |
| Snail | Keep |

## Australian Cattle Dog

All three mutations place the pelvis on the upper back with a clear forward riding silhouette. Walk bones and physical motion observed. Client rider clip loaded (0.917 s), played and advanced on the actual re-ride.

![[Attachments/Riding by Rarity 2026-10-17/Common/001-walk.jpg]]

## Boston Terrier

Existing saddle correction still aligns all three pelvises on the back at 2x. Clear head and limb silhouette; walking bones move. Client rider clip loaded (0.917 s), played and advanced on the actual re-ride.

![[Attachments/Riding by Rarity 2026-10-17/Common/002-walk.jpg]]

## Bunny

Existing lowered rear-body saddle supports the rider behind the tall head across all mutations. Hop-like body motion measured, no severe contact clipping visible. Client rider clip loaded (0.917 s), played and advanced on the actual re-ride.

![[Attachments/Riding by Rarity 2026-10-17/Common/003-walk.jpg]]

## Capybara

Broad back and stable forward seated pose. Normal rider partly hidden by the large head in the primary side photo; reverse view required before final visual acceptance. Reverse view now verifies supported pelvis contact in all three mutations.

![[Attachments/Riding by Rarity 2026-10-17/Common/004-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/004-reverse.jpg]]

## Cat

All mutations have supported pelvises on the back, clear forward posture and visible leg motion. Actual client rider clip loaded and advanced.

![[Attachments/Riding by Rarity 2026-10-17/Common/005-walk.jpg]]

## Chicken

Original anatomy point placed the rider against the head/neck. Corrected saddle to normalized (0,.24,.10), re-rode all mutations and inspected both sides. Rider now rests behind head above body. Before and reverse photos retained.

![[Attachments/Riding by Rarity 2026-10-17/Common/006-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Chicken=Vector3.new(0,.24,.10)

![[Attachments/Riding by Rarity 2026-10-17/Common/006-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/006-reverse.jpg]]

## Cow

Broad back supports rider across all mutations. Legs and tail remain readable during procedural motion; actual rider clip plays.

![[Attachments/Riding by Rarity 2026-10-17/Common/007-walk.jpg]]

## English Bulldog

Supported centered pelvis, clear head and tail, consistent posture across all three mutations. No severe geometry defect seen.

![[Attachments/Riding by Rarity 2026-10-17/Common/008-walk.jpg]]

## Frog

Broad upper body can carry rider behind the head. Normal rider partly hidden in primary side view; reverse view pending. A more distinct hop is an optional gait enhancement, not evidence of a broken mesh. Reverse view now verifies supported pelvis contact in all three mutations.

![[Attachments/Riding by Rarity 2026-10-17/Common/009-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/009-reverse.jpg]]

## Goat

Rider supported on broad back behind horns in all three variants; forward alignment and limb movement are readable.

![[Attachments/Riding by Rarity 2026-10-17/Common/010-walk.jpg]]

## GoldenRetriver

Rider supported between shoulders and raised tail across mutations; no tail/head intersection visible. Actual client clip advanced.

![[Attachments/Riding by Rarity 2026-10-17/Common/011-walk.jpg]]

## Goldfish

Central dorsal fin occupies the normal saddle area; default placement perches rider at the fin. A lower forward saddle trial (0,.24,-.20) avoids the fin by putting rider on the head. Side and overhead views do not show a convincing broad body seat. Recommend collection/garden use unless the mesh or a proper saddle is redesigned. This is a visual design recommendation, not a technical mount failure or asset deletion.

![[Attachments/Riding by Rarity 2026-10-17/Common/012-walk.jpg]]

Correction/retry: Live trial only; no production Goldfish override or asset changes.

![[Attachments/Riding by Rarity 2026-10-17/Common/012-before-overhead.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/012-seat-attempt-muted.jpg]]

## GuiennaPig

Default saddle buried torso inside body. Raised to normalized (0,.24,.10), re-rode all mutations; rider now sits above broad back behind head. Reverse contact view pending. Reverse view now verifies all three contacts.

![[Attachments/Riding by Rarity 2026-10-17/Common/013-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.GuiennaPig=Vector3.new(0,.24,.10)

![[Attachments/Riding by Rarity 2026-10-17/Common/013-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/013-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/013-reverse.jpg]]

## Hamster

Upright mesh has no convincing horizontal back for this seated riding pose. Default point perches on top of the head. Lower/rear trial (0,.15,.18) hides rider inside body from both side and reverse views. Requires an alternate piggyback/shoulder pose or mesh redesign rather than another height offset. Recommend collection/garden use; no production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Common/014-walk.jpg]]

Correction/retry: Live trial rejected; returned to original normalized (0,.5,0) for baseline re-ride; no production override.

![[Attachments/Riding by Rarity 2026-10-17/Common/014-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/014-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/014-attempt1-reverse.jpg]]

## Muscovy Duck

Default point floated rider far above the rendered back. Lowered to normalized (0,.14,.03); rider is now supported on back behind neck, consistent across all mutations. First lower trial was inside body and was rejected.

![[Attachments/Riding by Rarity 2026-10-17/Common/015-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides['Muscovy Duck']=Vector3.new(0,.14,.03)

![[Attachments/Riding by Rarity 2026-10-17/Common/015-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/015-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/015-attempt2.jpg]]

## Pigeon

Original attachment was offset toward neck/side. Centered on broad back at normalized (0,0,.12), re-rode all three mutations. First raised trial floated slightly and was rejected.

![[Attachments/Riding by Rarity 2026-10-17/Common/016-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Pigeon=Vector3.new(0,0,.12)

![[Attachments/Riding by Rarity 2026-10-17/Common/016-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/016-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/016-attempt2.jpg]]

## Pony

Typed MeshPart preloading resolved the earlier invisible render. Fresh all-mutation re-rides show a supported back seat and clear rider silhouette. Earlier mesh repair recommendation is withdrawn.

![[Attachments/Riding by Rarity 2026-10-17/Common/017-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/017-preload-before-walk.jpg]]

## Quokka

Typed MeshPart preloading resolved the earlier invisible render. All mutations now show a supported back seat, clear forward posture and unobstructed tail. Long tail reduces torso size at 2x but no severe clipping is visible. Earlier mesh repair recommendation is withdrawn.

![[Attachments/Riding by Rarity 2026-10-17/Common/018-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Common/018-preload-before-walk.jpg]]

## Snail

Broad flat shell supports the rider cleanly across mutations; head and shell spiral remain readable. Slow body/shell procedural motion is consistent with its silhouette and actual motion/clip advancement is recorded.

![[Attachments/Riding by Rarity 2026-10-17/Common/019-walk.jpg]]
