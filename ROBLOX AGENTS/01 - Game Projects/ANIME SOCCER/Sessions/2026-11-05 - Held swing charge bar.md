# Held-swing charge bar â€” 5 November 2026

The user reported the hold/shot bar remained empty. In the real PlayerGui,
ChargeFill and ChargeRail both had ZIndex0. The full-width opaque rail followed
the fill in sibling order, covering it. Controller already updates ChargeFill
from the existing ChargeInput amount each rendered frame.

The native-object repair sets ChargeFill.ZIndex to ChargeTrack.ZIndex+1,
leaves ChargeRail at ChargeTrack.ZIndex, and clips children to the track.
Both CanvasFrame and CompactLayout tracks receive the change. They remain
editable under StarterGui; no replacement ScreenGui or generated runtime layout.
Shot power, input bindings, charge duration and server validation are unchanged.

The frontend spec builder also emits z=1 for ChargeFill.
Adapter: tools/fix_charge_bar_layering.luau.

Installed both native StarterGui tracks after the user approved the restart.
Backup: ServerStorage.BladeStrikersArchive.ChargeBarLayering20261105 contains
the prior complete HUD. The adapter compiled before applying. No active controller,
animation, ball or skill source was replaced.

Fresh Play preserved fill ZIndex1 above rail ZIndex0 in both desktop and compact
trees. Real left-mouse input in one-client free practice drove the existing
controller: the observed fill grew through0.088,0.255,0.510,0.831,0.979 to1.0,
covering the full459.47-pixel track. Server BSCharging was true across52 observed
rendered frames. Full charge held until mouse-up; release cleared local fill to0
and server BSCharging tofalse. No controller input or charge method was replaced
for this verification. An initial short ring-buffer observer lost the hold sample
before inspection; the final aggregate observer retained the full event evidence.

Evidence: exports/qa/charge-bar-hold-evidence.json.
Observer: tools/qa/ChargeHUDProbe.client.luau.
Helpers removed; Studio returned to Waiting with bots off. No saved inventory,
coins, wins or settings were granted/reset. Only one client, no publication or
cloud-place-save claim. Compact layering is verified by native properties;
the held-input run used the desktop viewport.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
