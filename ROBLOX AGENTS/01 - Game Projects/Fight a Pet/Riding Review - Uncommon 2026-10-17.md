---
type: verification
scope: project
project: "Fight a Pet"
status: reviewed
date: 2026-10-17
---

# Riding review — Uncommon — 2026-10-17

12/56 Uncommon species (36 Normal/Gold/Diamond variants) reviewed: 10 keepers, 2 design exclusion recommendations, 0 mesh repair blockers. Overall 31/164 species reviewed. Goal remains active.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Current audit is an isolated Play session with temporary RideAuditServer/Client and normal startup disabled. Restore startup and remove fixtures when stopping. Four Common saddle changes were already saved to Edit Studio and the separate build; those also passed 12 R6 re-rides. No new Uncommon production saddle was accepted at this checkpoint.

| Species | Assessment |
| --- | --- |
| Aardvark | Keep |
| Akita | Keep |
| Anglerfish | Keep |
| Anteater | Keep â€” body proportion caution |
| Badger | Keep |
| Bat | Recommend excluding from riding |
| BichonFrise | Keep |
| Binturong | Keep â€” body proportion caution |
| Blobfish | Keep |
| Boxfish | Keep |
| Butterflyfish | Recommend excluding from riding |
| Caracal | Keep |

## Aardvark

Existing raised saddle still supports the rider on the rear back at 2x; snout, ears and moving legs remain clear in all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/020-walk.jpg]]

## Akita

Broad central back supports a clean forward seated pose; curled tail does not intersect the rider across mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/021-walk.jpg]]

## Anglerfish

Rounded broad body has a clear top seat and no obstructing dorsal fin at the rider. Light lure projects forward away from torso. All three mutations retain readable support and silhouette.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/022-walk.jpg]]

## Anteater

Rider is supported near the shoulders with no obvious floating gap or deep torso burial. Long snout and tail make the torso small at the required 2x longest-dimension fit; this is a stylistic proportion caveat rather than a proven broken model.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/023-walk.jpg]]

## Badger

Broad low back supports the rider; head, limbs and tail remain readable across all three mutations. No severe clipping seen.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/024-walk.jpg]]

## Bat

Current upright, folded-wing model puts the seated rider on its head. Lower/rear trial (0,.02,.28) pushes legs into the head/torso rather than providing a horizontal back seat; reverse view confirms the upright carry silhouette. Needs a proper flight/riding body pose, piggyback pose or replacement. Do not treat procedural bone motion alone as approval.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/025-walk.jpg]]

Correction/retry: Trial rejected; existing production Bat offset (0,.24,.12) restored live. No asset deletion or hatch changes.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/025-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/025-attempt1-reverse.jpg]]

## BichonFrise

Supported central seat and clear forward rider silhouette across all mutations; tail stays behind the rider.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/026-walk.jpg]]

## Binturong

Long tail reduces torso size at the 2x longest-dimension fit, but pelvis remains supported on the back without major clipping. Keep with a proportion-polish note.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/027-walk.jpg]]

## Blobfish

Broad domed body supports the rider cleanly across all mutations. Existing height override avoids burying the rider; no obstructing dorsal fin at the saddle.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/028-walk.jpg]]

## Boxfish

Broad flat cuboid top gives a clean supported seat. Fins project away from rider; all mutations remain readable without spine clipping.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/029-walk.jpg]]

## Butterflyfish

Overhead view confirms a very thin sail-shaped body. Original seat balances on its narrow upper rim; lowering the point to (0,.24,.05) embeds the rider's legs in the tall body/fin rather than creating a clear saddle. Recommend collection/garden use or a redesigned broad saddle/body.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/030-walk.jpg]]

Correction/retry: Lower saddle trial rejected; existing production offset (0,.46,-.05) restored. No asset deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/030-overhead-verified.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/030-attempt1.jpg]]

## Caracal

Supported back seat, clear head/ears and tail, consistent forward posture across all three mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/031-walk.jpg]]


## Follow-up checkpoint

38/56 Uncommon species (114 Normal/Gold/Diamond variants) reviewed: 32 keepers, 6 design exclusion recommendations, 0 mesh repair blockers. Overall 57/164 species reviewed. Goal remains active.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Current audit is an isolated Play session with temporary RideAuditServer/Client and normal startup disabled. Restore startup and remove fixtures when stopping. Accepted fixes below are saved on disk and tested through live re-rides; later changes may await the next Edit-source/build flush. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| Aardvark | Keep |
| Akita | Keep |
| Anglerfish | Keep |
| Anteater | Keep â€” body proportion caution |
| Badger | Keep |
| Bat | Recommend excluding from riding |
| BichonFrise | Keep |
| Binturong | Keep â€” body proportion caution |
| Blobfish | Keep |
| Boxfish | Keep |
| Butterflyfish | Recommend excluding from riding |
| Caracal | Keep |
| Cavalier King Charles Spaniel | Keep |
| ChowChow | Keep after fix |
| CoralGoby | Keep |
| Crab | Keep â€” sideways orientation note |
| Cuttlefish | Keep after fix |
| Dingo | Keep |
| DumboOctopus | Keep after fix |
| Fossa | Keep â€” body proportion caution |
| GiantIsopod | Keep |
| Great Dane | Keep |
| HoneyBadger | Keep |
| Jackal | Keep |
| Jackalope | Keep |
| Jellyfish | Keep after fix |
| Koala | Keep after fix |
| Kookaburra | Keep after fix |
| LeafySeaDragon | Recommend excluding from riding |
| Lionfish | Recommend excluding from riding |
| Lizard | Keep |
| Llama | Keep |
| Maltese | Keep |
| Mandarinfish | Keep â€” fin clearance note |
| MantisShrimp | Keep after fix |
| Moorish idol | Recommend excluding from riding |
| Nautilus | Keep after fix |
| Owl | Recommend excluding from riding |

## Aardvark

Existing raised saddle still supports the rider on the rear back at 2x; snout, ears and moving legs remain clear in all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/020-walk.jpg]]

## Akita

