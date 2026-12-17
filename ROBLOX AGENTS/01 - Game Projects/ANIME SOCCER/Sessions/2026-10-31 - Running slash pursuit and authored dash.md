---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-31
updated: 2026-10-31
tags:
  - roblox
  - project/blade-strikers
---

# Running slash, pursuit and authored dash — 31 October 2026

The user's bot-practice feedback reopened concrete local work: running slash
accuracy, chasing possession and dash animation/VFX. Existing swing, hold and run
clips and their uploaded IDs are preserved.

## Changes

- Carrier running is now a prototype 27 studs/s; normal running stays 32. Both
  players and bots use the same server rule. Gain/loss of possession updates speed
  immediately; frozen phases remain frozen. Dash speed/cooldown are unchanged.
- Sword contact retains the authored 7/30-second hit frame. A miss can check again
  during the next 0.10 seconds, validating current eligibility, position, facing,
  line of sight and range. One swing can strike once, and an expired miss cannot
  hit later. No client can report its own hit. Aim remains character-facing.
- The Roblox animation skill's calibrated FK helpers authored a five-beat R15
  dash: lean, staggered bent legs, sword held up outside the torso, recovery into
  running. It is baked in Blender, rendered from two angles, encoded as a GIF and
  decoded for inspection. Joint anchors remain joined. Its 0.36-second body pose
  surrounds the existing 0.2-second movement burst; root motion stays server-owned.
- Dash body shaping and VFX follow the validated dash direction. Current Fire,
  Water and Beast dash templates are retained. A missing template resolves
  DefaultDash, a neutral copy of the owned Water dash. Original imported effects
  remain intact. Future allowed styles can omit a dash template and use this fallback.

The authoring intent used the established sword grip and the
[BKA beginner reference](https://www.britishkendoassociation.com/wp-content/uploads/2020/11/beginnersbooklet2014.pdf)
as a grip sanity check, not as a claim that the stylized dash is a kendo technique.

## Verification and files

171 production regression assertions passed in one-client Server context: match
59, ball 32, actors 22, spatial 25, charge intent 16 and contact timing 17. Eight
new running-contact/carrier checks passed, including single-hit consumption,
late arrival within the window, rejection after expiry, speed restoration and
phase freezing. Final timing 17 was rerun after the expiry correction.

22 live client checks used real style/dash requests, observed 13–14 authored posed
joints, each style's own VFX and recovery. Temporarily hiding the client copy of
Water's dash proved neutral fallback selection and creation; its name was restored.
The last easing correction was subsequently verified against all 70 exported joint
poses: maximum matrix component error 1.788e-7 against the original 1e-5 tolerance.
The initial relative-axis-angle assertion and prematurely attempted GIF encoding
are retained as limitations in the evidence, not reported as successful tests.

All 21 installed sources compile; all seven changed/new sources match disk.
Backups: ServerStorage.BladeStrikersArchive.BeforeChaseDash20261031 and
exports/qa/backups/pre-chase-dash-2026-10-31.json. Original VFX count remains 3,839.
Temporary QA scripts were removed and Play ended in Edit mode after restoring two
bots. No publishing or multi-client launch. Cloud save/reopen is not yet claimed.

New authored files: assets/animations/Dash/dash.json, Dash.blend, Dash.gif,
gif-verification.png, render-report.json and build.luau. Exportable Studio sequence:
ReplicatedStorage.BladeStrikersAssets.DashAnimations.BladeStriker_Dash. Gameplay
uses BladeStrikersDashPose's exact FK sampler, so it needs no new uploaded asset ID.
The full-body dash targets R15; lightweight R6 practice bots keep their procedural
animation. Source scripts: tools/author_dash.py and tools/render_dash.py. New checks:
tools/verify_running_challenges.luau and tools/qa/ChaseDashClient.client.luau.

Evidence: exports/qa/chase-dash-2026-10-31.json. Next: user feedback on moving
slash connection, pursuit balance and dash appearance; real-client latency tests
remain separate. Prototype numbers are adjustable, not final balance decisions.

Vault sources read: AI Instructions, Home, Master Index, recent Development Log, project current state, README, gameplay, VFX catalog, systems, implementation, known issues and backlog; maintenance/session/decision conventions already read. Related: [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]]; [[01 - Game Projects/ANIME SOCCER/PROTOTYPE BACKLOG]]; [[01 - Game Projects/ANIME SOCCER/KNOWN ISSUES]]. Source: user feedback in this chat and inspected code/render/runtime evidence.
