---
type: source-analysis
scope: project
project: Annoy Your Mother
status: draft
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# Visual References and Concepts

## Confirmed user direction
The user supplied five images, requested at least five house/map visuals and Orange Cat, Black Cat, Normal Mom and Monster Mom visuals, specified map voting and provided local UI/icon sources. These are game-specific reference directions, not permission to import other games' mechanics or execute bundled scripts.

## REF-004 Lobby

User selected an indoor circular walkable hub with a large central space, skylight/dome and perimeter destinations. Exact stations, paid offers, infinite lives and product labels visible in the screenshot are not requirements.

![[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Lobby houses voting HUD/REF-004.png]]

## REF-005 House exterior

User selected an ornate pale Victorian house reference: steep roof, decorative trim, porches and bay windows. No exact footprint or build scale can be derived from a single exterior image.

![[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Lobby houses voting HUD/REF-005.png]]

## REF-006 House interior

User selected warm old-fashioned domestic interiors: patterned wallpaper, wood floor, sofas, fireplace, bookcases and connected rooms. This still is not a verified floor plan.

![[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Lobby houses voting HUD/REF-006.png]]

## REF-007 Map voting

User requested map choosing/voting with thumbnail cards, map names, visible vote counts and selected-state feedback, using this screenshot as reference. Candidate count, countdown, changing votes, tie-breaking and eligibility remain TBD.

![[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Lobby houses voting HUD/REF-007.png]]

## REF-008 Gameplay HUD

User selected a minimal edge-based gameplay HUD rather than large central simulator panels. Visible controls/noise/status displays guide visual placement. Flashlight, slide, first-person camera, BPM/heartbeat rules and push/banana equipment are not approved by association.

![[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Lobby houses voting HUD/REF-008.png]]

## Generated concepts for review
Built-in image_gen produced five house sheets, each with exterior/interior views, plus four character sheets with multiple views and facial reference. All nine images visually reviewed. PNG integrity verified. Palette, house names, character clothing/body details and exact geometry are proposals, not approved final assets. Concepts are not playable maps, rigged models or performance-tested content.

| Concept | File | Status |
| --- | --- | --- |
| Lavender Victorian | [[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/house-01-lavender-victorian.png]] | Proposed visual concept; user review pending |
| Sunflower Farmhouse | [[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/house-02-sunflower-farmhouse.png]] | Proposed visual concept; user review pending |
| Brick Townhouse | [[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/house-03-brick-townhouse.png]] | Proposed visual concept; user review pending |
| Seaside Villa | [[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/house-04-seaside-villa.png]] | Proposed visual concept; user review pending |
| Woodland Chalet | [[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/house-05-woodland-chalet.png]] | Proposed visual concept; user review pending |
| Orange Cat | [[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/character-01-orange-cat.png]] | Proposed visual concept; user review pending |
| Black Cat | [[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/character-02-black-cat.png]] | Proposed visual concept; user review pending |
| Normal Mom | [[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/character-03-normal-mom.png]] | Proposed visual concept; user review pending |
| Monster Mom | [[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/character-04-monster-mom.png]] | Proposed visual concept; user review pending |

![[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/houses-overview.png]]
![[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/characters-overview.png]]

## Content scope
At least five house maps is the user's requested content target. Proposed identities: Lavender Victorian, Sunflower Farmhouse, Brick Townhouse, Seaside Villa and Woodland Chalet. Names and individual themes await review. A proposed first playable may still validate one house before expanding; this does not mark five maps built or approve a delivery milestone.

## Generation and provenance
Tool: built-in image_gen, not CLI/API fallback. House generations used REF-005/006 as style references. Monster Mom used the newly generated Normal Mom sheet to preserve identity. Orange/Black/Normal Mom were new image generations. Prompt set, default generator source paths and hashes: [[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/prompts-and-provenance.json]]. No meshes, textures, rigs or Roblox asset uploads generated.

Next: review concepts, import selected original GUI templates for inspection, then agree a scoped playable plan. [[01 - Game Projects/Annoy Your Mother/UI Template Selection]] · [[01 - Game Projects/Annoy Your Mother/Game Design Document]] · [[01 - Game Projects/Annoy Your Mother/Asset Index]].

## Player body decision under discussion
User asks whether players should be actual four-legged cats or upright cat-costumed avatars with the face visible, like new REF-009. No choice is approved yet. Generated quadruped cat sheets are visual proposals, not proof the body type was locked.

Reference observation: screenshot shows an upright, two-legged cat suit with ears, paw-like hands/feet and a circular hood opening for the face area. Low lighting limits face details; no claim is made about its actual rig or face-rendering implementation. Shop props/weapons/banana labels are not Annoy Your Mother requirements.

Assistant recommendation: actual quadrupedal cats for matches, because the established fantasy and under-furniture hiding fit that body. A costume keeps player identity visible and could use humanoid proportions/animation, but changes silhouette and furniture clearance; it is a viable alternative requiring approval. This is design judgment, not a verified implementation comparison.

Roblox technical grounding accessed 25 November 2026: [Characters](https://create.roblox.com/docs/characters), [Character appearance](https://create.roblox.com/docs/characters/appearance) and [HumanoidDescription](https://create.roblox.com/docs/reference/engine/classes/HumanoidDescription) describe custom characters and configurable humanoid body/head/accessories. They support the feasibility of a customized humanoid option, not a promise that every arbitrary avatar face/head will fit a chosen hood. Exact rig, scale, animation and face handling need a prototype.

![[Raw Sources/Screenshots and Videos/Annoy Your Mother/2026-11-25 - Cat costume reference/REF-009 - Upright cat costume.png]]

## Actual four-legged body decision resolved
On 25 November 2026 the user explicitly confirmed actual four-legged cats and imported a Cat model. This supersedes the earlier open costume discussion; REF-009 remains a historical reference. Current Studio capture visibly shows a white quadrupedal cat on the baseplate. Its final breed treatment, animation behavior, camera and controls are untested and not approved merely by import. [[01 - Game Projects/Annoy Your Mother/Research/2026-11-25 - Studio connection evidence.json]].