Broad central back supports a clean forward seated pose; curled tail does not intersect the rider across mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/021-walk.jpg]]

## Anglerfish

Rounded broad body has a clear top seat and no obstructing dorsal fin at the rider. Light lure projects forward away from torso. All three mutations retain readable support and silhouette.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/022-walk.jpg]]

## Anteater

Rider is supported near the shoulders with no obvious floating gap or deep torso burial. Long snout and tail make the torso small at the required 2x longest-dimension fit; this is a stylistic proportion caveat rather than a proven broken model.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/023-walk.jpg]]

## Badger

Broad low back supports the rider; head, limbs and tail remain readable across all three mutations. No severe clipping seen.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/024-walk.jpg]]

## Bat

Current upright, folded-wing model puts the seated rider on its head. Lower/rear trial (0,.02,.28) pushes legs into the head/torso rather than providing a horizontal back seat; reverse view confirms the upright carry silhouette. Needs a proper flight/riding body pose, piggyback pose or replacement. Do not treat procedural bone motion alone as approval.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/025-walk.jpg]]

Correction/retry: Trial rejected; existing production Bat offset (0,.24,.12) restored live. No asset deletion or hatch changes.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/025-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/025-attempt1-reverse.jpg]]

## BichonFrise

Supported central seat and clear forward rider silhouette across all mutations; tail stays behind the rider.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/026-walk.jpg]]

## Binturong

Long tail reduces torso size at the 2x longest-dimension fit, but pelvis remains supported on the back without major clipping. Keep with a proportion-polish note.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/027-walk.jpg]]

## Blobfish

Broad domed body supports the rider cleanly across all mutations. Existing height override avoids burying the rider; no obstructing dorsal fin at the saddle.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/028-walk.jpg]]

## Boxfish

Broad flat cuboid top gives a clean supported seat. Fins project away from rider; all mutations remain readable without spine clipping.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/029-walk.jpg]]

## Butterflyfish

Overhead view confirms a very thin sail-shaped body. Original seat balances on its narrow upper rim; lowering the point to (0,.24,.05) embeds the rider's legs in the tall body/fin rather than creating a clear saddle. Recommend collection/garden use or a redesigned broad saddle/body.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/030-walk.jpg]]

Correction/retry: Lower saddle trial rejected; existing production offset (0,.46,-.05) restored. No asset deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/030-overhead-verified.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/030-attempt1.jpg]]

## Caracal

Supported back seat, clear head/ears and tail, consistent forward posture across all three mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/031-walk.jpg]]

## Cavalier King Charles Spaniel

Clear supported central back seat across all variants; hanging ears and raised tail do not obstruct the rider.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/032-walk.jpg]]

## ChowChow

Original saddle sank the hips/lower torso into the thick back. Raised and centered at normalized (0,.25,.02); all three mutations re-ridden with a clear waist above the back. R6 corrected-seat constraint/scale checks also pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/033-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.ChowChow=Vector3.new(0,.25,.02)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/033-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/033-attempt1.jpg]]

## CoralGoby

Elongated body provides a supported seat ahead of the dorsal fin; fin is behind, rather than under, the seated pelvis. Rider remains readable across mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/034-walk.jpg]]

## Crab

Broad shell supports the rider cleanly across mutations. The crab's body faces sideways relative to rider travel, matching a stylized sideways-crab silhouette; flag this for a forward-facing design preference rather than calling it a broken mesh.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/035-walk.jpg]]

## Cuttlefish

Original mantle seat partly buried the waist. Raised to normalized (0,.48,.20), keeping the rider above the mantle crest with clear support. All three mutations re-ridden; targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/036-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Cuttlefish=Vector3.new(0,.48,.20)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/036-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/036-attempt1.jpg]]

## Dingo

Clear supported back seat, forward rider posture and readable head/legs/tail across all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/037-walk.jpg]]

## DumboOctopus

Mesh loaded after typed preloading, revealing the original rider buried inside the mantle. Raised the saddle to normalized (0,.46,.05); rider now sits on the broad mantle dome, with ears/tentacles clear. All mutations re-ridden and targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/038-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.DumboOctopus=Vector3.new(0,.46,.05)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/038-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/038-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/038-preload-before-walk.jpg]]

## Fossa

Typed preload resolved invisibility. Fresh mutation views show a supported back seat. Long tail leaves a smaller torso at 2x; retain with proportion note.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/039-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/039-preload-before-walk.jpg]]

## GiantIsopod

Broad segmented shell provides a supported seat in all mutations. Head and many legs remain readable; no severe saddle obstruction is visible.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/040-walk.jpg]]

## Great Dane

Typed preload resolved invisibility. All three variants have clear tall-leg anatomy and a supported central rider seat.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/041-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/041-preload-before-walk.jpg]]

## HoneyBadger

Typed instance preload resolved gray/missing materials. Fresh views show distinct Normal/Gold/Diamond appearance and supported back contact.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/042-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/042-preload-before-walk.jpg]]

## Jackal

Typed preload resolved invisibility. Fresh all-mutation views show clear supported forward rider posture and leg/tail silhouette.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/043-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/043-preload-before-walk.jpg]]

## Jackalope

Back supports the rider behind the antlers and ears across all mutations. Rendered correctly without fixture preloading after the production mesh warmup update.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/044-walk.jpg]]

## Jellyfish

Original saddle buried rider inside the bell. Raised to normalized (0,.5,0); wide bell roof now supports rider cleanly in all mutations. Fresh cold-mesh production warmup probe and nine animation regressions pass; targeted R6 corrected-seat checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/045-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Jellyfish=Vector3.new(0,.5,0)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/045-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/045-attempt1.jpg]]

## Koala

Default rider was obscured/embedded behind the head. Rear saddle at normalized (0,-.03,.28) sits on the broad rump/back ledge; side and reverse trials verify visible support. All mutations re-ridden and targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/046-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Koala=Vector3.new(0,-.03,.28)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/046-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/046-attempt1-reverse.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/046-attempt2.jpg]]

## Kookaburra

