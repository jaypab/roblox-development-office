---
type: implementation
scope: project
project: 'Garden Defense: Nightfall'
status: verified-with-limits
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, survival]
---
# Personal timed survival and repairs

Implemented independent180s preparation/180s night,8s dawn and30s protected recovery; E early start, last10s warning and per-client garden lighting. Runner startsDay3, BruteDay7; enemy cap6/garden and two pending paths. Species differ in health/speed/damage/attack windup/reward. Between-night server-validated native repairs: core10coins/+25 or40coins/full; plant10coins/+25. These tuning values remain provisional.

User approved floor10% current-coins loss once per breach and uncleared180s night -> breach/reset own Day1. Keep pets/seeds/XP/unlocks/Highest and surviving planted units; checkpoint breach. Highest still means successfully cleared day and rejoin freshDay1. Built-in Tab PlayerList only.

Final installed-source checks:332 assertions (survival53/combat70/farm48/pets66/progress40/store45/races10). Natural mixedDay7 wave (2Walker/1Runner/1Brute) cleared toDay8 in17.88s,145coins expected145,105plantXP,50/70Puppy/RabbitXP,100integrity. Twenty source parity;500world descendants; temporary fixtures removed; Play left running. Actual player earned Highest6/280coins restored on freshDay1; no test grants/resets. No publish/save-artifact certification.

Eight simulated gardens with160 mature units/16pets/48 enemies all moved naturally within boundaries; path cap2 held.108 samples/12.03s: mean11.53ms, p95 18.62ms, max28.13ms. Provisional p95 budget16.67ms missed -> NeedsProfiling. Not eight actual clients or frame-rate acceptance. Combat mean/p95 6.03/10.98ms, farm4.20/9.29ms, pets1.05/2.49ms. Small method timings did not isolate the main cost; attempted LibMP snapshot had no matching custom scopes. Capture disabled. Avoid claiming a verified speedup or root cause.

Remaining: further profiling, actual8clients, MaxPlayers60->8, remaining plant roles/structures, final art/UI/device acceptance and published/outage persistence. Pet obstacle routing remains limited.

Full report/source/evidence: C:/roblox stuff/game/GARDEN DEFENSE night fall/SURVIVAL_STATUS.md and tests/survival-results.json. Earlier milestone reports are historical. Original GDD/raw sources/unrelated games preserved.

Related: [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-28 - Breach coin loss and night timeout]] · [[01 - Game Projects/Garden Defense Nightfall/Project Overview]].