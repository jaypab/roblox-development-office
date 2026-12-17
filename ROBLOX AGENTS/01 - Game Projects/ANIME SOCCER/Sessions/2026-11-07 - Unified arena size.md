# Shared arena size - 7 November 2026

User approved removing the 300x176 mode: all matches, waiting previews, free
practice, admin bot practice and private Practice Coach rooms use 450x264.
ArenaLayoutConfig now has one default (225/132 half-extents). ArenaLayoutRules
returns it for every map/format, including nil. PrototypeSettings defaults match.
The 150/88 constants in ArenaLayout remain authored-geometry reference values,
used to position/extend imported assets; they are not selectable field sizes.

Fresh native single-client Studio run verified startup waiting, free practice,
all six maps under admin 3v3 and 5v5 selections, nil/default layout reset
and a new Frost Practice Coach room. Main checks asserted actual turf
450x1x264, server settings 225/132 and replicated dimensions 225/132. All passed.
This verifies layout selection, not completed timed-match balance or multiplayer.
Original modules backed up at ServerStorage.BladeStrikersArchive.UnifiedArenaSize20261107.
No publication. Historical 3v3-small-field notes are superseded by this decision.
