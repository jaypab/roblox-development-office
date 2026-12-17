---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# GDD export and VFX import verification

## Objectives
Export the confirmed version 0.1 design to Word and inspect starter VFX availability in the Blade Strikers place.

## Work completed
Created a five-page Word GDD from [[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]]. It includes the confirmed four-minute matches, Fire Water Beast starters, cosmetic swords, core-first milestone and supplied map reference. Export: [[01 - Game Projects/ANIME SOCCER/Exports/Blade Strikers GDD v0.1.docx]].

Read-only Studio inspection of place 98732023665160 in Edit mode found ReplicatedStorage.BladeStrikersAssets.VFX with 3839 descendants. Starter folders are FlameBreathing (102 descendants), WaterBreathing (114), BeastStyle (67). This establishes presence, not runtime compatibility or a byte-for-byte source comparison. The assistant did not transfer or modify these instances.

## Files changed
Local workspace C:\roblox stuff\game\Demon Slayer Soccer: docs/GDD-v0.1.md, exports/Blade Strikers GDD v0.1.docx, tools/build_gdd_docx.py and tools/render_word_native.py. README.md and src/Shared/MatchRules.luau plus DesignConstants.luau begin a local source foundation. They are not installed or tested in Studio and do not start a playable match. The vault retains the export, this record, and updated project/navigation/log pointers.

## Tests performed
The bundled python-docx runtime reopened the export and checked required design phrases, one control table and one reference image. Native background Word exported the actual DOCX to PDF; the canonical render_docx.py rasterizer produced five page images. Every final page was visually inspected: readable text, intact table, black headings and map heading/image together. QA intermediates remain local. No gameplay or multiplayer tests were run.

## Decisions made
No new design decision. Approved scope: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Four minute matches Beast starter cosmetic swords and core first milestone]]. Source assets remain intact; import presence does not finalize action-to-effect mappings.

## Open work and next steps
Implement and verify match controller, ball/control actions, directional dash and match HUD, then attach selected style effects with tested timing, scale and cleanup. Playable 3v3/5v5 matches are the milestone; shops and crates remain later. Local foundation code, VFX playback and multiplayer behavior are unverified. No game publication or cloud-save completion is claimed.
