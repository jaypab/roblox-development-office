# Arena crowd and bot appearances — 6 November 2026

The user's 32 imported audience characters now populate all four arena stands.
480 decorative spectators replace the old block audience: 144 on each long stand
and 96 behind each goal. Every appearance is used 15 times. Cheer, Clap, Jump and
Wave each have 120 assigned seats, with varied playback phases/speeds. Existing
stadium geometry, support aisles, pitch, goals and surroundings are retained.

## Bot regression and repair

An initial attempt reused imported R6 bodies for playable bots. The user reported
sideways/fallen bots and missing running animation. That implementation was
replaced. Bots retain the existing proven R15 skeleton, original head/neck/root,
hip height, mass-bearing body, movement and animation systems. Only body colors,
face surfaces, clothing and safely rewelded accessories transfer from the imported
characters. Temporary arena uniforms still override clothing during matches.

The source RunAnimation and ActionAnimation modules were restored to the newest
captured pre-task baselines. Current uploaded run is 80176258903717; the existing
swing/hold/dash/jump and skill-release presentation are preserved. Crowd movement
does not replace player or bot movement tracks. A shuffled bag selects appearances
without repeats until all 32 have been used; no web call is made per spawn.

## Runtime and editable assets

* `src/Server/PracticeBots.luau`: appearance application added to existing R15 spawn.
* `src/Server/BotAudienceAvatars.luau`: appearance transfer and shuffle selection.
* `src/Client/ArenaCrowd.client.luau`: client-only decorative audience, streamed
  readiness, FK posing, distance/visibility budgets and score reaction.
* `src/Shared/CrowdConfig.luau`: prototype population/performance settings.
* `src/Shared/CrowdPose.luau`: generated exact-joint FK sampler for four loops.

`ReplicatedStorage.BladeStrikersAssets.AudienceCharacters` contains 32 sanitized
working copies. `Workspace.BladeStrikersWorld.ArenaAudienceSeats` is a persistent
streaming model with 480 editable nonphysical seat markers. Marker attributes
select Character, Clip, Phase, Speed and Stand. The source character models,
including their imported appearance, remain intact under
`ServerStorage.BladeStrikersArchive.ArenaCrowd20261105["Arena Audience"]`.
The old block spectators and previous script versions are also archived there.
Seven inert source snapshots remain under `ServerStorage.BSCrowdStage`; they are
backups, not running scripts. They were left in place while the user resumed a
match rather than interrupting that match for another Edit session.

Native editable KeyframeSequences in
`ReplicatedStorage.BladeStrikersAssets.CrowdAnimations` are Audience_Cheer (2.4s),
Audience_Clap (1.2s), Audience_Jump (1.6s), Audience_Wave (2s). All loop at Idle
priority. Runtime uses the same resolved pose data directly, so these crowd clips
need no uploaded animation IDs. No IDs were invented or published.

Authoring inputs, exact rig probe, seating plan, resolved poses, Blender file,
front/rear renders, contact sheet and decoded GIF verification are in
`assets/animations/Crowd`. Rebuild tools are `tools/build_crowd_assets.py`,
`tools/render_crowd.py` and `tools/finish_crowd_render.py`.
`tools/prepare_crowd.py` is a session-specific staging tool against the captured
baseline, not a general installer to rerun over future live changes.

## Appearance and performance safeguards

Crowd characters are local anchored visual models. Their local Humanoids have
EvaluateStateMachine disabled, retained only to render classic clothing. All
4,155 visual parts are noncolliding, nontouching and nonquerying, and none are
server-simulated actors. Engine Humanoid setup restored Torso collision in the
first check; a property guard now keeps those 480 torsos nonphysical as well.

Population builds four characters per frame. At most 72 visible nearby fans are
animated, at 24fps nearby or 12fps farther away. Reduced Effects lowers the budget
to 24. Others retain a varied static celebration pose. Imported originals contain
no executing code in the runtime copies. The client waits for all markers and
template descendants before building; an initial child-replication race that
produced an empty crowd was caught and repaired.

Seven unavailable clothing references and three invalid accessory texture
references were replaced only in working copies. Existing approved red/blue
jersey textures provide clothing fallback; invalid hair/glasses textures use
their existing plain part colors. Originals plus the ten pre-fallback objects
are backed up. See `exports/qa/crowd/textureRepair.json` for exact replacements.

## Actual verification

* Pre-restart Edit compilation: 148 active sources, zero compilation errors.
* Final live readback: all seven staged/runtime source files match the final disk
  sources. The two existing animation modules equal their captured baselines.
* Asset/layout/FK checks: 46,985 passed, zero failures; includes 32 valid R6 crowd
  templates, connected joints, finite poses, loop seams, supported seats outside
  the field, all four stands, balanced appearance/clip coverage and 64 selections.
* Appearance transfer: all 32 imported appearances apply to an isolated copy of
  the actual R15 character while retaining the same root, head, size and hip height.
* One-client/two-bot practice fixture: 30 checks passed. Both R15 bots had distinct
  imported appearances, complete 17-joint sets and server-owned physics. Across
  192 samples each over 18 seconds of natural AI, neither fell, ragdolled, sat or
  entered PlatformStand. Minimum root-up Y was 0.99999946 and 0.99999982.
* Client observer: actual run track loaded for both bots, with 377 and 432 playing
  frames; leg pitch changed. Charge/Hold, Strike, Control, Dash and Jump presentation
  were observed. Server tests confirmed real ball control/release, directional
  dash, jumping and upright landing.
* Wallet/equipped-skill check: 51,248 coins, commerce sequence 39 and LoveBoost
  unchanged before/after the fixture. No purchases, grants, daily claims or
  profile resets were performed by the checks. Later user activity is independent.
* Crowd live check: 489 checks passed; all 480 spectators built, every one of the
  4,155 parts nonphysical, all four loops changed pose, normal budget 72 and Reduced
  Effects budget 24. No audience visual folder exists on the server.
* Script timing during the short controlled crowd check: rolling average
  1.02–1.82ms per update and observed peak 8.97ms. These are crowd-script timings,
  not a total frame-rate benchmark or a guarantee for mobile/low-end hardware.
* Blender contact sheet/GIF reviewed from two views; clap hands meet (minimum gap
  about 0.0025 studs), jump peaks at 0.9 studs, loop seam corrected. Live arena
  capture `audience-r15-bots-running-final` shows upright bot bodies and populated
  stands. Later camera checks were affected by resumed user gameplay and are not
  counted as controlled close-up evidence.
* 32 originals, 48 sword templates and 3,839 VFX descendants retained. Test helper
  scripts removed. Camera and temporary Reduced Effects attribute restored.

No multiplayer/local-client concurrency test, low-end/mobile benchmark or full
theme-by-theme visual acceptance was performed. The common four-stand layout is
covered by geometric checks. No official reward/match rules were changed, no
multiple local clients were launched, and no game publication or cloud-save
completion is claimed. The user's resumed match was left running.

Raw reports: `exports/qa/crowd/`. Animation preview:
`assets/animations/Crowd/render/crowd-loops.gif`.


[[01 - Game Projects/ANIME SOCCER/CURRENT STATE]]
