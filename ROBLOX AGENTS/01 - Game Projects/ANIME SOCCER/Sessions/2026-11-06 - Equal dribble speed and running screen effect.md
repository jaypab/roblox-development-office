# Running speed and screen effect — 6 November 2026

User approved matching normal running and dribbling at32studs/second, with Heart
Surge boosting both to48 for the existing40seconds. Newest live PrototypeSettings
was captured before editing; only DribbleWalkSpeed changed27 ->32. PlayerService
already multiplies whichever base applies by the existing server-clamped1.5boost.
No new speed input/remotes, ball physics, shot tuning, animation IDs or rarity rules.

The running presentation uses32 outward-moving white/cyan streaks at the screen
edges, faint edge tint, smooth onset/fade and longer/faster/stronger lines during
Heart Surge. The center remains clear for the ball/aim guide. It uses no camera
FOV changes, blur, shaking, extra images or particle textures. Existing dash,
style, sword, skill, Sound slash and Shockwave effects remain separate.

## Native editable UI and sources

Native tree: `StarterGui.BladeStrikersRunSpeed.Motion`, with32 Streak frames,
their SoftEnds gradients and four edge gradients.75nodes total. DisplayOrder2
keeps the overlay below HUD10 and all menus. ResetOnSpawn=false. It starts hidden.
RayX/RayY/Phase attributes and native size/opacity/color properties can be refined
in Studio. This is an overlay, not a scripted replacement for the existing HUD.

`src/Shared/RunScreenConfig.luau` contains presentation speed thresholds, intensity,
blend times and travel/length settings. `RunScreenRules.luau` contains pure scalar
intensity/fade rules. `src/Client/RunScreenFX.luau` reads local grounded movement,
updates the existing frames and suppresses for Reduced Effects, lost focus,
menus/text entry, death, camera cutscenes, dash/knockback/freeze and non-running
states. `RunScreen.client.luau` starts it independently of other client systems.
No GUI instances are created per animation frame. Explicit Stop disconnects the
controller and hides its canvas.

`tools/build_run_screen.py` emits one resolved tree, a native Luau builder, Rojo
model JSON and transparent PNG probe under `assets/ui/RunSpeed/`. The75-node
resolved/native/model structures were counted and compared. Native screenshots
are ground truth; the local probe approximates gradient rendering.

The first native check found that the existing admin ScreenGui keeps its launcher
enabled even while its panel is closed. Testing ScreenGui.Enabled alone would
suppress the speed effect permanently for authorized accounts. The correction
tests CanvasFrame.Panel.Visible for this GUI. Other actual menu screens keep
their existing Enabled semantics. Three native isolated regression cases cover
closed launcher, open panel and disabled screen.

## Evidence and status

Initial installation backed up PrototypeSettings under
`ServerStorage.BladeStrikersArchive.RunFeel20261106`, guarded the exact newest
settings, movement implementation and Heart Surge config, and added the native
GUI plus four new controller/config/rule sources.170 active sources compiled with
zero errors. Existing3857VFX descendants retained. GUI total14 ->15; no existing
GUI rewritten. Original source captures are in `exports/qa/run-screen/`.

Initial186 isolated checks passed: actual production movement calculations32/32,
boost48/48, existing boost cap and kickoff freeze, intensity at normal/boost speed,
idle/airborne/nonfinite/frozen suppression, fade at30/60/120Hz, native nodes,
input transparency, instance reuse and hard hide. The later admin correction
adds three regression cases. The final proposed sources pass all189checks.
User authorized one final restart for this correction; the earlier controller is
preserved as BeforeAdminLauncherCorrection in the same archive. Five final source
readbacks match disk; the patched controller compiled before restart.

Eight one-client native overlay checks passed:32streaks/gradients replicated,
visible normal intensity, actual outward position change, longer boosted lines,
390x844 portrait canvas, immediate hard hide, stable instance count and unchanged
camera FOV. Phase-frozen normal and boost overlays were reviewed in the actual
1668x753viewport over gameplay, captures `run-speed-normal-native` and
`run-speed-heart-surge-native`. These were isolated cosmetic preview clones;
they do not prove a continuous natural-running input session. The previews and
temporary QA scripts were explicitly removed.

A read-only ordinary server script used the running game's actual settings and
production movement method:32run/32dribble/48boosted run/48boosted dribble. Actual
Humanoid was0when sampled during a frozen phase, then32in a subsequent native
client sample. No real ball ownership, equipped skill, profile fields or input
were changed to force a speed test. User continued using practice/admin controls.

After the approved final restart, passive observation of real local input found
31.999998studs/second, actual Humanoid32, overlay intensity0.6799999 and the admin
panel closed. The overlay was actually visible. Temporarily setting the existing
local-only BSReducedEffects attribute hid the actual overlay; restoring its prior
value brought it back while movement continued. Personal-settings JSON stayed
byte-identical; the temporary attribute was restored. A later actual server sample
confirmed the real player possessed the ball with ActualMovement=48 and
Humanoid.WalkSpeed=48 during their boost. These samples were user-driven, not an
agent-injected movement/skill cast. No native keyboard/mouse input was needed.

Three additional native lifecycle checks pass for the corrected controller:
start on a disabled isolated overlay, stop/hide, restart/stop. All private overlay
clones and temporary client/server scripts were explicitly removed. The actual
StarterGui/PlayerGui overlay remains, and the user's practice session stays running.

No multiple local clients, performance benchmark, real mobile-device acceptance,
game publication or cloud-save completion claim. Reduced Effects is wired to the
existing personal-setting change signal and legacy attribute; private rules and
hard-hide and real-running local-attribute suppression/restoration tested. A click
through the persisted Settings menu was not performed, preserving the user's saved
preferences. Full report: `exports/qa/run-screen/verification.json`.


[[01 - Game Projects/ANIME SOCCER/CURRENT STATE]]
