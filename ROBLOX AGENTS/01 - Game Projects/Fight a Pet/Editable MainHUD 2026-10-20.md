---
project: Fight a Pet
type: implementation
status: verified-local
updated: 2026-10-20
---

# Editable MainHUD — 2026-10-20

The main HUD is now a saved ScreenGui in the connected Fight a Pet Studio Edit model. The controller binds its existing objects instead of constructing the static layout. Studio is left in Edit mode with HUDZones selected. Not published.

## Editing in Studio

1. Stop Play, then open **StarterGui → MainHUD → HUDZones**.
2. Select a Frame and edit Position, Size, AnchorPoint, colors or child styling in Properties. TopCenter contains Coins/Power/Stage; LeftSide contains the four menu buttons; BottomLeft holds income/luck; BottomCenter holds the pet slot; RightSide holds daily/quests/spin. PetHealth, HatchButton and DismountButton are also here.
3. Children inside UIGridLayout/UIListLayout are arranged by their layout component. Move/resize the parent Frame or adjust CellSize, CellPadding, Padding and LayoutOrder to change these groups.
4. StoreMenu and SettingsMenu are saved under **MainHUD → ResponsiveRoot**. Set their Visible property temporarily to preview/edit, then return it to false.
5. Save the place normally. Play uses a clone under PlayerGui; changes to that runtime clone disappear when Play stops. Keep the saved object names/hierarchy so the controller can find its buttons and readouts.

The controller still updates live values, HP fill, run visibility, pet thumbnails/follower slots and button actions. These dynamic values change during gameplay. MainHUD.ResetOnSpawn=false is retained. Saved desktop positions and sizes are the responsive baseline; portrait changes are relative to those edits. The AutoPortraitLayout BoolValue can disable the extra portrait widening, while normal modal scaling remains. Inventory, hatch, merchant and other feature popup layouts continue to be constructed by their own controllers; this migration covers the main HUD plus Store/Settings.

## Workspace/build files

- src/DungeonHUDController.luau binds the saved layout, attaches events once and preserves the authored mount-slot size when no followers exist. The old static constructor is removed from runtime.
- references/MainHUD-template.json is the exported 236-instance Studio layout snapshot. references/hud-before-editable.luau preserves the original constructor.
- tools/export_editable_hud.luau exports the current Studio StarterGui template. Refresh the JSON snapshot after subsequent Studio layout edits before rebuilding from workspace sources; the build does not read the open Studio session automatically.
- tools/build_place.py includes the template in build/fightApet-current.rbxl (16,281 instances; 89 packaged/verified production sources). tools/build_hud_model.py also produces build/MainHUD.rbxm as a standalone model backup. The original root place is preserved.
- tools/pack_pet.py now supports the required GUI wire types, gradients/fonts and string attributes. Format reference checked 2026-10-20: https://github.com/rojo-rbx/rbx-dom/blob/master/docs/binary.md and the maintainer's rbx_binary text_deserializer.rs.

## Verification

- tests/editable-hud-regression-results.json: 87 checks passed in a real client LocalScript, including imported icons/fonts, live formatted values, run actions, follower generation/removal and all five zone bounds at viewport 987×441. Temporary client snapshots were restored; no account mutations.
- Actual virtual mouse clicks opened Store, Settings and Pet Index; the attack-ring toggle changed OFF and back ON and its label updated. No purchase/grant/reset actions were performed.
- tests/editable-hud-persistence-results.json: 12 checks passed after editing the saved template and restarting Play. Edited caption, top position/size, left position and mount-slot width survived initialization, resize and state refresh. Repeat Init retained one HUD and one menu event. ResetOnSpawn configuration checked; an actual character respawn was not performed. A duplicate constructor event found during the first test was removed and the retest passed.
- All temporary layout edits were restored, test LocalScripts disappeared on Stop, and Edit screenshot visibly showed the complete saved HUD. The current controller's normalized Studio/workspace source hash matches (1932594722).
- tests/editable-hud-build-results.json: 952 checks across both binary artifacts validate the hierarchy and independently decoded UDim2/FontFace values against the Studio export. Native reopening of the binary artifact is not claimed; LoadLocalAsset was unavailable to the tool's execution capability.

Consulted vault: AI Instructions, Home, Master Index, recent Development Log, Fight a Pet Project Overview, Current Development State, Technical Decisions and UI and HUD Inventory. Updated the relevant project notes/log and linked this implementation. Remaining acceptance: user's visual edits and broader device review. No publication.
