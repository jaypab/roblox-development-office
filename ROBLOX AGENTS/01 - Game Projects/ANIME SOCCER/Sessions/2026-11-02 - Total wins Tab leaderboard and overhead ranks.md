# Total wins Tab leaderboard and overhead ranks — 2 November 2026

User explicitly requested the existing Tab list, no new GUI/menu, plus name, total wins and recommended rank above players. Implemented native leaderstats/Total Wins, server-owned additive profile Wins and one Head BillboardGui per real player. Practice bots keep AI labels and receive no player leaderboard entry. Existing menus/HUD were not edited.

Official completion receipt increments a winning connected participant once; losses, waiting, cancellation, disconnected players and practice do not gain wins. Full coin wallet still permits win credit. Valid legacy v1/v2 profiles missing Wins migrate to zero; historical wins are not inferred. Wins save/load through the current profile adapter. Studio remains memory-only; no cloud saving/rejoining proof or API-access change.

Recommended prototype titles at0/10/25/50/100/250/500wins: Rookie, Striker, Blade Striker, Elite Striker, Blade Master, Arena Champion, Blade Legend. Colors/thresholds are tunable in WinRanks and grant no power. Name uses DisplayName and team color. Default Humanoid label is hidden; new tag respects occlusion and100stud maximum distance. Signals drive updates without a frame loop.

44 private win/rank/profile/nameplate checks pass;604 progression checks including20 Match/Progression assertions and4 session-race cases pass.55 installed project sources compile;6 deployment readbacks matched. Backup Archive.BeforeWinLeaderboard20261102 contains the3 modified sources;3 new sources added. Native Tab input expanded actual CoreGui list from8to114descendants, showing Total Wins/JayCreation/0 inside viewport. Engine screenshot omits CoreGui; native hierarchy evidence retained. Overhead visible in native captures. Actual respawn produced a new character and exactly one tag, preserving coins/wins. Zero startup errors; one-client Play left running. No real-player wins fabricated.

Early fixtures failed on an uninstalled WinRanks node and WritePlayer capability; final private wrapper uses fake actors and isolated head/humanoid models. Actual binding/respawn checked separately. No multi-client, publish, device work or existing-GUI enhancement.

Details: docs/WINS-LEADERBOARD.md; exports/qa/wins/verification-2026-11-02.json and per-fixture results.


Final leaderboard checkpoint: Studio subsequently returned to Edit during the last log check; it was left there. All six installed win/rank sources still exactly match disk and WinLeaderboard is enabled. Earlier running-session statements describe the completed runtime tests.
