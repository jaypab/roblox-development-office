---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# Blade Strikers Prototype 0.1.3

30 October 2026. Continues the GDD 0.1 first playable milestone and the larger arena /
faster-running direction. The user reported PC lag during multi-client testing and
asked for AI bots. Further multi-client launches on this PC are stopped.

## Practice bots

Enter Studio practice to spawn two lightweight bots automatically. The on-screen
Practice Bots button cycles **2 -> 5 -> 0 -> 2**. Five bots plus a solo player make
two teams of three for practice; this does not start an official voted 3v3 match.
Two bots are the lighter default. Off removes all bot models and action records.

Bots are primitive seven-part R6 rigs with a Humanoid, a cosmetic source sword and
local procedural running motion. Each bot had 18 descendants in the observed build.
They use server-owned movement and think approximately every 0.15 seconds. No extra
Roblox clients, downloaded character models or pathfinding agents are launched.

Bots reuse production ball control, range/line-of-sight checks, tap/charge limits and
possession rules. A nearest teammate chases a loose ball or challenges its opponent;
other bots support or defend. A dribbler advances toward goal, passes forward when
a teammate is available, and charges a shot near goal. They have no extra strength,
health damage, free possession grants or teleport-to-ball action.

The bot identity adapter is explicit and server-only. It is accepted only when
Match.Practice is true and a live registered bot character exists. Official votes,
server population and team selection still use connected Players only. Ending
practice or reaching six real players clears bots before official voting.

## Other fixes since 0.1.1

- Sphere sweeps prevent a controlled ball from teleporting through solid geometry.
  An obstruction releases possession at the safe position.
- Invalid owner movement is checked before the dribble update.
- Late practice joins use the smaller team and a free spawn slot; their HUD shows
  Join Practice instead of leaving them waiting without an entry button.
- A tied expiry resets the ball to centre for uncapped golden-goal overtime.
- Invalid scoring-team identifiers are rejected.
- Escapes across a whole-ball sideline or end line outside the goal mouth reset
  to centre, so the ball cannot remain stranded behind a solid arena board.
- Missing or fallen bot characters are replaced while practice bots are enabled.
- The build number is centralized in DesignConstants.

These are documented prototype choices, not additional final balance decisions.

## Evidence and limits

The 0.1.2 regression pass ran 46 match and 24 ball assertions successfully, including
wall obstruction and late practice joins. Bot eligibility regression checks were
added for this build and are tracked in its final evidence file.

The attempted real-client test launched through StudioTestService but timed out
waiting for six loaded clients before assertions could run. The test ended, all
secondary Studio sessions closed, and its temporary client/server drivers were
removed from Edit. It is a failed test, not multiplayer verification. The user
reported that the PC was lagging and requested the bot alternative.

Live one-client checks observed two active bots using the same ball service, five
models after a five-bot remote request, zero models after Off and two after restoring
the lighter setup. Bot ownership, control/strike effects and charged shots were
recorded while the user played. Movement joints were observed animating on the
client. Semantic action and cleanup evidence are saved under exports/qa.

Bots help verify soccer mechanics and game feel. They do not replace real client
transport, network concurrency or cross-device performance testing. AI tactics,
action animations and balance remain provisional. Shops, crates, currency,
persistence and monetization remain deferred by the agreed milestone.

## Primary references

Checked 30 October 2026: [server-owned Humanoid movement](https://create.roblox.com/docs/reference/engine/classes/Humanoid),
[network ownership](https://create.roblox.com/docs/physics/network-ownership),
[sphere casts](https://create.roblox.com/docs/reference/engine/classes/WorldRoot),
and [Studio test automation](https://create.roblox.com/docs/reference/engine/classes/StudioTestService).


## Final session verification

49 controlled match assertions, 26 controlled ball assertions and 9 live one-client
bot lifecycle assertions passed. Thirteen final production sources compiled and
matched workspace files exactly. Live semantic capture recorded one bot pass, two
shots and 42 possession challenges; this is observed session activity, not a claim
of final AI tactics or competitive balance. All tested bot-count requests used the
existing client action remote; 5, 0 and 2 produced the corresponding model counts.
Leaving practice returned the human player to Waiting and removed the bot folder.
The user stays in the main place; the temporary multi-client QA scripts are absent.

Original preservation rechecked: 48 sword models, 3839 VFX descendants and 1627
MainHUD descendants. Save completion is recorded separately; no publish action.
Workspace source and evidence files are in C:\roblox stuff\game\Demon Slayer Soccer.
Evidence: exports/qa/practice-bots-0.1.3.json; source manifest and save status in the
same QA directory. Pre-change live sources were preserved in exports/qa/backups
and ServerStorage.BladeStrikersArchive.Prototype011BeforeMultiplayerFixes.

Reviewed AI Instructions, Home, Master Index, recent Development Log, Vault Guide,
Knowledge Maintenance Workflow, Current State, GDD 0.1 and prototype implementation
sources. Updated local source/docs and affected project session/state/GDD/mechanics/
backlog/issues/systems pointers plus shared navigation/logs. Raw Sources untouched.
Accepted testing constraint: [[01 - Game Projects/ANIME SOCCER/Decisions/2026-10-30 - Use practice bots after local client test lag]].
