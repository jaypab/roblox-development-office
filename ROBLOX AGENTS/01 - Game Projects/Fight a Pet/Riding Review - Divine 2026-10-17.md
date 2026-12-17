---
type: verification
scope: project
project: "Fight a Pet"
status: reviewed
date: 2026-10-17
---

# Riding review — Divine — 2026-10-17

Final review checkpoint: 2026-10-18. Older sections below/above are historical; this checkpoint supersedes their counts and blockers.
3/3 Divine species (9 Normal/Gold/Diamond variants) reviewed: 2 keepers, 1 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Final checkpoint: Studio Edit, temporary fixtures removed, normal server/client startup restored. Accepted fixes are saved in local sources, Studio Edit, package and separate build. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| CALADRIUS | Recommend excluding from riding |
| PEGASUS | Keep after fix |
| QILIN | Keep |

## CALADRIUS

Wing-dominated sizing leaves small upright carrying core. Raised trial (0,.14,-.08) remains among wing roots, with lower rider surrounded/occluded through flap cycle. Recommend body-proportion/carry-pose redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Divine/157-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Divine/157-attempt1.jpg]]

## PEGASUS

Rear saddle (0,.08,.16) uses actual horse back behind wing roots. Higher trials floated and were rejected. Side/reverse checked; all mutations re-ridden and three Divine-size R6 checks passed. Strong presentation caution: raised wings can substantially hide rider from side angles; user art review recommended.

![[Attachments/Riding by Rarity 2026-10-17/Divine/158-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.PEGASUS=Vector3.new(0,.08,.16)

![[Attachments/Riding by Rarity 2026-10-17/Divine/158-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Divine/158-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Divine/158-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Divine/158-attempt2-reverse.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Divine/158-attempt3.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Divine/158-attempt3-reverse.jpg]]

## QILIN

Quadruped back supports rider behind long neck and ahead of most dorsal ridge. Torso clear across mutations at 3.5x; back ridge proximity remains a presentation caution.

![[Attachments/Riding by Rarity 2026-10-17/Divine/159-walk.jpg]]
