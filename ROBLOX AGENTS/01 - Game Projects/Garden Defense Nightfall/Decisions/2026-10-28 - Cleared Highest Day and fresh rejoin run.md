---
type: decision
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-28
updated: 2026-10-28
tags: [roblox, project/nightfall, decision]
---
# Cleared Highest Day and fresh rejoin run

## Context
Authoritative GDD sections 15 and 19 left Highest Day completion semantics and reconnect policy unresolved. Source: direct answers from the user in this chat on 2026-10-28, after being presented the respective alternatives.

## Decision
Accepted by the user on 2026-10-28:
- Highest Day is the highest survival day successfully cleared, rather than merely reached.
- Rejoining starts the current run at Day 1. Permanent collections and Highest Day are retained.

## Options and consequences
The alternatives offered were highest day reached and resuming a saved day with a fresh wave. User selected cleared-day records and fresh Day1 runs. Save logic must separate permanent progression from temporary wave state. A reconnect cannot resume an old wave or duplicate its rewards. A wave clear must update the permanent record without letting defeat or a new run reduce it. A new account's precise zero/initial leaderboard presentation still needs implementation treatment consistent with no days cleared.

## Implementation evidence
This decision resolves those GDD questions; it does not prove persistence is implemented. The current manually-started combat prototype has session-only Current Day. No DataStore transactions or persistent Highest Day exist yet. Original GDD DOCX is preserved; this explicit subsequent decision is authoritative alongside it.

## Links
[[01 - Game Projects/Garden Defense Nightfall/Project Overview]] · [[01 - Game Projects/Garden Defense Nightfall/Walker combat prototype 2026-10-28]]

## Supersession
Resolves open questions; no prior accepted rule was superseded. Other GDD questions remain unresolved.
