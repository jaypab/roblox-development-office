# Ball visibility and Frost readability — 7 November 2026

User requested a visible ball while loose/dribbled amid VFX and less bright Frost.
Upgraded the existing BallSkinService outline: enabled in Edit and Play, AlwaysOnTop,
opaque warm-gold edge, subtle0.88-transparency dark fill. Added one small always-on-top
world-sized BillboardGui ring with gold stroke/dark edge, directly adorning MatchBall.
It follows welded dribble/run/jump/dash with no heartbeat code, physics or new remotes.
Skin switches recreate exactly one outline/ring, retaining existing skin geometry.
AlwaysOnTop makes the indicator trackable through action VFX and scene occluders.

Only Frost settings changed: brightness2.8→1.8, color-correction contrast0.15→0.04
and brightness0.05→-0.025, bloom0.7→0.12 with threshold2.0, specular0.9→0.35;
lower glare/sun rays/fog/reflections. Ice pitch darkened to115/170/193 with135/189/207
stripes; snow/rock toned down, cold arena style preserved. Non-Frost themes compare
identically against the live baseline. Changes apply when Frost is next selected.
Current Classic arena was not cycled/rebuilt; fresh Play uses updated module data.

47 isolated skin/theme checks passed: all six skins have valid persistent highlight
and ring for loose/owned states; collider size/frame/collision preserved. All seven
other theme records unchanged. Two changed sources compile; full active compile
result is recorded in exports/qa/ball-visibility/verification.json. Classic Edit
screenshot reviewed. Moving dribble/heavy VFX and full Frost lighting review remain
with user, no native Play launched by agent. No profiles, multi-client test or publish.
Backup BladeStrikersArchive.BallVisibility20261107; imported assets/VFX preserved.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
