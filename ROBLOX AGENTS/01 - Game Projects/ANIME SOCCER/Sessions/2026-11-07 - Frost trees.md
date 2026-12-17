# Frost tree removal - 7 November 2026

The user requested removal of the green trees shown beside Frost's floodlight.
ArenaLayout now hides and disables collision/query/touch on shared PerimeterPlanting
and NatureDecor Tree/Pine Tree parts for Frost only. Their original properties are
restored on other themes. Imported assets remain intact; ice scenery, stones and
lobby flowers remain. Coach rooms inherit the same visibility policy.
PublicPracticeBuilder cleanup preserves the Frost visibility flags after restoring
other imported theme properties; this fixed the first failed coach check.

Edit checks: 36 main-arena tree parts hidden/noncolliding; restoration compared
against each stored original transparency; coach planting hidden; actual main
and coach turf remains 450x1x264. Reviewed the reported corner visually.
The initial restoration assertion incorrectly assumed every original part was
opaque and was replaced by per-part original-property comparison. No Play test
needed for this scenery visibility change. Source backup: FrostTrees20261107
under ServerStorage.BladeStrikersArchive. Temporary test clones removed.
