# Elevated lobby - 7 November 2026

User requested the lobby above the arena, including its spawn point. Raised the
existing lobby, vendors and four nearby lobby flower models by 140 studs while
retaining their X/Z positions and internal arrangement. LobbySpawn is now
(0,146.25,-245); normal player arrival center is (0,149,-245). Arena turf stays
at Y5.5 with 450x264 dimensions. Private practice rooms remain at their own levels.

Changes: PrototypeSettings lobby center; PublicPracticeConfig coach fallback
position; PlayerService lobby vertical validation and level arrival facing;
LobbyShowcase distance activation follows the real lobby spawn. Vendors, donation
board and free-spin interactions already measure their physical anchors. Lobby
bots and practice return use the shared lobby center. Updated flower authored
transforms so later arena layout applications retain the elevated decorations.
Geometry migration is recorded in tools/raise_lobby.luau and guarded against
double application. Original geometry and sources were archived in
ServerStorage.BladeStrikersArchive.ElevatedLobby20261107 and
ElevatedLobbySources20261107.

One-client native Studio QA passed: stable initial waiting spawn, character
respawn, server lobby-position validation, level facing, Style vendor range,
Practice Coach entry/exit back to lobby, admin practice entry down to arena and
return to elevated lobby. Client confirmed the raised player/spawn and unchanged
field size. Showcase proximity source was verified; its animation was not visually
checked during Play. Spawn floor support was raycast in Edit;
overview visually reviewed. QA helper removed after Play stopped. No purchases,
rewards, multiple clients, publication or cloud-save completion claim.
