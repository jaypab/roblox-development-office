# Practice Coach foundation - 7 November 2026

User reported missing floors in every Practice Coach arena. The cloned room had
the pitch and stands but omitted Island.ArenaRock and Island.ArenaGrass. The
450x264 turf existed, but sidelines, corners and under-seat areas opened onto sky.

PublicPracticeBuilder now clones those two solid foundation parts into a private
Island model (no ocean), applies the approved expanded layout, and uses the
selected theme's island palette. At current dimensions the grass deck is
540x1x378, supporting the entire seating footprint. Main arena and imported assets
are unchanged. Private rooms remain Atomic with Default child streaming.

The final cleanup also previously restored old theme appearance after applying
the chosen map. clean(room,false) now strips unsafe descendants/sets physical
flags without undoing the selected turf/deck colors/material. Initial clone
cleanup still restores the source's previous theme overrides. Frost's hidden
trees remain hidden. Original builder backed up under
ServerStorage.BladeStrikersArchive.CoachFoundation20261107.

## Verification

All six private room builds passed49 real downward support raycasts each (294
total), covering field, sidelines, corners and below seating. Deck topY705.5,
expanded turf450x1x264, selected turf/deck colors/material and Atomic room checks
passed. No Sea part was cloned.

One-client native test entered/switched all six maps through the Practice Coach
service, waited for actual streamed arrival, then placed the human at the corner
apron X230/Z138. After1.2seconds each room retained the player there on the deck
without a fall or position reset. Root height settled about3.474studs above the
deck. Both room slot heights700/1020 were exercised. Client confirmed current
Classic room floor and450x264 turf; corner screenshot reviewed. Initial native
attempt tested before asynchronous arrival finished and was discarded; the
travel-aware test passed. No multiple clients, purchases, rewards or publication.

Sources/evidence: exports/qa/coach-foundation; tests:
tools/qa/verify_coach_foundation.luau and CoachFoundation.server.luau.
