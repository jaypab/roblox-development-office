---
type: decision
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# Use practice bots after local client test lag

## Context
The real-client Studio test timed out waiting for six loaded clients. The user
reported PC lag and asked for AI bots instead of testing eight clients.

## Decision
Accepted on 30 October 2026: stop further local multi-client launches on this PC;
use single-client AI practice for gameplay work. Official matches retain the GDD's
connected-player selection and minimum requirements. Bots do not count as users.

## Implementation choice
Default two lightweight bots; an in-practice button offers five or off. These counts
and tactics are adjustable prototype choices. No extra client processes are needed.
Five bots plus one human form balanced practice teams but not a voted official match.

## Consequences
Bot practice supports ball and movement testing without pretending to verify actual
network concurrency. Real multi-user tests remain open for suitable hardware or
other devices. [[01 - Game Projects/ANIME SOCCER/Sessions/2026-10-30 - Lightweight AI practice bots and gameplay fixes]] · [[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]].
