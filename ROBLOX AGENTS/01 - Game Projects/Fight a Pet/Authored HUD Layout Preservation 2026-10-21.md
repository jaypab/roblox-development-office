---
project: Fight a Pet
type: implementation
status: verified-layout
updated: 2026-10-21
---

# Authored HUD layout preservation

User reference: codex-clipboard-5ebd8bb6-8e2f-419e-8335-49efdf4119bf.png. Play must retain the compact editable HUD rather than enlarge it at startup.

## Change

FantasyHUDLayout now uses the saved HUDZones.HUDScale as its baseline (currently0.7). Desktop never scales above this baseline; tight safe viewports fit down relative to768x360. The logical canvas compensates for scale. Viewport changes retain the original baseline, avoiding cumulative shrinking. Removed unconditional BottomLeft repositioning. Runtime staff toggle uses the same compact0.7 baseline.

FantasyTheme.BindSaved preserves existing HUD descendants' Position, Size, AnchorPoint, Rotation, text sizing/wrapping and size constraints across skin binding. Material images/colors and live content continue updating. Popup layouts remain separate.

Saved StarterGui: TopCenter centered at12logical pixels from top; WorldStatus centered at92, below stats. MutationCoins at66% height and egg tracker at70%, left aligned. Corrected two stale text shadows. Matching fallback positions updated. Other authored frames retained.

At the supplied1542x756 reference size, baseline0.7 means approximately343px total stat width,59px buttons and350px health bar. Admin and Dismount remain conditional during Play; values reflect actual player state. Roblox's built-in top bar/insets remain runtime UI.

## Verification

Fresh normal Play:736 comparisons of authored descendant Position/Size/AnchorPoint/Rotation all match saved StarterGui (zero differences). Live rendered status begins3.768px below the stats at the current750x323 safe area; scale0.62805557. Runtime capture visually reviewed for compact HUD and separated location caption.

Saved-template resize probe:1542x756 ->0.7;1024x710 ->0.7;750x323 ->0.62805557; returning1542x756 ->0.7. This is a layout-function probe, not a native device certification or full desktop screenshot review.

All95 Studio Edit sources match packaged class, normalized UTF8 length and Adler32. Refreshed569-node HUD export, standalone build/MainHUD.rbxm and separate build/fightApet-current.rbxl (16620instances/95sources). Independent binary verification passed22896 authored property checks. Original root place was not overwritten and no publication performed.

Additional game-input attempts targeting Index and a modal Close did not resolve the intended modal state (Shop appeared/remained open). They are not counted as interaction passes; prior interaction coverage is not broadened by this layout change. No menu bindings changed here. Play was stopped, removing temporary runtime state. Normal passive progress occurred; no deliberate grant, reset, sale, craft, claim or hatch purchase was submitted.

Studio left in Edit. Edit permanent HUD frames under StarterGui.PlayerHudScreenGui.HUDZones; desktop Play now retains their saved geometry. HUDScale controls the authored overall size. Responsive popup controllers and live text/visibility remain dynamic.
