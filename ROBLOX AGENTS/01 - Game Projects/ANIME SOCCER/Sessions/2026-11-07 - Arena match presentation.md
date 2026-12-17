# Shared match presentation - 7 November 2026

User reported that the normal regulation arena looked different from practice,
with floating spectators and missing long-side stands. The field was still
450x264. Reproduced through the normal lobby-vote/kickoff/regulation lifecycle
using one real Studio connection and nine gradually spawned server lobby bots.

The first suspected cause was streaming: audience models were Persistent while
stand presentation used Default streaming. Added an explicit shared-arena policy
to retain the active pitch, stands, seat markers, theme scenery, goals,
surroundings, floodlights, team banners, scoreboards and corner decoration. Only
the current arena's presentation is retained; stored theme libraries are not
cloned together. Private coach rooms keep Atomic room streaming, with cloned
main-arena groups reset to Default so all private rooms are not pinned globally.

Counts alone did not resolve the visible defect. A subsequent native screenshot
still showed floating spectators even though every client group matched server
counts. Actual server/client inspection found all 52 generated Duality seating
and canopy copies transparent. Their originals correctly retained authored
opacity zero but were hidden while split replacements were generated. Native
rebuild copied that hidden state. DualityStadiumDetails now explicitly initializes
replacement transparency from BSDualityTransparency before applying its palette.
Diagnostic BSSplitSourceTransparency confirmed 52 hidden source pieces while all
52 replacement seating/roof pieces remained visible after the fix.

## Verification

- Normal lobby pool of ten, votes, natural StartRound, kickoff and regulation
  selected Duality 5v5 at actual turf450x1x264 and authoritative half-extents225/132.
- Server presentation groups all Persistent; client counts matched from both
  camera ends. Final server/client visibility readback showed52 visible seating
  and roof copies, zero hidden. Native close and wide screenshots reviewed: the
  stands, canopy and spectators align in the regulation match.
- Eighteen fresh-module Edit checks passed all six maps under3v3,5v5 and default
  selection at450x264; each Duality check included52 visible split seating pieces.
- A freshly built Duality coach room remained450x264/Atomic, with no nested
  Persistent models. This is a streaming regression check, not a new private-map
  art redesign.
- Three changed sources and two new modules compiled and matched staged sources.
  QA scripts, synchronization folder and temporary module copies removed.

Modified ArenaThemeService, PublicPracticeBuilder and DualityStadiumDetails.
New ArenaStreamingConfig and ArenaPresentationStreaming. Originals and previous
streaming-mode list are archived in
ServerStorage.BladeStrikersArchive.ArenaPresentation20261107. Evidence and earlier
streaming-only staging checkpoint are in exports/qa/arena-presentation. Reusable
tests: tools/qa/ArenaPresentation.server.luau, ArenaPresentation.client.luau and
verify_arena_presentation.luau. Early QA attempts had a wrong method name and a
missing local; the corrected run used the natural voting countdown and passed.

This used one client and server bots, not multiple real-player network clients.
The matches were stopped during regulation; no completion was used for testing.
Persistent active scenery increases retained client geometry; mobile memory and
long-session FPS have not been measured. No multiple local clients, purchases,
inventory grants, publication or cloud place-save completion claim.
