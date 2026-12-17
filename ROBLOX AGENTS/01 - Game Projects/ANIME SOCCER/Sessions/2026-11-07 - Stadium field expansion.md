# Grand Stadium field expansion

The user approved a first trial of 360 by 210 studs for Grand Stadium 5v5 on 7 November 2026. Stadium 3v3 and the other five themes retain the 300 by 176 stud field. Free Studio practice follows the selected practice roster format. Private NPC training stays at the standard size.

ArenaLayoutConfig and ArenaLayoutRules select the dimensions. ArenaLayout applies absolute transforms from per-part authored CFrame and Size attributes. It extends the turf and markings, moves goals and penalty boxes outward, extends containment walls and their ceiling, and moves or extends stands, crowd seat markers, lighting, banners, corner decor, surrounding scenery and the arena island. Goal openings retain their original dimensions. Theme changes first restore authored geometry. The MatchService settings and replicated dimension attributes follow the selected layout, so existing scoring, ball containment, skills, bot targets, position validation and kickoff rules use the current boundaries. The crowd controller relocates existing spectators when seat markers move.

Backups live in ServerStorage.BladeStrikersArchive.StadiumExpansion20261107, with Sources and Geometry folders. Original source snapshots and results are in exports/qa/stadium-expansion. Current Studio Edit mode shows the expanded Stadium preview. During Play the waiting layout returns to standard and selecting Stadium 5v5 activates the expansion.

## Verification

- Eight proposed sources compiled and eight final live sources matched disk.
- 2,987 Edit checks passed, covering all six themes and format selection, repeated expansion/restoration, exact original geometry restoration, expanded floor raycasts, collision-group-aware wall raycasts, open goals, kickoff bounds, ball reflection and scoring at the new goal plane.
- Nineteen native one-client practice checks passed through actual practice and map-selection methods. Nine bots spawned gradually into balanced 5v5 teams. Stadium 3v3 and Frost 5v5 used standard dimensions, then Stadium 5v5 restored the larger field. A private training-room clone retained standard dimensions.
- The real physics ball reflected off the new side wall, reached a maximum Z of 102.2651 and a minimum center height of 7.09761. Expanded width ends at Z 105 and floor height is 6.
- Client inspection found all 480 spectators aligned horizontally with their moved seat markers and replicated turf size 360 by 210. A native arena overview was visually reviewed.
- Temporary test script removed. Studio left in Edit with the enlarged preview.

The four external code tools Rojo, Lune, Selene and StyLua were unavailable on PATH, so their gates were not run. Multiplayer networking, prolonged bot-match balance, real mobile performance and human approval of the enlarged layout remain unverified. No publication was performed.

## 50-percent revision
The user requested plus 50 percent on 7 November. Grand Stadium 5v5 now uses 450 by 264 studs, measured from the original 300 by 176 baseline. ArenaLayoutConfig is 225 by 132 half-extents. A fresh uncached copy of the production modules passed 3,182 checks, including expanded floor/wall raycasts, goal planes, kickoff bounds and exact standard-layout restoration. Native Edit overview visually reviewed. Studio left in Edit showing 450 by 264. The previous 19 Play checks covered the earlier 360 by 210 version; the 450 by 264 revision has not had a new live practice test.


## Scenery and audience repair
The user reported scenery scattered on the expanded field and requested audience adjustment. NatureDecor and two Pitch.Rail parts had not been included in the expansion. ArenaLayout now moves complete nature props by one shared translation per object, and extends/repositions the rails along the sidelines. Lobby flower placements retain authored coordinates. Existing nature assets were backed up before modification. A stand check exposed 48 spectator positions extending past the ends of unscaled segmented end seating. End SeatRow and Terrace segments now extend proportionally with field width.
4,249 Edit checks pass, including original-layout restoration for NatureDecor, all nature bounds outside the expanded pitch, both rails on the new sidelines, all 480 spectator markers facing the pitch and supported by stands. Maximum marker-to-seat surface gap is 0.035 studs. Native single-client Stadium 5v5 practice passed startup and selection. Client inspection measured 480 rendered spectators, 480 aligned seat markers with zero horizontal displacement, and 480 stand-supported positions. Temporary scripts and isolated test modules removed, final source matches disk, expanded Edit preview visually reviewed. No new performance benchmark or multiplayer validation was performed.

