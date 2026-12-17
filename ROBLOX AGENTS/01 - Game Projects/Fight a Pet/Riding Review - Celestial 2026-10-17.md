---
type: verification
scope: project
project: "Fight a Pet"
status: reviewed
date: 2026-10-17
---

# Riding review — Celestial — 2026-10-17

Final review checkpoint: 2026-10-18. Older sections below/above are historical; this checkpoint supersedes their counts and blockers.
2/2 Celestial species (6 Normal/Gold/Diamond variants) reviewed: 2 keepers, 0 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Final checkpoint: Studio Edit, temporary fixtures removed, normal server/client startup restored. Accepted fixes are saved in local sources, Studio Edit, package and separate build. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| CLASSICDRAGON | Keep after fix |
| WYVERN | Keep after fix |

## CLASSICDRAGON

Original saddle hid rider at wing roots. Forward-neck saddle (0,.12,-.18) uses broad neck base ahead of roots; high and rear trials rejected for float/poor contact. All mutations re-ridden and three Celestial-size R6 checks passed. Strong presentation caveat: large wings still hide rider from some side angles; art/wing-pose review recommended.

![[Attachments/Riding by Rarity 2026-10-17/Celestial/163-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.CLASSICDRAGON=Vector3.new(0,.12,-.18)

![[Attachments/Riding by Rarity 2026-10-17/Celestial/163-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Celestial/163-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Celestial/163-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Celestial/163-attempt3.jpg]]

## WYVERN

Forward-neck saddle (0,.12,-.18) improves support ahead of wing roots. Higher/rear trials rejected for float or poor back contact. Side/reverse checked; all mutations re-ridden and three Celestial-size R6 checks passed. Strong presentation caveat: wings still occlude rider from some side angles; art/wing-pose review recommended.

![[Attachments/Riding by Rarity 2026-10-17/Celestial/164-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.WYVERN=Vector3.new(0,.12,-.18)

![[Attachments/Riding by Rarity 2026-10-17/Celestial/164-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Celestial/164-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Celestial/164-attempt1-reverse.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Celestial/164-attempt2.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Celestial/164-attempt3.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Celestial/164-attempt3-reverse.jpg]]