Default point floated rider over the head/back. Lowered to normalized (0,.14,.08); rider is now supported behind the neck with wings clear. All mutations re-ridden and targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/047-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Kookaburra=Vector3.new(0,.14,.08)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/047-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/047-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/047-attempt2.jpg]]

## LeafySeaDragon

Thin curved spine and leaf-like appendages dominate the model. Original seat perches among the appendages; lower centered trial (0,.16,.08) still puts branches through rider torso/legs without a broad support surface. Overhead confirms the thin body. Recommend collection/garden use or a redesigned saddle/body.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/048-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored to the same normalized position live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/048-overhead.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/048-attempt1.jpg]]

## Lionfish

Dorsal spines occupy the saddle region and overlap the rider. Forward/lower trial (0,.20,-.20) avoids some spines by placing rider over the head, with remaining spines beside/through the seated silhouette. Overhead confirms there is no clear broad back seat at 2x. Recommend collection/garden use or a raised physical saddle/mesh redesign.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/049-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or asset deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/049-overhead.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/049-attempt1.jpg]]

## Lizard

Broad back between head and raised tail supports rider; limbs and tail remain readable across mutations. No severe clipping/floating seen.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/050-walk.jpg]]

## Llama

Broad horizontal back behind long neck gives clear supported seating in all mutations; neck does not intersect rider.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/051-walk.jpg]]

## Maltese

Broad fluffy back supports the rider with clear waist and forward pose across all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/052-walk.jpg]]

## Mandarinfish

Primary and overhead views show rider seated in the body region between the dorsal fins. No severe torso/leg penetration is apparent at the reviewed pose; preserve this gap if a future saddle or avatar pose changes.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/053-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/053-overhead.jpg]]

## MantisShrimp

Default saddle floated above the carapace. Lowered to normalized (0,.17,.16) so rider rests on back plates, clear of eye stalks and limbs. All mutations re-ridden; targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/054-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.MantisShrimp=Vector3.new(0,.17,.16)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/054-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/054-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/054-attempt2.jpg]]

## Moorish idol

Very thin tall body and long dorsal banner occupy the saddle line. Original placement balances on the upper rim; forward/lower trial (0,.20,-.15) shifts rider to the head with banner beside/through the seated silhouette. Recommend a broader saddle/body redesign for riding.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/055-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/055-attempt1.jpg]]

## Nautilus

Original animal faced opposite the rider and seat was near the shell/head join. Applied a mount-only visual half-turn and centered seat on shell at normalized (0,.5,.24). All mutations re-ridden with animal and rider facing the same travel direction; R6 scale/attachment/flip checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/056-walk.jpg]]

Correction/retry: MountConfig.ReverseFacingSpecies.Nautilus=true; MountConfig.SeatOverrides.Nautilus=Vector3.new(0,.5,.24); MountManager rotates only the visual model by 180 degrees before building the fixed rider/physics root.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/056-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/056-attempt1.jpg]]

## Owl

Current upright folded-wing model perches rider on the head. Lower/rear trial (0,.12,.28) buries rider against the vertical head/body with no clear horizontal back seat; reverse view confirms. Needs a flight-body/carry pose or replacement rather than a height tweak.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/057-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/057-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/057-attempt1-reverse.jpg]]


## Follow-up checkpoint

56/56 Uncommon species (168 Normal/Gold/Diamond variants) reviewed: 46 keepers, 10 design exclusion recommendations, 0 mesh repair blockers. Overall 75/164 species reviewed. Goal remains active.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Current audit is an isolated Play session with temporary RideAuditServer/Client and normal startup disabled. Restore startup and remove fixtures when stopping. Accepted fixes below are saved on disk and tested through live re-rides; later changes may await the next Edit-source/build flush. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| Aardvark | Keep |
| Akita | Keep |
| Anglerfish | Keep |
| Anteater | Keep â€” body proportion caution |
| Badger | Keep |
| Bat | Recommend excluding from riding |
| BichonFrise | Keep |
| Binturong | Keep â€” body proportion caution |
| Blobfish | Keep |
| Boxfish | Keep |
| Butterflyfish | Recommend excluding from riding |
| Caracal | Keep |
| Cavalier King Charles Spaniel | Keep |
| ChowChow | Keep after fix |
| CoralGoby | Keep |
| Crab | Keep â€” sideways orientation note |
| Cuttlefish | Keep after fix |
| Dingo | Keep |
| DumboOctopus | Keep after fix |
| Fossa | Keep â€” body proportion caution |
| GiantIsopod | Keep |
| Great Dane | Keep |
| HoneyBadger | Keep |
| Jackal | Keep |
| Jackalope | Keep |
| Jellyfish | Keep after fix |
| Koala | Keep after fix |
| Kookaburra | Keep after fix |
| LeafySeaDragon | Recommend excluding from riding |
| Lionfish | Recommend excluding from riding |
| Lizard | Keep |
| Llama | Keep |
| Maltese | Keep |
| Mandarinfish | Keep â€” fin clearance note |
| MantisShrimp | Keep after fix |
| Moorish idol | Recommend excluding from riding |
| Nautilus | Keep after fix |
| Owl | Recommend excluding from riding |
| Papillon | Keep |
| Parrot | Keep after fix |
| Regal | Recommend excluding from riding |
| Seahorse | Recommend excluding from riding |
| Surgeonfish | Keep |
| Tanuki | Recommend excluding from riding |
| Turtle | Keep |
| Wrasse | Keep |
| archerfish | Keep |
| barracuda | Keep |
| cowfish | Keep |
| hawkfish | Keep |
| pufferfish | Keep after fix |
| sailfish | Recommend excluding from riding |
| stingray | Keep |
| trumpet | Keep |
| tuna | Keep |
| wobbegong | Keep |

## Aardvark

Existing raised saddle still supports the rider on the rear back at 2x; snout, ears and moving legs remain clear in all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/020-walk.jpg]]

## Akita

Broad central back supports a clean forward seated pose; curled tail does not intersect the rider across mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/021-walk.jpg]]

