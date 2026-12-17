---
type: source-analysis
scope: project
project: Annoy Your Mother
status: draft
created: 2026-11-25
updated: 2026-11-25
tags:
  - roblox
  - project/annoy-your-mother
---

# UI Template Selection

## Earlier assistant import recommendations (superseded as primary choice)
1. `C:/roblox stuff/assets/The HUD Kit is LIVE!  _ FREE Download.rbxm` — root ScreenGui MainHUD, 1,628 instances. Reuse currency counter, Settings and small buttons as visual sources. The pack includes seven script/module objects and unrelated demo shops/rewards/spins; no demo behavior is approved for this game.
2. `C:/roblox stuff/assets/UIverse Limited Store (Free).rbxm` — root Model UIverse Limited Store (Free), 204 instances. Its Store/Panel/Body/Cards has three authored card slots, useful for adapting cat selection or map-vote panels. These are store cards, not a ready-made voting system. It includes five script/module objects, including Installer and LimitedStoreDemo; these were identified, not executed.

Recommendation: import as separate original reference models for inspection; do not install/enable the demo gameplay merely to preview the artwork. Studio rendering and integration must be checked after import. No import or Studio write was performed by this task.

## Other candidates inspected
Binary RBXM inspection decoded saved instance names/classes, text and hierarchy; no contained script executed. This is structural evidence, not an appearance or runtime certification.

| File | Instances | Script/module objects |
| --- | --- | --- |
| The HUD Kit is LIVE!  _ FREE Download.rbxm | 1628 | 7 |
| UIverse Ready to Use HUD Kit Free.rbxm | 2067 | 18 |
| UIverse Limited Store (Free).rbxm | 204 | 5 |
| UIverse Main Menu.rbxm | 157 | 4 |
| Shop Index UI [FREE].rbxm | 104 | 24 |

The Ready to Use HUD Kit includes StarterGui, ReplicatedStorage, ServerScriptService and Workspace demo content; the smaller standalone MainHUD was the earlier assistant recommendation; the user now selected UIverse UI Pack instead. Main Menu is unnecessary for the already-selected walkable lobby. Shop Index consists mainly of decorated buttons and effect scripts. Inspection details: [[01 - Game Projects/Annoy Your Mother/Concept Art/2026-11-25-v1/ui-template-inspection.json]]. No complete script security review was performed.

## Icon shortlist from the supplied local pack
| Use | Exact local file |
| --- | --- |
| Coins | `C:/roblox stuff/assets/UI Icon Pack/01 Currency/Coins/Coin_Flat_White.png` |
| Cats/collection | `C:/roblox stuff/assets/UI Icon Pack/05 Menu Buttons/Pets/Paw_Flat_White.png` |
| Settings | `C:/roblox stuff/assets/UI Icon Pack/05 Menu Buttons/Settings/Settings_Bold.png` |
| Capture protection | `C:/roblox stuff/assets/UI Icon Pack/07 Items/Shields/Shield_Flat_White.png` |
| Interact | `C:/roblox stuff/assets/UI Icon Pack/06 Controls & Actions/Cursor_Hand_Bold.png` |
| Back | `C:/roblox stuff/assets/UI Icon Pack/06 Controls & Actions/Arrow_Back_Bold.png` |

These existing icons cover the immediate generic symbols. Use the pack's Keyboard Keys variants once actual input mapping is decided. No new icon generation or upload is needed yet; icon runtime asset IDs are not established. Pack README and file tree were inspected; only the stated rank/keyboard subfolders carry the README's CC0 attribution, so no blanket license claim is made for the whole pack.

## HUD and voting application
Confirmed references: minimal edge HUD and thumbnail-card map voting. Proposed HUD arrangement: phase/cycle/timer and anger at top; compact coins/XP and optional controls at edges; ability cooldowns/role action near the bottom; contextual rescue progress. Exact placements, mobile/controller variants, any noise readout and vote candidates/countdown/tie rules remain unapproved.

[[01 - Game Projects/Annoy Your Mother/Visual References and Concepts]] · [[01 - Game Projects/Annoy Your Mother/UI UX Documentation]] · [[01 - Game Projects/Annoy Your Mother/Asset Index]].

## Current user-selected template

User selected **UIverse UI Pack** and reports it is already imported. This supersedes the assistant's recommendation to prefer the standalone MainHUD pack. The previously inspected local UIverse Ready to Use HUD Kit Free.rbxm has root Model UIverse UI Pack; the exact live imported instance/version is not independently verified. On this task Studio MCP list_roblox_studios returned an empty studios array. No live UI tree, imported scripts or runtime behavior inspected; no Studio modifications.

Reuse the selected pack as the visual source while adapting to the confirmed minimal gameplay HUD and map-vote references. Selecting a pack does not approve its demo currencies, spins, leaderboards or installers. The Limited Store pack is optional reference material, not a required second import. Current selection requires no further template import request.

## Live import presence now verified

Studio connection verified on 25 November 2026: place **Annoy your mom**, place ID **105169976116855**, universe ID **10778948306**, mode **Edit**. Successful read-only state/tree/property probes. Found `Workspace.Cat`, `Workspace.UIverse UI Pack` and `Workspace.UIverse Limited Store (Free)`. Current screenshot visually shows a white four-legged cat model on the baseplate; no camera, selection, model or script changes were issued.

Cat inspection: R6-based Humanoid with Animator and HumanoidRootPart, nine BaseParts including ears/tail, six Motor6Ds, enabled Animate Script and nine Animation objects/references. No StarterPlayer.StarterCharacter assigned. No animation loading/playback, locomotion, multiplayer or gameplay tests. Existing animation references are not proof of correct cat movement.

UI import is now independently observed: both pack Models are in Workspace. StarterGui inspection showed no installed MainHUD; MainHUD and Roll remain within the imported UIverse pack's StarterGui folder. Import presence does not establish runtime installation or integration. Workspace tree query was limited to 90 results, so this was not a full-place audit.

No Studio modifications, Play/Stop, uploads, save or publish action. Observation summary (analyst-transcribed from tool results, not a raw whole-place export): [[01 - Game Projects/Annoy Your Mother/Research/2026-11-25 - Studio connection evidence.json]].

Earlier no-connection/import-unverified notes are historical. Selected pack is present; runtime installation/integration still pending.
