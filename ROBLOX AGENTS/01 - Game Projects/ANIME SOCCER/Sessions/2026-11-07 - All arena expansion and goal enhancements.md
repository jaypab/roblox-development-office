# Arena expansion and goal enhancement rollout

The user approved rolling the expanded Stadium layout and enhancements out to the remaining arenas on 7 November 2026.

All six selectable arenas now use a 450 by 264 stud playable field in 5v5 and 300 by 176 in 3v3. The selectable themes are Grand Stadium, Frost, Wisteria, Caldera, Candy and Heaven & Hell (Classic/Frost/Wisteria/Caldera/Candy/Duality internally). Legacy Heaven/Hell choices continue to resolve to Duality. Free Studio practice follows its selected roster format. Private NPC training rooms retain the standard field.

The rollout carries turf, field markings, goals, penalty boxes, ball-containment walls and ceiling, stands, audience seat markers, lighting towers, banners, corner details, nature props, island footprint and theme scenery to the chosen field dimensions. All four goal-side alcoves are covered. Four stand back walls and eight corner returns close the under-seat and canopy gaps, using the current theme palette.

## Implementation

- ArenaLayoutConfig supplies standard/expanded dimensions and small night-visibility adjustments for Wisteria and Caldera.
- ArenaLayoutRules selects expanded dimensions for 5v5 across all arena IDs.
- MatchService applies the selected map/format before publishing authoritative field dimensions, resetting the ball during the layout transition. Existing scoring, skills, validation and bot targets continue to read the current Match.Settings.
- ArenaThemeService restores the prior goal/realm appearance, sizes the core geometry, then builds theme cosmetics at that size. It fits fresh theme scenery afterward. This ordering avoids resizing Duality's split visual surfaces twice.
- DualityStadiumDetails marks its already-resolved visual surfaces and uses the current turf-stripe spacing. CandyStadiumDetails uses the current stripe spacing too.
- ArenaLayout moves the imported Candy and Duality goal decorations rigidly with their goals, preserving their meshes and relative part positions.
- StadiumGoalPresentation applies the net/support/cover treatment to all themes, with matching colors. Candy and Duality reuse their authored diamond/chain nets to avoid overlapping net layers. Training rooms without those imported nets receive the shared fallback.

Eight production files changed. Original sources and pre-rollout working geometry are archived under ServerStorage.BladeStrikersArchive.AllArenaExpansion20261107. The seven original theme library folders retain their original descendant counts. Final source snapshots are in exports/qa/all-arena-expansion/final-sources.json.

## Verification

The Edit audit tested all twelve selectable map/format combinations. It checks field dimensions, published bounds, visible enclosure continuity at several heights, the four user-marked side covers, goal positions, continuous floor support, all 480 audience seat supports, imported goal-part alignment, and stray visible scenery in the playing area. Every combination passed with zero enclosure holes and zero scenery intrusions. The final net cleanup was separately checked on Candy and Duality in both formats.

A readiness-gated native one-client Studio run passed 33,712 checks through actual practice controls and map selection. Every 5v5 map used authoritative half-extents 225/132; every 3v3 map restored 150/88. Ball rebounds were observed on all six expanded fields. Minimum ball center heights ranged from 7.119 to 7.149 over the floor at Y6; maximum sampled Z stayed below the wall at Z132. The actual scoring method accepted the new goal plane and rejected the old plane.

The final client readback confirmed Candy 5v5, field size 450 by 264 in both the world and replicated state, turf size 450 by 1 by 264, and 480 rendered spectators with zero horizontal offset from their seat markers. Eighteen private-room checks confirmed standard dimensions and a working shared-net fallback across all six themes.

Native wide views were reviewed for all five remaining arenas. Goal-level views were reviewed for Frost, Wisteria, Caldera, both Candy goals and both Duality goals. The last cosmetic change removed duplicate generated net strands where an imported net exists; it was verified in Edit after the full native run. The first native attempt started before Game.Start completed and was discarded in favor of the readiness-gated run.

All eight final live sources matched disk and compiled. Temporary QA scripts and isolated module copies were removed. Studio is left in Edit showing the expanded Candy preview.

## Limits

This is a prototype geometry/gameplay rollout, with single-client practice and avatar bots. Full-match balance, real multiplayer concurrency, mobile performance and long-session frame rate have not been measured. Rojo, Lune, Selene and StyLua were unavailable on PATH; Studio compilation and native checks were used instead. No publication or cloud-save completion was claimed. Native practice was untimed and unrewarded, and no purchases or inventory grants were made for testing.

## Practice Coach expansion
The user subsequently requested that Practice Coach rooms also use the updated expanded arena. PublicPracticeConfig now selects the5v5 layout for coach rooms. PublicPracticeBuilder builds450x264 geometry, fits its scenery, retains complete goal decoration groups during the lightweight scenery selection and uses a complete fallback net. PublicPracticeService takes authoritative field half-extents from the actual room rather than inheriting the current main match dimensions.
All six room builds passed geometry checks. A native one-client check entered through the coach, switched all six maps, verified450x264 settings and geometry, new/old scoring planes, physical wall rebounds and ball floor support. Two pass-test partners and normal exit passed. Three sources match disk. Temporary helpers removed. Originals archived in CoachExpanded20261107. Evidence is in exports/qa/coach-expanded. This supersedes the standard-size private-room statement above.

