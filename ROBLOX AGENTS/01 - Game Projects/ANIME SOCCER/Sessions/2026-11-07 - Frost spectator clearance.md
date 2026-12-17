# Frost spectator clearance - 7 November 2026

User reported Frost decorations overlapping spectator seats after arena expansion.
ArenaLayout now translates whole Frost scenery objects from their authored bounds,
placing their nearest edge outside the stands with clearance. Props retain their
authored size and internal alignment. Repeated format changes remain absolute.
PublicPracticeBuilder preserves Frost model groups in its lightweight scenery so
the same placement works in private coach rooms. Imported source assets are unchanged.

Studio Edit verification: all 19 decorative objects had zero overlaps against
stands and seat markers (including a two-stud test margin) through 3v3, 5v5,
3v3, 5v5 transitions. A freshly cloned coach builder produced 19 clear objects
with zero stand overlaps. Wide and close seat-level screenshots were reviewed.
Both updated live modules compiled and matched staged sources. Temporary test
modules and room were removed. Backup: ServerStorage.BladeStrikersArchive.
FrostSeatClearance20261107. No Play restart, multiplayer test or publication.

## Corrected expanded-size verification

The user spotted that the Edit preview had shrunk. The earlier checks used a stale
cached ArenaLayoutRules module: its 5v5 result was 150/88 despite the current
source returning 225/132. Consequently the earlier format-transition checks did
not verify expanded dimensions. Repeated test labels alone were insufficient.

Rechecked using fresh isolated Rules, Config, Layout and coach modules. Measured
main turf and coach turf are both 450x1x264, authoritative half-extents 225/132.
All 19 scenery objects in each had zero stand overlaps with the test margin.
Restored main goal presentation at expanded dimensions and reviewed a new wide
screenshot. Studio is left in Edit at 450x264. Temporary clones removed. Saved
production dimension rules were already correct; no source dimension change.