## Anglerfish

Rounded broad body has a clear top seat and no obstructing dorsal fin at the rider. Light lure projects forward away from torso. All three mutations retain readable support and silhouette.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/022-walk.jpg]]

## Anteater

Rider is supported near the shoulders with no obvious floating gap or deep torso burial. Long snout and tail make the torso small at the required 2x longest-dimension fit; this is a stylistic proportion caveat rather than a proven broken model.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/023-walk.jpg]]

## Badger

Broad low back supports the rider; head, limbs and tail remain readable across all three mutations. No severe clipping seen.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/024-walk.jpg]]

## Bat

Current upright, folded-wing model puts the seated rider on its head. Lower/rear trial (0,.02,.28) pushes legs into the head/torso rather than providing a horizontal back seat; reverse view confirms the upright carry silhouette. Needs a proper flight/riding body pose, piggyback pose or replacement. Do not treat procedural bone motion alone as approval.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/025-walk.jpg]]

Correction/retry: Trial rejected; existing production Bat offset (0,.24,.12) restored live. No asset deletion or hatch changes.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/025-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/025-attempt1-reverse.jpg]]

## BichonFrise

Supported central seat and clear forward rider silhouette across all mutations; tail stays behind the rider.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/026-walk.jpg]]

## Binturong

Long tail reduces torso size at the 2x longest-dimension fit, but pelvis remains supported on the back without major clipping. Keep with a proportion-polish note.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/027-walk.jpg]]

## Blobfish

Broad domed body supports the rider cleanly across all mutations. Existing height override avoids burying the rider; no obstructing dorsal fin at the saddle.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/028-walk.jpg]]

## Boxfish

Broad flat cuboid top gives a clean supported seat. Fins project away from rider; all mutations remain readable without spine clipping.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/029-walk.jpg]]

## Butterflyfish

Overhead view confirms a very thin sail-shaped body. Original seat balances on its narrow upper rim; lowering the point to (0,.24,.05) embeds the rider's legs in the tall body/fin rather than creating a clear saddle. Recommend collection/garden use or a redesigned broad saddle/body.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/030-walk.jpg]]

Correction/retry: Lower saddle trial rejected; existing production offset (0,.46,-.05) restored. No asset deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/030-overhead-verified.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/030-attempt1.jpg]]

## Caracal

Supported back seat, clear head/ears and tail, consistent forward posture across all three mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/031-walk.jpg]]

## Cavalier King Charles Spaniel

Clear supported central back seat across all variants; hanging ears and raised tail do not obstruct the rider.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/032-walk.jpg]]

## ChowChow

Original saddle sank the hips/lower torso into the thick back. Raised and centered at normalized (0,.25,.02); all three mutations re-ridden with a clear waist above the back. R6 corrected-seat constraint/scale checks also pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/033-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.ChowChow=Vector3.new(0,.25,.02)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/033-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/033-attempt1.jpg]]

## CoralGoby

Elongated body provides a supported seat ahead of the dorsal fin; fin is behind, rather than under, the seated pelvis. Rider remains readable across mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/034-walk.jpg]]

## Crab

Broad shell supports the rider cleanly across mutations. The crab's body faces sideways relative to rider travel, matching a stylized sideways-crab silhouette; flag this for a forward-facing design preference rather than calling it a broken mesh.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/035-walk.jpg]]

## Cuttlefish

Original mantle seat partly buried the waist. Raised to normalized (0,.48,.20), keeping the rider above the mantle crest with clear support. All three mutations re-ridden; targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/036-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Cuttlefish=Vector3.new(0,.48,.20)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/036-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/036-attempt1.jpg]]

## Dingo

Clear supported back seat, forward rider posture and readable head/legs/tail across all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/037-walk.jpg]]

## DumboOctopus

Mesh loaded after typed preloading, revealing the original rider buried inside the mantle. Raised the saddle to normalized (0,.46,.05); rider now sits on the broad mantle dome, with ears/tentacles clear. All mutations re-ridden and targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/038-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.DumboOctopus=Vector3.new(0,.46,.05)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/038-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/038-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/038-preload-before-walk.jpg]]

## Fossa

Typed preload resolved invisibility. Fresh mutation views show a supported back seat. Long tail leaves a smaller torso at 2x; retain with proportion note.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/039-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/039-preload-before-walk.jpg]]

## GiantIsopod

Broad segmented shell provides a supported seat in all mutations. Head and many legs remain readable; no severe saddle obstruction is visible.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/040-walk.jpg]]

## Great Dane

Typed preload resolved invisibility. All three variants have clear tall-leg anatomy and a supported central rider seat.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/041-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/041-preload-before-walk.jpg]]

## HoneyBadger

Typed instance preload resolved gray/missing materials. Fresh views show distinct Normal/Gold/Diamond appearance and supported back contact.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/042-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/042-preload-before-walk.jpg]]

## Jackal

Typed preload resolved invisibility. Fresh all-mutation views show clear supported forward rider posture and leg/tail silhouette.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/043-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/043-preload-before-walk.jpg]]

## Jackalope

Back supports the rider behind the antlers and ears across all mutations. Rendered correctly without fixture preloading after the production mesh warmup update.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/044-walk.jpg]]

## Jellyfish

Original saddle buried rider inside the bell. Raised to normalized (0,.5,0); wide bell roof now supports rider cleanly in all mutations. Fresh cold-mesh production warmup probe and nine animation regressions pass; targeted R6 corrected-seat checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/045-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Jellyfish=Vector3.new(0,.5,0)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/045-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/045-attempt1.jpg]]

## Koala

Default rider was obscured/embedded behind the head. Rear saddle at normalized (0,-.03,.28) sits on the broad rump/back ledge; side and reverse trials verify visible support. All mutations re-ridden and targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/046-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Koala=Vector3.new(0,-.03,.28)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/046-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/046-attempt1-reverse.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/046-attempt2.jpg]]

## Kookaburra

