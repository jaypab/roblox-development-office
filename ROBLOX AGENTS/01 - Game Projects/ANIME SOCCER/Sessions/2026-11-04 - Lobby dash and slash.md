---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-11-04
updated: 2026-11-04
tags:
  - project/blade-strikers
  - gameplay
---

# Lobby dash and slash â€” 4 November 2026

Implemented the user's request to dash or slash in the waiting lobby of place 98732023665160.

Q uses the existing directional dash, cooldown, movement constraint, collision stopping and lobby position validation. Left mouse tap or hold/release uses the existing charge, swing, sword draw/stow and equipped style effects. Waiting players retain these actions while an arena round is running. Selected players remain restricted during kickoff/results.

PlayerService.CanUseSwordAndDash permits live participants or connected Waiting players without match membership. Match.CanAct remains unchanged and is still required for possession, F control, targeted passes and competitive contact. Lobby charge records retain character/context identity. Cosmetic contact exits before ball ownership, velocity, pass intent or last-touch logic. Selection or character replacement cannot turn an old lobby charge into a match hit. Existing cooldowns and timeout remain in force.

## Files and preservation

- src/Server/PlayerService.luau â€” lobby action permission, dash admission and heartbeat.
- src/Server/BallService.luau â€” context-bound charge and cosmetic scheduled contact.
- src/Client/Controller.client.luau â€” lobby dash/slash inputs; soccer-only F/targeted pass.
- tools/verify_lobby_actions.luau â€” isolated server fixtures.
- tools/prepare_lobby_actions.py â€” one-shot preparation from captured live baseline.

Fresh live comparison found newer LastTouch tracking and normal-strike-speed behavior in BallService; merged those before editing. MatchService had newer goal celebrations and arena voting; it was inspected but not modified. Uploaded animation IDs, style VFX/facing/default fallback routes, assets and economy were not edited.

Backups: exports/qa/backups/lobby-actions-live-20261104.json and lobby-actions-disk-20261104.json; Studio archive BeforeLobbyActions20261104. All three installed sources matched the prepared source at final check. No publication or cloud save claim.

## Actual verification

Three proposed chunks compiled in Studio Edit. 68 assertions passed against isolated modules/identities and real temporary parts: cosmetic ball isolation; tap/full-hold output; scheduling while not live; cooldown; expiry; phase, role and character transitions; disconnected/dead rejection; malformed dash input; bounds; dash cleanup; unchanged arena normal-strike and charged-shot speeds. Temporary fixtures were removed.

One-client native Play input, BSRole Waiting and Phase Waiting:

- Q emitted Sickles DashStart/Dash, entered the dash pose and moved about 19.09 studs before settling; cooldown and timing values were unchanged.
- Native left-click emitted power-0 windup/contact; hold/release emitted power-1 windup/contact. Local SicklesStrike models were created, Charge/Strike pose states were observed, and the sword returned to Waist.
- Screenshot lobby-sword-hold-active shows the held pose and sword drawn in the waiting area; lobby-actions-before shows waist idle.
- Pressing Q and clicking outside the open F2 panel produced no additional events or movement. Closing the panel restored action input.
- Dashing immediately after release cancelled a queued swing through the existing SwingCancel path, as intended.
- Final arena ball remained anchored at (0, 7.25, 0), zero velocity and owner 0.
- Observer and attribute were removed. Studio Play left running for the user.

Evidence: exports/qa/lobby-actions-20261104.json. No multiple clients, production/profile writes or multiplayer replication claim. Only the equipped Sickles effect path was observed in this session; other styles reuse unchanged routes. Existing FreeSpin/Donate PlayerGui wait warnings remain unrelated. Rojo/Lune/Selene/StyLua are unavailable in this environment; the corresponding gates were not claimed.

Vault context consulted: AGENTS.md, AI Instructions.md, Home.md, Master Index.md, Vault Guide.md, Knowledge Maintenance Workflow.md, recent Development Log, and project README/CURRENT STATE/SYSTEMS INDEX/DECISIONS AND CHANGELOG. Session and index updates are staged through tools/stage_lobby_actions_vault.py and applied with hash guards. The next user check is movement/slash feel in the waiting area; real-player replication remains unverified.


Related: [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]], [[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]].
