# Saved personal settings — 4 November 2026

User requested player-modifiable settings that cannot change other players'
preferences, then selected Music/SFX volume, Reduced Effects and Camera Shake in
addition to hints. Implemented five settings in the existing styled Settings page:

| Preference | Values | Default |
| --- | --- | --- |
| Control hints | ON/OFF | ON |
| Music volume | 0–100%, 10% buttons | 100% |
| Sound effects | 0–100%, 10% buttons | 100% |
| Reduced effects | ON/OFF | OFF |
| Camera shake | ON/OFF | ON |

Settings rows scroll above the preserved five key/action cards. Actual existing
ToggleHints object/binding retained, now sent through the validated personal
setting route. Values/colors reflect server-published profile preferences.

## Isolation and saving

The Setting action accepts only Key/Value and uses the sender supplied by Roblox
OnServerEvent. No target player/global settings parameter exists. Five keys and
their types/ranges are whitelisted by PersonalSettingsRules; movement, economy,
permissions and equipment keys are rejected. Each player profile owns an independent
Settings table. Old profiles get additive defaults; invalid cosmetic fields fall
back individually without making the player's otherwise valid inventory unreadable.
The existing60-second autosave and shutdown/leave save persist preferences.

On each client only, PersonalSettings routes active Workspace/PlayerGui/SoundService
sounds to local music/SFX SoundGroups. Original sound volumes remain, with a0–1
group multiplier. Music is identified by BSAudioKind=Music or music/BGM names;
other active sounds use SFX. No new music track is added; no background music was
present in the inspected session. Future tagged/named music uses the same setting.
Original templates in ReplicatedStorage/StarterGui are not modified by the client.

Reduced Effects hides decorative ParticleEmitter, Beam and Trail visuals for this
viewer, including new instances, using reversible local transparency overrides.
Slash geometry, physics, contacts and action rules remain. Camera Shake gates the
existing donation cosmetic shake and stops its local CameraOffset when disabled;
it does not alter another player's camera. BSHideControlHints derives from this
player's saved preference. Each application reads LocalPlayer only.

## Actual evidence

-31 private checks with two actor/profile records prove independent defaults,
  settings, published attributes and fake-store reloads; reject invalid volume,
  unknown/economy/speed keys and unavailable-profile mutation. No real multiplayer
  launch: this is isolation logic proof, not network concurrency evidence.
-55 profile foundation regressions pass.117 project scripts compile;8 source
  payloads checked against live sources and staged/compiled before guarded install.
  An initial exact guard differed only in line endings, confirmed by diff; normalized
  comparison staged the exact actual source for final guards. Newer AdminEconomy
  integration was preserved.
-Native music minus changed80→70 and local group0.8→0.7; plus restored80. Native
  Settings UI showed percentages. A direct own-player request set SFX90 and group0.9.
  Earlier offscreen SFX click could not establish an exact target; it is not used
  as the SFX behavior proof. Final native SFX plus restored the test value to100.
-Disposable local emitter probe with transparency0.25 became1 with Reduced Effects
  and returned0.25 when disabled. Probe destroyed. CameraShake false published to
  this player; the existing shake loop is guarded in source. No real donation was
  triggered solely to test shake.
-All inspected settings labels fitted; native screenshot reviewed after assets
  loaded. Scrolling reaches Camera Shake and the control guide. User interactions
  occurred concurrently: Music80/ReducedEffectsON were observed and preserved.
-Stopped and started a fresh one-client session: real Studio cloud loaded all five
  saved preferences (Music80/SFX90/ReducedON/ShakeON/HintsON), and UI/local groups
  matched. No local seed/restore was used on reload. Intermediate uncached Edit
  read was unreachable, so it is not claimed as lock-release proof. The successful
  fresh cloud load is the persistence evidence. Restored temporary SFX test90→100
  through normal UI afterward; normal autosave/leave saving remains active.

Backups: BladeStrikersArchive.BeforePersonalSettings20261104. New sources:
Shared/PersonalSettingsRules.luau, Client/PersonalSettings.luau. Existing profile,
rules, Game, Controller, MenuController and donation camera sources merged from
live baselines. Evidence exports/qa/personal-settings. No production-store access,
publishing, coins/items/spins/grants, extra local clients or API setting changes.
Studio remains Play with Settings open. Mobile/gamepad and real concurrent-client
testing remain unverified.
