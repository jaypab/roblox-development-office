# Natural 3v3 round — 1 November 2026

One connected client and five incrementally spawned avatar bots completed a full
timed practice round without modifying scores, deadlines or goal outcomes. Twelve
runtime checks passed. Red won 1-0; no overtime occurred. Sampled active regulation
was 239.902 seconds (0.1-second observation cadence), goal-reset time 3.088 seconds,
results began at elapsed 246.102 and free practice returned at 254.152 seconds.
Scores reset to 0-0 and the next clock to 240; two-bot default restored.

No invalid ball-position sample was observed. This was 3v3 practice, not a real
network match or a natural-duration 5v5 round. The client observer began after
kickoff and sampled 237.855 seconds/3,560 frames: median 66.73 ms, p95 70.36 ms,
maximum 136.78 ms. It recorded zero focus transitions but not the initial focus
state. Do not infer the cause of slow frames or call this a matched benchmark.
Memory decreased from 633.82 to 566.30 MB; that is not leak-free proof.

Evidence: exports/qa/natural-round-3v3-2026-11-01.json. Completed observers were
removed before stopping Play to install the subsequently authorized progression
foundation. No production gameplay code changed for this natural-round check.
