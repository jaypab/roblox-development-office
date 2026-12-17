# Public private practice — 7 November 2026

Implemented in the existing Blade Strikers place 98732023665160. User will perform native gameplay testing; no Play session or multiple clients launched by this task. No publishing.

## Player flow
Hold E at Practice Coach beside the entrance/bench. The public version of the existing stud Practice artwork offers Practice, Pass Test and Leave, with no admin sidebar or AI/ARENA action. Choose one of six arenas using the existing generated map pictures. The private practice menu remains accessible through a small practice toggle while training. Pass Test adds two stationary partners that return targeted passes. Leave returns to the lobby.

Players remain eligible for normal map voting and random match selection. Selection exits their practice before match assignment; waiting players keep practicing. Private training gives no coins or wins. The existing admin practice controls remain separate.

## Implementation
Server validates NPC distance/line of sight, character-bound entry tickets, map allowlist, session ownership and action eligibility. Each player receives a separate arena cell, ball, actor context and skill context. Strike, control/dribble, pass, dash and owned skills route to that session. Private goals only update private scores. No practice actor joins the normal match pool.

Cells are allocated lazily at separate heights (700 start, 320 spacing, prototype defaults). Capacity covers the current 60-player server. Rooms request streaming before teleport; selection, death, leave or disconnect cancels or cleans up their room. Each clone caps theme scenery at 360 parts, omits crowds and retains the common pitch dimensions. These are prototype performance limits, not a full-server performance certification.

Owner-tagged practice geometry, characters, traps, barriers and effect events are filtered locally; server ball/actor membership and physically separated cells prevent cross-session gameplay. Same-server visual privacy requires a later two-real-player review; it is not a secret-data boundary. The user regrouped lobby vendors during development; the nested LobbyVendors.Practice.PracticeCoach path and recursive vendor discovery were preserved.

## Evidence and limits
63 isolated Edit fixture checks passed, using fake-player tables and private cloned modules, with no real profiles or progression writes. Covered unauthorized entry/map rejection, separate rooms/balls, dribble claim/weld, dash, owned skill dispatch, private goals, stationary return-pass partners, global phase placement, selection handoff, leave cleanup, cancellation/death during preparation and owner-scoped skill events. Test fixtures were archived outside active scripts. Final active source compilation: 176 scripts, zero errors. All 19 installed candidate sources matched their disk candidates before the final UI-only ZIndex correction; that correction was applied to both disk and live UI source.

Editor screenshots reviewed the three practice actions, six map images and NPC placement. Final review caught and fixed map images behind the inherited menu panel. Public ScreenGui left disabled by default. A later attempt to rerun the reusable archived-fixture harness could not reach Edit; it did not establish an additional result. The earlier successful 63-check run remains the behavioral evidence. Native controls, physics feel, streaming transitions, two-player privacy and maximum-population performance remain unverified. No cloud reload or network concurrency claim is made here.

Pending earlier fixes are now permanently installed in Edit: highlight-only ball visibility with the added tracking ring removed, and opaque green→gold→red hold meter. Frost lighting changes retained.

## User test
Start one-client Play. At Practice Coach hold E, choose Practice and a map. Test F dribble, swing/charged shot/curve, dash and jump. Open Practice Menu, use Pass Test, target a partner and verify a return pass. Switch arenas, then Leave. With enough lobby actors, verify selected players enter the actual match and normal match rewards remain separate from unrewarded private training.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
