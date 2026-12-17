# Sound effects and background music — 6 November 2026

Implemented using the requested roblox-sfx skill. All 23 roles are filled by
free Creator Store assets, used by ID with no upload or quota. Candidate metadata,
credits, original duration claims, actual Studio measurements and final picks
are under `assets/audio/`. SoundBank is generated from the verified manifest.

## Installed behavior

- Lobby: Happy Song (APMOfficial), 168.036s, volume .16, looping.
- Arena: Into the Arena (APMOfficial), 208.511s, volume .14, looping.
- Arena crowd: Stadium Crowd 2 (ProSoundEffects), 51.424s, volume .10, looping.
- Local music crossfades when server phase/membership changes; no duplicate loops
  on score/phase publishes. Spectators retain lobby music.
- Spatial swing, real ball contact, control/receive, dash and jump cues observe
  existing server events. BallService emits Kick only after validated contact and
  velocity assignment, so an empty sword swing has no ball impact cue.
- All 15 current styles map to fire/water/electric/ice/claw/magic/whoosh accents;
  generic swings remain audible. Skill release/impact events have spatial cues.
- Kickoff countdown, whistle, goal cheer and victory/defeat cues follow match state.
- Existing menu buttons and menu opens play local interface cues. Daily/skill/style
  successes and completed free spins play reward cues. Existing sword/style reel
  TickSound, RollingSound and WinSound use verified roll/reward bank roles.
- Saved personal Music/SFX volume SoundGroups apply locally. Audio waits for
  PersonalSettings initialization before playback. No new settings UI or storage.
- One-shots capped at 24 with per-role/actor throttling, distance attenuation,
  invisible non-colliding local emitters and measured-duration cleanup.
  Missing audio fails inert. The stock avatar footstep system is retained.

Data: `src/Shared/SoundBank.luau`. Client helper: `src/Client/Sfx.luau`.
Observer: `src/Client/Audio.client.luau`. Server: BallService has one confirmed
contact event added to the newest live baseline. Sources compiled before guarded
installation. Originals (ball module and both roll GUIs) are retained under
`ServerStorage.BladeStrikersArchive.AudioFoundation20261106`.
Skill-generated install.lua/tour.lua and runtime helper are retained in assets/audio;
the game-specific Sfx helper adds bounded spatial playback, crossfades and settings
integration. Imported original donation audio was preserved outside this new bank.

## Actual evidence

Searched 115 initial and 220 refined candidates. Silent client probes measured
IsLoaded and TimeLength; selection gates use actual length, never listed duration.
Initial selection had missing match_music/reward roles and several game-rip
listings; refined searches filled all roles and replaced those picks. Full-length
APM tracks were explicitly chosen from measured candidates. Manifest has no holes.

Fresh one-client startup: all 23 bank roles loaded with lengths matching manifest
within .05s, preload completed. Lobby music IsPlaying true, TimePosition advanced
past 53s, grouped BSLocalMusic. Practice switched to only match_music and crowd,
both IsPlaying true and advancing. Actual bot practice naturally produced swing,
kick, control, dash, jump, fire, water, skill and goal events. No new audio errors
were present in the initial practice console. Later console included unrelated
KickoffRuntimeQA and non-bank asset 85675345100990 permission messages; no claim
that the entire game's console is globally clean.

Disposable server test used explicitly unrewarded practice phases for whistle,
victory, defeat and lobby transitions. Exact BSInventory bytes before/after matched.
Disposable native LocalScript played all 20 one-shot roles at muted local group
volume and checked IsPlaying/advancing TimePosition and SFX routing. All 20 passed.
All 23 actual template loads passed. Saved personal setting attribute was changed
on the client only for mute checks and restored exactly; both groups restored to
1, server's settings stayed Music100/SFX100. Missing-role playback returned nil.
Native backpack button produced click/open cues. Spatial carriers inspected as
transparent .05-stud anchored parts with collide/query/touch false.

Four changed/new sources compiled during installation. This established project
has no Rojo scaffold/toolchain; no claim of Rojo/Lune/Selene/StyLua gate results.
The roblox-sfx LOCAL.md is absent; setup skill instructions were already inspected;
the workflow used the detected Python and connected Studio, with no tool install.
Runtime tests passed in one client; bots are not network concurrency evidence.
Automatic probes prove engine loading/playback and routing, not subjective audio
quality or hearing through the user's speakers. User listening/taste review remains
available for mix/track changes. No new audio asset upload or place publication.

Own AudioRuntimeQA, AudioClientQA and silent SFXProbe helpers removed. Another
runtime QA/user session was active; left current Play running without stopping it.
Evidence: `exports/qa/audio/runtime-evidence.json`, bank manifest/probe reports and
`tools/qa/AudioRuntime.server.luau`, `tools/qa/AudioClient.client.luau`.

Engine references: https://create.roblox.com/docs/reference/engine/classes/Sound
and https://create.roblox.com/docs/reference/engine/classes/SoundGroup


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