Default point floated rider over the head/back. Lowered to normalized (0,.14,.08); rider is now supported behind the neck with wings clear. All mutations re-ridden and targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/047-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Kookaburra=Vector3.new(0,.14,.08)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/047-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/047-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/047-attempt2.jpg]]

## LeafySeaDragon

Thin curved spine and leaf-like appendages dominate the model. Original seat perches among the appendages; lower centered trial (0,.16,.08) still puts branches through rider torso/legs without a broad support surface. Overhead confirms the thin body. Recommend collection/garden use or a redesigned saddle/body.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/048-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored to the same normalized position live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/048-overhead.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/048-attempt1.jpg]]

## Lionfish

Dorsal spines occupy the saddle region and overlap the rider. Forward/lower trial (0,.20,-.20) avoids some spines by placing rider over the head, with remaining spines beside/through the seated silhouette. Overhead confirms there is no clear broad back seat at 2x. Recommend collection/garden use or a raised physical saddle/mesh redesign.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/049-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or asset deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/049-overhead.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/049-attempt1.jpg]]

## Lizard

Broad back between head and raised tail supports rider; limbs and tail remain readable across mutations. No severe clipping/floating seen.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/050-walk.jpg]]

## Llama

Broad horizontal back behind long neck gives clear supported seating in all mutations; neck does not intersect rider.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/051-walk.jpg]]

## Maltese

Broad fluffy back supports the rider with clear waist and forward pose across all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/052-walk.jpg]]

## Mandarinfish

Primary and overhead views show rider seated in the body region between the dorsal fins. No severe torso/leg penetration is apparent at the reviewed pose; preserve this gap if a future saddle or avatar pose changes.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/053-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/053-overhead.jpg]]

## MantisShrimp

Default saddle floated above the carapace. Lowered to normalized (0,.17,.16) so rider rests on back plates, clear of eye stalks and limbs. All mutations re-ridden; targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/054-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.MantisShrimp=Vector3.new(0,.17,.16)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/054-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/054-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/054-attempt2.jpg]]

## Moorish idol

Very thin tall body and long dorsal banner occupy the saddle line. Original placement balances on the upper rim; forward/lower trial (0,.20,-.15) shifts rider to the head with banner beside/through the seated silhouette. Recommend a broader saddle/body redesign for riding.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/055-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/055-attempt1.jpg]]

## Nautilus

Original animal faced opposite the rider and seat was near the shell/head join. Applied a mount-only visual half-turn and centered seat on shell at normalized (0,.5,.24). All mutations re-ridden with animal and rider facing the same travel direction; R6 scale/attachment/flip checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/056-walk.jpg]]

Correction/retry: MountConfig.ReverseFacingSpecies.Nautilus=true; MountConfig.SeatOverrides.Nautilus=Vector3.new(0,.5,.24); MountManager rotates only the visual model by 180 degrees before building the fixed rider/physics root.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/056-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/056-attempt1.jpg]]

## Owl

Current upright folded-wing model perches rider on the head. Lower/rear trial (0,.12,.28) buries rider against the vertical head/body with no clear horizontal back seat; reverse view confirms. Needs a flight-body/carry pose or replacement rather than a height tweak.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/057-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/057-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/057-attempt1-reverse.jpg]]

## Papillon

Broad central back supports rider between ears and curled tail; clean all-mutation silhouette.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/058-walk.jpg]]

## Parrot

Original attachment put rider against the head/neck. Centered at normalized (0,0,.12), placing rider on back ahead of tail. All mutations re-ridden; R6 correction checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/059-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Parrot=Vector3.new(0,0,.12)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/059-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/059-attempt1.jpg]]

## Regal

Thin vertical body provides an upper rim rather than a broad saddle. Overhead confirms narrow carrying region; lower trial (0,.20,.10) buries waist/legs in the tall body/fin and obscures the rider. Recommend collection/garden use or a broader physical saddle/body redesign at 2x.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/060-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/060-overhead.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/060-attempt1.jpg]]

## Seahorse

Upright narrow silhouette leaves rider perched on forehead. Lower/rear trial (0,.10,.25) buries rider torso in the neck/body. Recommend collection/garden use or an explicit redesigned saddle and riding pose.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/061-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/061-attempt1.jpg]]

## Surgeonfish

Low oval body supports the rider ahead of the tail with no tall spine through the torso. All three mutation silhouettes remain readable; slim-body proportion is a style consideration.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/062-walk.jpg]]

## Tanuki

Upright straw-hat model embeds the default rider in the chest/head. Rear trial (0,.10,.30) floats behind the body; closer/lower (0,-.02,.15) still lacks a broad supporting saddle. Needs a carry pose or model redesign rather than a seat offset.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/063-walk.jpg]]

Correction/retry: Trials rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/063-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/063-attempt1-reverse.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/063-attempt2.jpg]]

## Turtle

Broad shell roof supports the saddle; rider clears the square head and leg movement in all three mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/064-walk.jpg]]

## Wrasse

Low rounded upper body supports rider; no tall dorsal spike crosses torso. Normal pattern and mutation silhouettes remain clear.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/065-walk.jpg]]

## archerfish

Rider sits ahead of the short rear dorsal fin, with torso clear and legs straddling the upper body. No tall banner or spike through the saddle.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/066-walk.jpg]]

## barracuda

Long thin body makes the rider visually large at 2x, but central seat has contact and clears the small rear fins. Keep with proportion caution.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/067-walk.jpg]]

## cowfish

Broad box-shaped upper body supports rider between front horns and rear fin spikes; no torso obstruction in any mutation.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/068-walk.jpg]]

## hawkfish

Central saddle lies in the gap between raised head and rear dorsal fin; rider torso remains visible across all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/069-walk.jpg]]

## pufferfish

Default saddle buried rider waist/legs in the inflated sphere. Raised normalized seat to (0,.5,0), exposing torso and legs above the crown. Sphere provides support; visible spikes remain a stylized comfort consideration. All mutations re-ridden and three R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/070-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.pufferfish=Vector3.new(0,.5,0)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/070-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/070-attempt1.jpg]]

## sailfish

