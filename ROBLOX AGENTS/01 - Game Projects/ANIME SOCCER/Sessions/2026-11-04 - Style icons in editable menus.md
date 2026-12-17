---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-11-04
updated: 2026-11-04
---

# Style icon installation — 4 November 2026

User selected Fire concept 2 / Inferno Slash, requested matching art for all styles, corrected Butter to gold and black, then authorized applying the artwork to Studio. Target place: 98732023665160. Built-in image_gen authored the art; Studio MCP uploaded 15 Image assets to jayycreation (11762459807). Marketplace inspection confirmed Image type 1 and that creator for the sampled Fire, Water and Beast uploads.

Installed 30 native editable StyleIcon ImageLabels, one per style on each of the Backpack Styles and Shop Styles pages. The existing animated avatar preview and named PreviewStyle/Action buttons remain. No runtime source was replaced. Layout is a square 84px thumbnail at the left, followed by the style name/description; the existing equip/buy button keeps its original position. Butter's heading is gold.

Editable paths:

- StarterGui.BladeStrikersMenus.CanvasFrame.MenuShell.Face.MenuContent.StylesPage.Styles.<Style>.StyleIcon
- StarterGui.BladeStrikersMenus.CanvasFrame.MenuShell.Face.MenuContent.ShopStylesPage.Styles.<Style>.StyleIcon
- ReplicatedStorage.BladeStrikersAssets.GUI.StyleIcons.<Style> contains reusable native source images.
- ServerStorage.BladeStrikersArchive.BeforeStyleIcons20261104 contains the prior menu GUI.

Project files: assets/ui/StyleIcons/InfernoSet-v1/roblox-asset-ids.json (all 15 IDs), manifest.json (prompts and source provenance), individual PNGs, review sheets; tools/install_style_icons.luau (guarded edit-time builder); exports/qa/backups/style-icons-before-20261104.json (inspected source/layout baseline); exports/qa/style-icons-install-20261104.json (actual evidence).

Validation: all 15/15 catalog IDs have saved 1254-square PNGs with verified byte-identical copies and checksums. The Edit builder compiled and installed after live source/layout guards passed. 120 Edit image/control/non-overlap assertions and 120 one-client image/bounds/owned-filter assertions passed. All 15 shop icons reported ImageLabel.IsLoaded=true. Actual Studio screenshots showed Thunder, Lightning, Mist and both Moon icons beside their names, plus the existing avatar slash preview. Initial preload failures resolved after opening the rendered client menu; assets were not re-uploaded. The runtime native-image mappings also match the reusable source library.

The initial native click probes did not reliably select their intended row while menus were being navigated, so those probes are not evidence of exact selection-button behavior. Purchase/grant tests were unnecessary and not performed; native buttons/controller sources are unchanged. The two inspected MenuController/Frontend sources matched their pre-install live baseline after installation. StudioQAStoreName remains BladeStrikersQA_StudioDevelopment_v1; no profile mode/API setting was changed. No temporary preview objects remain. The temporary localhost-only PNG upload server was stopped.

Last observed mode: single-client Play for user review. The editable GUI installation was performed in Edit before that Play session. No multiclient launch, gameplay/VFX/price change, real purchase, game publication or independently verified cloud place save. Roblox moderation/access may still affect asset availability outside this checked account/session; no claim of multi-account or published-game verification.


Related: [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]], [[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]].


## Spin-wheel artwork follow-up

# Spin wheel Sickles artwork — 4 November 2026

Applied the existing Sickles style image rbxassetid://117282334818489 to Reward8 on both StarterGui.BladeStrikersFreeSpin.Panel.Wheel.Spinner and Workspace.BladeStrikersWorld.Lobby.FreeSpinStation.WheelFace.WheelArtwork.Wheel.Spinner. The new native StyleIcon is editable, square, and rotates with its existing reward tile. The old STYLE glyph remains hidden; the SICKLES label is retained. Original menu and world SurfaceGui archived under ServerStorage.BladeStrikersArchive.BeforeSpinStyleIcon20261104. Disk builder: tools/install_spin_style_icon.luau; baseline: exports/qa/backups/spin-style-icon-before-20261104.json.

The guarded Edit-only builder compiled and installed two icons. After one single-client restart, both actual client ImageLabels reported IsLoaded=true and their expected ID; both placeholder glyphs were hidden and SICKLES labels remained. FreeSpinConfig and BladeStrikersFreeSpin controller sources remained byte-identical to the inspected live baseline. The player's Studio cloud inventory retained 100 coins, spin sequence2 and its existing cooldown; no test spin, rewards or ownership changes were issued. User confirmed, "nice applied now thanks". Studio remains Play for user review; no publish or cloud place-save completion claim.

