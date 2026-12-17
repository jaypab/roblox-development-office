---
type: verification
scope: project
project: "Fight a Pet"
status: reviewed
date: 2026-10-17
---

# Riding review — Mythic — 2026-10-17

5/5 Mythic species (15 Normal/Gold/Diamond variants) reviewed: 4 keepers, 1 design exclusion recommendations, 0 mesh repair blockers. Overall 155/164 species reviewed. Goal remains active.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Current audit is an isolated Play session with temporary RideAuditServer/Client and normal startup disabled. Restore startup and remove fixtures when stopping. Accepted fixes below are saved on disk and tested through live re-rides; later changes may await the next Edit-source/build flush. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| Amphiptere | Keep |
| GRIFFIN | Keep |
| HYDRA | Recommend excluding from riding |
| KRAKEN | Keep after fix |
| Lindworm | Keep after fix |

## Amphiptere

Existing low back saddle supports rider behind wing roots on broad curved serpent body. Torso clear in all mutations at 3.5x. Wings partly occlude legs, a presentation caution.

![[Attachments/Riding by Rarity 2026-10-17/Mythic/151-walk.jpg]]

## GRIFFIN

Quadruped back supports rider behind head/neck and between wing roots. Torso readable across mutations at 3.5x; raised wings partially occlude lower rider.

![[Attachments/Riding by Rarity 2026-10-17/Mythic/152-walk.jpg]]

## HYDRA

User explicitly confirmed HYDRA is unsuitable for riding (2026-10-18). Default seat embeds rider in neck; rear trial (0,-.12,.06) floats above narrow low carrying body. Keep for collection/garden use unless separately redesigned.

![[Attachments/Riding by Rarity 2026-10-17/Mythic/153-walk.jpg]]

Correction/retry: User-confirmed exclusion recommendation. Trial rejected; original automatic point restored live. No asset deletion or production seat override.

![[Attachments/Riding by Rarity 2026-10-17/Mythic/153-attempt1.jpg]]

## KRAKEN

Default rider embedded in mantle side. Raised normalized saddle to (0,.50,0), supported by broad mantle crown clear of tentacles. All mutations re-ridden; three Mythic-size R6 checks passed. This is stylized mantle-roof riding rather than a conventional back saddle.

![[Attachments/Riding by Rarity 2026-10-17/Mythic/154-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.KRAKEN=Vector3.new(0,.50,0)

![[Attachments/Riding by Rarity 2026-10-17/Mythic/154-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Mythic/154-attempt1.jpg]]

## Lindworm

Original seat embedded at neck base. Rear point (0,-.12,.06) uses raised body hump, clearing neck and horns. All mutations re-ridden; three Mythic-size R6 cases passed. Borderline presentation: low serpentine hump saddle should receive user art review; unlike HYDRA trial it has visible raised support.

![[Attachments/Riding by Rarity 2026-10-17/Mythic/155-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Lindworm=Vector3.new(0,-.12,.06)

![[Attachments/Riding by Rarity 2026-10-17/Mythic/155-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Mythic/155-attempt1.jpg]]


## Follow-up checkpoint

Final review checkpoint: 2026-10-18. Older sections below/above are historical; this checkpoint supersedes their counts and blockers.
5/5 Mythic species (15 Normal/Gold/Diamond variants) reviewed: 4 keepers, 1 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Final checkpoint: Studio Edit, temporary fixtures removed, normal server/client startup restored. Accepted fixes are saved in local sources, Studio Edit, package and separate build. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| Amphiptere | Keep |
| GRIFFIN | Keep |
| HYDRA | Recommend excluding from riding |
| KRAKEN | Keep after fix |
| Lindworm | Keep after fix |

## Amphiptere

Existing low back saddle supports rider behind wing roots on broad curved serpent body. Torso clear in all mutations at 3.5x. Wings partly occlude legs, a presentation caution.

![[Attachments/Riding by Rarity 2026-10-17/Mythic/151-walk.jpg]]

## GRIFFIN

Quadruped back supports rider behind head/neck and between wing roots. Torso readable across mutations at 3.5x; raised wings partially occlude lower rider.

![[Attachments/Riding by Rarity 2026-10-17/Mythic/152-walk.jpg]]

## HYDRA

User explicitly confirmed HYDRA is unsuitable for riding (2026-10-18). Default seat embeds rider in neck; rear trial (0,-.12,.06) floats above narrow low carrying body. Keep for collection/garden use unless separately redesigned.

![[Attachments/Riding by Rarity 2026-10-17/Mythic/153-walk.jpg]]

Correction/retry: User-confirmed exclusion recommendation. Trial rejected; original automatic point restored live. No asset deletion or production seat override.

![[Attachments/Riding by Rarity 2026-10-17/Mythic/153-attempt1.jpg]]

## KRAKEN

Default rider embedded in mantle side. Raised normalized saddle to (0,.50,0), supported by broad mantle crown clear of tentacles. All mutations re-ridden; three Mythic-size R6 checks passed. This is stylized mantle-roof riding rather than a conventional back saddle.

![[Attachments/Riding by Rarity 2026-10-17/Mythic/154-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.KRAKEN=Vector3.new(0,.50,0)

![[Attachments/Riding by Rarity 2026-10-17/Mythic/154-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Mythic/154-attempt1.jpg]]

## Lindworm

Original seat embedded at neck base. Rear point (0,-.12,.06) uses raised body hump, clearing neck and horns. All mutations re-ridden; three Mythic-size R6 cases passed. Borderline presentation: low serpentine hump saddle should receive user art review; unlike HYDRA trial it has visible raised support.

![[Attachments/Riding by Rarity 2026-10-17/Mythic/155-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Lindworm=Vector3.new(0,-.12,.06)

![[Attachments/Riding by Rarity 2026-10-17/Mythic/155-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Mythic/155-attempt1.jpg]]