Default saddle perches rider on the narrow dorsal sail. Lower/front trial (0,.03,-.12) moves rider onto the tiny head/front body with sail immediately against the back; overhead confirms little carrying surface at 2x. Recommend a physical saddle/model redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/071-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/071-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/071-attempt1-overhead.jpg]]

## stingray

Wide flat body supports saddle ahead of tail with no dorsal obstacle. Rider remains clear and distinct in all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/072-walk.jpg]]

## trumpet

Very slender elongated body gives a broom-like silhouette at 2x. Saddle remains centered and clear of rear fins; keep with strong proportion/style caution rather than a technical exclusion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/073-walk.jpg]]

## tuna

Central back carries rider between front dorsal region and small rear finlets. Torso clears the fins; all three versions have a readable horizontal riding silhouette.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/074-walk.jpg]]

## wobbegong

Broad low central back supports rider ahead of rear dorsal fin and tail. Tail-length scaling makes the body relatively small at 2x; proportion caution only.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/075-walk.jpg]]


## Follow-up checkpoint

Final review checkpoint: 2026-10-18. Older sections below/above are historical; this checkpoint supersedes their counts and blockers.
56/56 Uncommon species (168 Normal/Gold/Diamond variants) reviewed: 46 keepers, 10 design exclusion recommendations, 0 mesh repair blockers. Overall 164/164 species reviewed. Rarity review finished; see the final all-rarity summary for scope and presentation caveats.

Evidence is genuine Studio capture of animated walking poses held in position after real movement sampling. Effects are muted in the primary walking pictures. JSON records capture idle/walk/stopped movement, bone changes, attachment error and actual client rider-clip playback. Server track Length=0 is not used as evidence of client failure. Visual suitability is a separate design judgement; a numerical pass alone does not approve a pet.

Size remains the requested rarity multiplier. No asset removals, hatch-pool changes, save writes or publication. Rejected placement trials are recommendations, not accepted source changes. Accepted fixes state their exact config values below; other fixes/notes are historical context.

Final checkpoint: Studio Edit, temporary fixtures removed, normal server/client startup restored. Accepted fixes are saved in local sources, Studio Edit, package and separate build. Exact deployment state is recorded in RARITY_RIDE_AUDIT_STATUS.md. Typed MeshPart preloading resolved the earlier invisible/gray mesh observations; those are not corrupt-mesh verdicts.

| Species | Assessment |
| --- | --- |
| Aardvark | Keep |
| Akita | Keep |
| Anglerfish | Keep |
| Anteater | Keep â€” body proportion caution |
| Badger | Keep |
| Bat | Recommend excluding from riding |
| BichonFrise | Keep |
| Binturong | Keep â€” body proportion caution |
| Blobfish | Keep |
| Boxfish | Keep |
| Butterflyfish | Recommend excluding from riding |
| Caracal | Keep |
| Cavalier King Charles Spaniel | Keep |
| ChowChow | Keep after fix |
| CoralGoby | Keep |
| Crab | Keep â€” sideways orientation note |
| Cuttlefish | Keep after fix |
| Dingo | Keep |
| DumboOctopus | Keep after fix |
| Fossa | Keep â€” body proportion caution |
| GiantIsopod | Keep |
| Great Dane | Keep |
| HoneyBadger | Keep |
| Jackal | Keep |
| Jackalope | Keep |
| Jellyfish | Keep after fix |
| Koala | Keep after fix |
| Kookaburra | Keep after fix |
| LeafySeaDragon | Recommend excluding from riding |
| Lionfish | Recommend excluding from riding |
| Lizard | Keep |
| Llama | Keep |
| Maltese | Keep |
| Mandarinfish | Keep â€” fin clearance note |
| MantisShrimp | Keep after fix |
| Moorish idol | Recommend excluding from riding |
| Nautilus | Keep after fix |
| Owl | Recommend excluding from riding |
| Papillon | Keep |
| Parrot | Keep after fix |
| Regal | Recommend excluding from riding |
| Seahorse | Recommend excluding from riding |
| Surgeonfish | Keep |
| Tanuki | Recommend excluding from riding |
| Turtle | Keep |
| Wrasse | Keep |
| archerfish | Keep |
| barracuda | Keep |
| cowfish | Keep |
| hawkfish | Keep |
| pufferfish | Keep after fix |
| sailfish | Recommend excluding from riding |
| stingray | Keep |
| trumpet | Keep |
| tuna | Keep |
| wobbegong | Keep |

## Aardvark

Existing raised saddle still supports the rider on the rear back at 2x; snout, ears and moving legs remain clear in all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/020-walk.jpg]]

## Akita

Broad central back supports a clean forward seated pose; curled tail does not intersect the rider across mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/021-walk.jpg]]

## Anglerfish

Rounded broad body has a clear top seat and no obstructing dorsal fin at the rider. Light lure projects forward away from torso. All three mutations retain readable support and silhouette.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/022-walk.jpg]]

## Anteater

Rider is supported near the shoulders with no obvious floating gap or deep torso burial. Long snout and tail make the torso small at the required 2x longest-dimension fit; this is a stylistic proportion caveat rather than a proven broken model.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/023-walk.jpg]]

## Badger

Broad low back supports the rider; head, limbs and tail remain readable across all three mutations. No severe clipping seen.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/024-walk.jpg]]

## Bat

Current upright, folded-wing model puts the seated rider on its head. Lower/rear trial (0,.02,.28) pushes legs into the head/torso rather than providing a horizontal back seat; reverse view confirms the upright carry silhouette. Needs a proper flight/riding body pose, piggyback pose or replacement. Do not treat procedural bone motion alone as approval.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/025-walk.jpg]]

Correction/retry: Trial rejected; existing production Bat offset (0,.24,.12) restored live. No asset deletion or hatch changes.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/025-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/025-attempt1-reverse.jpg]]

## BichonFrise

Supported central seat and clear forward rider silhouette across all mutations; tail stays behind the rider.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/026-walk.jpg]]

## Binturong

