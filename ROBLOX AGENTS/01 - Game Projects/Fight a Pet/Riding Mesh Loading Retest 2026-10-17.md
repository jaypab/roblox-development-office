---
type: verification
scope: project
project: "Fight a Pet"
status: verified-locally
date: 2026-10-17
---

# Riding mesh loading retest

Typed MeshPart preloading succeeded for all seven initially invisible/gray species. The earlier generic URL retry could request an inappropriate asset type; its failure was not sufficient to diagnose corrupt meshes. Rendered re-rides are the appearance evidence, backed by typed fetch success. The original failed pictures and notes remain history.

PetAnimator now requests each existing/late MeshPart asynchronously, clears per-instance tracking when streamed out, and keeps animation/movement independent of loading failures. Fresh Jellyfish mesh went from AssetFetchStatus.None to Success in all mutations with fixture preloading disabled. All nine late-bone/clip/profile/replacement/streaming regressions pass. Native imported pet clips remain unavailable in this session; procedural motion is the observed mode.

Pony and Quokka return to the keep group. DumboOctopus needed a real raised saddle after rendering; it was corrected to (0,.46,.05), re-ridden and checked on R6. The other species are retained. No replacement models or asset deletions were needed. Source preloader was saved to Edit Studio and separate build. Jellyfish saddle is a subsequent accepted live/source correction, awaiting the next Edit-source flush. The broad audit is still active and incomplete.

Official API reference checked 2026-10-17: https://create.roblox.com/docs/reference/engine/classes/ContentProvider . Diagnostic production-mesh-warmup-probe.json used an invalid Labrador target and is not acceptance evidence; production-mesh-warmup-jellyfish-probe.json is the valid cold-mesh probe.

## Pony

Keep. Typed MeshPart preloading resolved the earlier invisible render. Fresh all-mutation re-rides show a supported back seat and clear rider silhouette. Earlier mesh repair recommendation is withdrawn.

![[Attachments/Riding by Rarity 2026-10-17/MeshRetest/017-walk.jpg]]

## Quokka

Keep â€” body proportion caution. Typed MeshPart preloading resolved the earlier invisible render. All mutations now show a supported back seat, clear forward posture and unobstructed tail. Long tail reduces torso size at 2x but no severe clipping is visible. Earlier mesh repair recommendation is withdrawn.

![[Attachments/Riding by Rarity 2026-10-17/MeshRetest/018-walk.jpg]]

## DumboOctopus

Keep after fix. Mesh loaded after typed preloading, revealing the original rider buried inside the mantle. Raised the saddle to normalized (0,.46,.05); rider now sits on the broad mantle dome, with ears/tentacles clear. All mutations re-ridden and targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/MeshRetest/038-walk.jpg]]

## Fossa

Keep â€” body proportion caution. Typed preload resolved invisibility. Fresh mutation views show a supported back seat. Long tail leaves a smaller torso at 2x; retain with proportion note.

![[Attachments/Riding by Rarity 2026-10-17/MeshRetest/039-walk.jpg]]

## Great Dane

Keep. Typed preload resolved invisibility. All three variants have clear tall-leg anatomy and a supported central rider seat.

![[Attachments/Riding by Rarity 2026-10-17/MeshRetest/041-walk.jpg]]

## HoneyBadger

Keep. Typed instance preload resolved gray/missing materials. Fresh views show distinct Normal/Gold/Diamond appearance and supported back contact.

![[Attachments/Riding by Rarity 2026-10-17/MeshRetest/042-walk.jpg]]

## Jackal

Keep. Typed preload resolved invisibility. Fresh all-mutation views show clear supported forward rider posture and leg/tail silhouette.

![[Attachments/Riding by Rarity 2026-10-17/MeshRetest/043-walk.jpg]]
