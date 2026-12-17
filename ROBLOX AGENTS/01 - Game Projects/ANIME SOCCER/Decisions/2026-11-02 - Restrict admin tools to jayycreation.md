---
type: decision
project: Blade Strikers
created: 2026-11-02
status: superseded
---

# Restrict admin tools to jayycreation

The user explicitly requested hardcoded access to their jayycreation account.
Roblox Players lookup and reverse lookup resolve it to UserId 11762459807.
Only this numeric ID is permitted; no Studio-wide, username, DisplayName,
group-rank or arbitrary creator bypass. Client display authorization is advisory;
server commands independently validate the connected sender's numeric identity.
Existing practice commands remain Studio-only. Live production practice is not
newly authorized. Additional admin actions remain proposals.

Evidence: [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-02 - Private UIverse admin panel]]; workspace src/Server/AdminAccess.luau and
src/Server/Game.luau. 17 private authorization checks passed; a real second-account
network session remains unverified.

Later user approval permits owner-delegated access. Fixed Owner identity and
Studio-only practice remain. Superseded by [[01 - Game Projects/ANIME SOCCER/Decisions/2026-11-02 - Owner-delegated admin tab permissions]].