Long tail reduces torso size at the 2x longest-dimension fit, but pelvis remains supported on the back without major clipping. Keep with a proportion-polish note.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/027-walk.jpg]]

## Blobfish

Broad domed body supports the rider cleanly across all mutations. Existing height override avoids burying the rider; no obstructing dorsal fin at the saddle.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/028-walk.jpg]]

## Boxfish

Broad flat cuboid top gives a clean supported seat. Fins project away from rider; all mutations remain readable without spine clipping.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/029-walk.jpg]]

## Butterflyfish

Overhead view confirms a very thin sail-shaped body. Original seat balances on its narrow upper rim; lowering the point to (0,.24,.05) embeds the rider's legs in the tall body/fin rather than creating a clear saddle. Recommend collection/garden use or a redesigned broad saddle/body.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/030-walk.jpg]]

Correction/retry: Lower saddle trial rejected; existing production offset (0,.46,-.05) restored. No asset deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/030-overhead-verified.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/030-attempt1.jpg]]

## Caracal

Supported back seat, clear head/ears and tail, consistent forward posture across all three mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/031-walk.jpg]]

## Cavalier King Charles Spaniel

Clear supported central back seat across all variants; hanging ears and raised tail do not obstruct the rider.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/032-walk.jpg]]

## ChowChow

Original saddle sank the hips/lower torso into the thick back. Raised and centered at normalized (0,.25,.02); all three mutations re-ridden with a clear waist above the back. R6 corrected-seat constraint/scale checks also pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/033-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.ChowChow=Vector3.new(0,.25,.02)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/033-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/033-attempt1.jpg]]

## CoralGoby

Elongated body provides a supported seat ahead of the dorsal fin; fin is behind, rather than under, the seated pelvis. Rider remains readable across mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/034-walk.jpg]]

## Crab

Broad shell supports the rider cleanly across mutations. The crab's body faces sideways relative to rider travel, matching a stylized sideways-crab silhouette; flag this for a forward-facing design preference rather than calling it a broken mesh.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/035-walk.jpg]]

## Cuttlefish

Original mantle seat partly buried the waist. Raised to normalized (0,.48,.20), keeping the rider above the mantle crest with clear support. All three mutations re-ridden; targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/036-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Cuttlefish=Vector3.new(0,.48,.20)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/036-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/036-attempt1.jpg]]

## Dingo

Clear supported back seat, forward rider posture and readable head/legs/tail across all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/037-walk.jpg]]

## DumboOctopus

Mesh loaded after typed preloading, revealing the original rider buried inside the mantle. Raised the saddle to normalized (0,.46,.05); rider now sits on the broad mantle dome, with ears/tentacles clear. All mutations re-ridden and targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/038-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.DumboOctopus=Vector3.new(0,.46,.05)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/038-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/038-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/038-preload-before-walk.jpg]]

## Fossa

Typed preload resolved invisibility. Fresh mutation views show a supported back seat. Long tail leaves a smaller torso at 2x; retain with proportion note.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/039-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/039-preload-before-walk.jpg]]

## GiantIsopod

Broad segmented shell provides a supported seat in all mutations. Head and many legs remain readable; no severe saddle obstruction is visible.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/040-walk.jpg]]

## Great Dane

Typed preload resolved invisibility. All three variants have clear tall-leg anatomy and a supported central rider seat.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/041-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/041-preload-before-walk.jpg]]

## HoneyBadger

Typed instance preload resolved gray/missing materials. Fresh views show distinct Normal/Gold/Diamond appearance and supported back contact.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/042-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/042-preload-before-walk.jpg]]

## Jackal

Typed preload resolved invisibility. Fresh all-mutation views show clear supported forward rider posture and leg/tail silhouette.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/043-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/043-preload-before-walk.jpg]]

## Jackalope

Back supports the rider behind the antlers and ears across all mutations. Rendered correctly without fixture preloading after the production mesh warmup update.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/044-walk.jpg]]

## Jellyfish

Original saddle buried rider inside the bell. Raised to normalized (0,.5,0); wide bell roof now supports rider cleanly in all mutations. Fresh cold-mesh production warmup probe and nine animation regressions pass; targeted R6 corrected-seat checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/045-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Jellyfish=Vector3.new(0,.5,0)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/045-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/045-attempt1.jpg]]

## Koala

Default rider was obscured/embedded behind the head. Rear saddle at normalized (0,-.03,.28) sits on the broad rump/back ledge; side and reverse trials verify visible support. All mutations re-ridden and targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/046-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Koala=Vector3.new(0,-.03,.28)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/046-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/046-attempt1-reverse.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/046-attempt2.jpg]]

## Kookaburra

Default point floated rider over the head/back. Lowered to normalized (0,.14,.08); rider is now supported behind the neck with wings clear. All mutations re-ridden and targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/047-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Kookaburra=Vector3.new(0,.14,.08)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/047-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/047-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/047-attempt2.jpg]]

## LeafySeaDragon

Thin curved spine and leaf-like appendages dominate the model. Original seat perches among the appendages; lower centered trial (0,.16,.08) still puts branches through rider torso/legs without a broad support surface. Overhead confirms the thin body. Recommend collection/garden use or a redesigned saddle/body.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/048-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored to the same normalized position live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/048-overhead.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/048-attempt1.jpg]]

## Lionfish

Dorsal spines occupy the saddle region and overlap the rider. Forward/lower trial (0,.20,-.20) avoids some spines by placing rider over the head, with remaining spines beside/through the seated silhouette. Overhead confirms there is no clear broad back seat at 2x. Recommend collection/garden use or a raised physical saddle/mesh redesign.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/049-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or asset deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/049-overhead.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/049-attempt1.jpg]]

## Lizard

Broad back between head and raised tail supports rider; limbs and tail remain readable across mutations. No severe clipping/floating seen.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/050-walk.jpg]]

## Llama

Broad horizontal back behind long neck gives clear supported seating in all mutations; neck does not intersect rider.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/051-walk.jpg]]

## Maltese

Broad fluffy back supports the rider with clear waist and forward pose across all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/052-walk.jpg]]

