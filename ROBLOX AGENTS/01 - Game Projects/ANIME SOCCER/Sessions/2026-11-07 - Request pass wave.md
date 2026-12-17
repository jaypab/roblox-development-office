# Request Pass - 7 November 2026

User requested the reference's raised-hand ball-request wave on R and subsequently
confirmed the installed in-game appearance: "all goods btw alr checked it".

R is the default BindRequestPass setting, with rebinding/reset support using the
existing Settings menu. The server accepts requests only from a connected, living,
position-valid active participant (including private Practice Coach sessions),
without the ball or a conflicting charge/strike/dash/skill action. Four-second
cooldown. Existing Effect transport delivers the approved request to the requester
and active human teammates only; private rooms deliver to their owner. It does
not choose a pass target, force a teammate/bot pass or change possession/physics.

The authored 1.5-second wave uses only torso, neck and right-arm joints. Run/legs
remain active; charging, strikes, dashes and skills take precedence. The sword
stays at the waist during the wave, including when running. A teal PASS callout
lasts 2.5 seconds and fades. Editable callout template:
ReplicatedStorage.BladeStrikers.PassRequestBillboard. Editable binding card:
StarterGui.BladeStrikersMenus SettingsPage / ControlsGuide / ControlCard8.
HUD control hint includes the current request binding.

## Animation and changes

BladeStriker_RequestPass is authored as JSON, Blender Action and KeyframeSequence.
Runtime uses the existing client pose sampler on each approved viewer, so it
requires no invented or published animation ID. Exported sequence lives in
ReplicatedStorage.BladeStrikersAssets.CharacterAnimations for later editor use.
Data/render/GIF assets: assets/animations/RequestPass. Tools author_pass_wave.py,
render_pass_wave.py, preview_pass_wave.py and export_pass_wave.py reproduce it.

New modules: PassRequestConfig, PassRequestService, PassRequestPose,
PassRequestVisual. Changed: Game, Controller, ActionAnimation, Effects,
SwordCarry, PersonalSettingsRules and MenuController. UI installer:
tools/install_pass_request_ui.luau. Originals and Settings UI archived under
ServerStorage.BladeStrikersArchive.RequestPass20261107. Fresh live baselines were
compared to disk and guarded before installation; concurrent ArenaTravel changes
in other sources were preserved.

## Evidence and limits

Blender rendered 46 frames from two angles. Contact sheet, reference comparison
and decoded finished GIF were visually inspected. Final pose raises the hand
clearer above the head than the first preview. Maximum FK anchor error was
1.23e-7 studs; foot displacement zero. Nine keys, five upper-body joints; rigid
rotation and identity start/end checks passed.

Native one-client tests passed waiting rejection, acceptance, cooldown repeat
rejection, unchanged root/ball on request, holder/charge/freeze rejection and
private Practice Coach acceptance. Initial test requested before asynchronous
arena travel finished; corrected test waits for actual arrival and passed.
Real keyboard R produced the PASS display. W+R showed movement and changing knee
animation. An independent native physical probe observed RequestPass with five
posed joints through the wave, shoulder angle up to 2.53 radians; screenshot and
user review confirmed the raised hand and clear callout. An earlier client QA
summary reported zero wave samples despite that independent probe; that summary
is not used as proof of wave playback. Other controls initially interrupted the
checks; the user paused them for the successful final review.

Seven changed and five new sources compiled before install. Tests are single
client; teammate delivery is implemented by server team filtering, but real
multi-client visibility has not been tested. No multiple local clients, purchases,
reward grants or publication. QA helpers removed after stopping Play.
