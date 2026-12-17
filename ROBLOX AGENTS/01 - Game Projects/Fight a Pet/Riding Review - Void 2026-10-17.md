---
type: verification
scope: project
project: "Fight a Pet"
status: reviewed
date: 2026-10-17
---

# Riding review — Void — 2026-10-17

Final review checkpoint: 2026-10-18. Older sections below/above are historical; this checkpoint supersedes their counts and blockers.
3/3 Void species (9 Normal/Gold/Diamond variants) reviewed: 0 keepers, 3 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Final checkpoint: Studio Edit, temporary fixtures removed, normal server/client startup restored. Accepted fixes are saved in local sources, Studio Edit, package and separate build. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| Dullahan | Recommend excluding from riding |
| GARGOYLE_BAT | Recommend excluding from riding |
| MOTHMAN | Recommend excluding from riding |

## Dullahan

Existing mounted armor/cape and scythe assembly crowds player saddle area. Default hides rider; rear/lower trial (0,.18,.15) leaves avatar awkwardly offset around existing assembly. Scythe-dominated 4x bounds also leave small horse core. Recommend a horse-only riding variant/remodeled saddle or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Void/160-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Void/160-attempt1.jpg]]

## GARGOYLE_BAT

Upright humanoid body lacks horizontal carrying back. Default rider embedded in chest; raised rear trial (0,.30,.20) hides rider among wing roots. Needs dedicated carry pose/model redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Void/161-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Void/161-attempt1.jpg]]

## MOTHMAN

Upright humanoid core and large folded wings lack horizontal carrying back. Raised rear trial (0,.30,.20) floats behind shoulders or hides rider in wings. Recommend dedicated carrying pose/model redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Void/162-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Void/162-attempt1.jpg]]