## Mandarinfish

Primary and overhead views show rider seated in the body region between the dorsal fins. No severe torso/leg penetration is apparent at the reviewed pose; preserve this gap if a future saddle or avatar pose changes.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/053-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/053-overhead.jpg]]

## MantisShrimp

Default saddle floated above the carapace. Lowered to normalized (0,.17,.16) so rider rests on back plates, clear of eye stalks and limbs. All mutations re-ridden; targeted R6 checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/054-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.MantisShrimp=Vector3.new(0,.17,.16)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/054-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/054-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/054-attempt2.jpg]]

## Moorish idol

Very thin tall body and long dorsal banner occupy the saddle line. Original placement balances on the upper rim; forward/lower trial (0,.20,-.15) shifts rider to the head with banner beside/through the seated silhouette. Recommend a broader saddle/body redesign for riding.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/055-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/055-attempt1.jpg]]

## Nautilus

Original animal faced opposite the rider and seat was near the shell/head join. Applied a mount-only visual half-turn and centered seat on shell at normalized (0,.5,.24). All mutations re-ridden with animal and rider facing the same travel direction; R6 scale/attachment/flip checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/056-walk.jpg]]

Correction/retry: MountConfig.ReverseFacingSpecies.Nautilus=true; MountConfig.SeatOverrides.Nautilus=Vector3.new(0,.5,.24); MountManager rotates only the visual model by 180 degrees before building the fixed rider/physics root.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/056-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/056-attempt1.jpg]]

## Owl

Current upright folded-wing model perches rider on the head. Lower/rear trial (0,.12,.28) buries rider against the vertical head/body with no clear horizontal back seat; reverse view confirms. Needs a flight-body/carry pose or replacement rather than a height tweak.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/057-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/057-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/057-attempt1-reverse.jpg]]

## Papillon

Broad central back supports rider between ears and curled tail; clean all-mutation silhouette.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/058-walk.jpg]]

## Parrot

Original attachment put rider against the head/neck. Centered at normalized (0,0,.12), placing rider on back ahead of tail. All mutations re-ridden; R6 correction checks pass.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/059-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.Parrot=Vector3.new(0,0,.12)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/059-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/059-attempt1.jpg]]

## Regal

Thin vertical body provides an upper rim rather than a broad saddle. Overhead confirms narrow carrying region; lower trial (0,.20,.10) buries waist/legs in the tall body/fin and obscures the rider. Recommend collection/garden use or a broader physical saddle/body redesign at 2x.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/060-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/060-overhead.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/060-attempt1.jpg]]

## Seahorse

Upright narrow silhouette leaves rider perched on forehead. Lower/rear trial (0,.10,.25) buries rider torso in the neck/body. Recommend collection/garden use or an explicit redesigned saddle and riding pose.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/061-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/061-attempt1.jpg]]

## Surgeonfish

Low oval body supports the rider ahead of the tail with no tall spine through the torso. All three mutation silhouettes remain readable; slim-body proportion is a style consideration.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/062-walk.jpg]]

## Tanuki

Upright straw-hat model embeds the default rider in the chest/head. Rear trial (0,.10,.30) floats behind the body; closer/lower (0,-.02,.15) still lacks a broad supporting saddle. Needs a carry pose or model redesign rather than a seat offset.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/063-walk.jpg]]

Correction/retry: Trials rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/063-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/063-attempt1-reverse.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/063-attempt2.jpg]]

## Turtle

Broad shell roof supports the saddle; rider clears the square head and leg movement in all three mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/064-walk.jpg]]

## Wrasse

Low rounded upper body supports rider; no tall dorsal spike crosses torso. Normal pattern and mutation silhouettes remain clear.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/065-walk.jpg]]

## archerfish

Rider sits ahead of the short rear dorsal fin, with torso clear and legs straddling the upper body. No tall banner or spike through the saddle.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/066-walk.jpg]]

## barracuda

Long thin body makes the rider visually large at 2x, but central seat has contact and clears the small rear fins. Keep with proportion caution.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/067-walk.jpg]]

## cowfish

Broad box-shaped upper body supports rider between front horns and rear fin spikes; no torso obstruction in any mutation.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/068-walk.jpg]]

## hawkfish

Central saddle lies in the gap between raised head and rear dorsal fin; rider torso remains visible across all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/069-walk.jpg]]

## pufferfish

Default saddle buried rider waist/legs in the inflated sphere. Raised normalized seat to (0,.5,0), exposing torso and legs above the crown. Sphere provides support; visible spikes remain a stylized comfort consideration. All mutations re-ridden and three R6 cases passed.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/070-walk.jpg]]

Correction/retry: MountConfig.SeatOverrides.pufferfish=Vector3.new(0,.5,0)

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/070-before-walk.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/070-attempt1.jpg]]

## sailfish

Default saddle perches rider on the narrow dorsal sail. Lower/front trial (0,.03,-.12) moves rider onto the tiny head/front body with sail immediately against the back; overhead confirms little carrying surface at 2x. Recommend a physical saddle/model redesign or collection/garden use.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/071-walk.jpg]]

Correction/retry: Trial rejected; original automatic point restored live. No production override or deletion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/071-attempt1.jpg]]

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/071-attempt1-overhead.jpg]]

## stingray

Wide flat body supports saddle ahead of tail with no dorsal obstacle. Rider remains clear and distinct in all mutations.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/072-walk.jpg]]

## trumpet

Very slender elongated body gives a broom-like silhouette at 2x. Saddle remains centered and clear of rear fins; keep with strong proportion/style caution rather than a technical exclusion.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/073-walk.jpg]]

## tuna

Central back carries rider between front dorsal region and small rear finlets. Torso clears the fins; all three versions have a readable horizontal riding silhouette.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/074-walk.jpg]]

## wobbegong

Broad low central back supports rider ahead of rear dorsal fin and tail. Tail-length scaling makes the body relatively small at 2x; proportion caution only.

![[Attachments/Riding by Rarity 2026-10-17/Uncommon/075-walk.jpg]]
