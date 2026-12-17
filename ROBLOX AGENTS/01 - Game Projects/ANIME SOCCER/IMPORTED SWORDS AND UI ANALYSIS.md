---
type: source-analysis
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# IMPORTED SWORDS AND UI ANALYSIS

## Outcome and scope
**Read-only analysis; no GUI tweaks, model moves, reward claims, purchases or game scripts written.** Current assets are useful presentation sources, not verified soccer/match/style/sword-crate implementations. Original source identity: connected Blade Strikers place ID `98732023665160`, Studio session `4275056d-3254-493a-b39c-0ab5f47ad361`, inspected 2026-10-30 (Asia/Manila). Local original filenames for these imports were not supplied and are **unknown**; exact original Instance paths below identify what was inspected. Similar local filenames found by search were not assumed to be matching sources.

Inspection began during a user-started Play session (Server summary), then Studio changed to Edit without an assistant mode-change call. The early runtime had only Soul_Grasper under Swords and HUD objects installed into runtime services. Later authored Edit state had **48 models** and the installer nested in MainHUD. These are distinct point-in-time observations, not proof of lost assets or persistence. Final state query was Edit. Initial unavailable-mode requests were rejected; no mode was forced.

## Catalog of actual target-place imports
| ID | Original Instance path | Type / observed content | Intended purpose | Adaptation / compatibility status |
| --- | --- | --- | --- | --- |
| ASSET-002 | `Workspace.Swords` | Folder, 48 Models, 933 descendants | Sword presentation and future crate rewards | Rarity/item config, grip/equip/inventory and aura/style compatibility needed; no Tool/combat script found |
| ASSET-003 | `StarterGui.Lootbox` | ScreenGui, 249 descendants, five crate cards, no LuaSourceContainers | Crate selection/buy/reward-odds presentation | UI only in inspected state; no crate handlers/drop table; original 3D crate source absent |
| ASSET-004 | `StarterGui.Roll` | ScreenGui, 168 descendants; five LocalScripts, one ModuleScript, three Sounds, one BindableEvent | User-selected crate-opening animation | Currently a local demo; real sword result/payment/ownership integration missing |
| ASSET-005 | `StarterGui.MainHUD` | ScreenGui, 1,627 descendants; four LocalScripts, two Scripts, one ModuleScript | Imported HUD to adapt after analysis | Simulator-specific template content and economy handlers; no soccer HUD/controller found |

All four original locations are within the authored Edit place. Source authors/licenses/import versions not established. They were already imported by the user; the assistant did not transfer them. Thirteen source snapshots and property/dependency JSONs are generated inspection evidence, not standalone original .rbxm exports. Cloud-save completion was not tested.

## Swords: structure and adaptation
48 top-level Models with PrimaryPart references; 92 BaseParts total (14 Parts, 78 MeshParts), 410 particle emitters, 94 Beams, 194 Attachments and 26 SurfaceAppearances. All 410 emitters are enabled in the snapshot. 91/92 BaseParts are unanchored; none collidable. Fifty inspected Weld/WeldConstraint objects had no missing endpoints. These are static observations, not proof of equipped behavior, performance or animation compatibility.

Names include swords, spears, scythes, axes and `Coal_Sphere`; this collection is broader than literal sword silhouettes. Names such as Ancient_Sword do not assign a rarity. Top-level Model attributes are empty; scanned descendant metadata consists of VFX/editor values and no rarity/price/tier/weight/damage/style fields. No sword rarity/drop table was found in the thirteen UI sources. No numerical tiers were invented.

The built-in auras may conflict visually with the player's chosen breathing/style. Decide later whether sword aura colors stay cosmetic, are restyled or are hidden while action VFX follow style. That is not resolved by the current chosen-style rule. Avoid equating one sword model to one breathing/style without a user decision.

| Snapshot item | Exact source name under Workspace.Swords | BaseParts | Emitters | Beams | PrimaryPart |
| --- | --- | ---: | ---: | ---: | --- |
| 01 | `Coal_Sphere` | 1 | 7 | 0 | `Workspace.Swords.Coal_Sphere.Main` |
| 02 | `Iron_Spear` | 1 | 7 | 1 | `Workspace.Swords.Iron_Spear.Main` |
| 03 | `Candy_Cane_Scythe` | 3 | 39 | 9 | `Workspace.Swords.Candy_Cane_Scythe.Main` |
| 04 | `Azure_Sovereign` | 1 | 5 | 1 | `Workspace.Swords.Azure_Sovereign.Main` |
| 05 | `Krampus_Battle_Axe` | 1 | 20 | 2 | `Workspace.Swords.Krampus_Battle_Axe.Main` |
| 06 | `Toilet_Sword` | 1 | 4 | 1 | `Workspace.Swords.Toilet_Sword.Main` |
| 07 | `Light_Sword` | 4 | 26 | 4 | `Workspace.Swords.Light_Sword.Main` |
| 08 | `Garden_Scythe` | 3 | 11 | 6 | `Workspace.Swords.Garden_Scythe.Main` |
| 09 | `World_Destroyer` | 1 | 11 | 0 | `Workspace.Swords.World_Destroyer.Main` |
| 10 | `Magma_Destroyer` | 12 | 25 | 9 | `Workspace.Swords.Magma_Destroyer.Main` |
| 11 | `Katana_Of_Deflection` | 1 | 16 | 0 | `Workspace.Swords.Katana_Of_Deflection.Main` |
| 12 | `Christmas_Tree_Sword` | 1 | 12 | 0 | `Workspace.Swords.Christmas_Tree_Sword.Main` |
| 13 | `Solar_Herald` | 1 | 5 | 1 | `Workspace.Swords.Solar_Herald.Main` |
| 14 | `Boneharvest_Reaper` | 1 | 7 | 3 | `Workspace.Swords.Boneharvest_Reaper.Main` |
| 15 | `Aurora_Blade` | 1 | 4 | 1 | `Workspace.Swords.Aurora_Blade.Main` |
| 16 | `Unbreakable_Sword` | 1 | 6 | 0 | `Workspace.Swords.Unbreakable_Sword.Main` |
| 17 | `Royal_Blade` | 1 | 7 | 1 | `Workspace.Swords.Royal_Blade.Main` |
| 18 | `Ancient_Sword` | 1 | 5 | 1 | `Workspace.Swords.Ancient_Sword.Main` |
| 19 | `Galastic_Spear` | 1 | 5 | 0 | `Workspace.Swords.Galastic_Spear.Main` |
| 20 | `Voidbane_Sword` | 1 | 7 | 3 | `Workspace.Swords.Voidbane_Sword.Main` |
| 21 | `Berserker_BattleAxe` | 1 | 7 | 2 | `Workspace.Swords.Berserker_BattleAxe.Main` |
| 22 | `Almighty_Sword` | 1 | 4 | 1 | `Workspace.Swords.Almighty_Sword.Main` |
| 23 | `Hasty_Blade` | 1 | 5 | 2 | `Workspace.Swords.Hasty_Blade.Main` |
| 24 | `Telanthric_Blade` | 1 | 4 | 0 | `Workspace.Swords.Telanthric_Blade.Main` |
| 25 | `Viking_Thunder_Axe` | 6 | 7 | 2 | `Workspace.Swords.Viking_Thunder_Axe.Main` |
| 26 | `Aetherblade` | 8 | 14 | 0 | `Workspace.Swords.Aetherblade.Main` |
| 27 | `Uranium_Sword` | 1 | 8 | 1 | `Workspace.Swords.Uranium_Sword.Main` |
| 28 | `Elmerald_Sword` | 1 | 8 | 1 | `Workspace.Swords.Elmerald_Sword.Main` |
| 29 | `Xmas_Sword` | 1 | 16 | 1 | `Workspace.Swords.Xmas_Sword.Main` |
| 30 | `Soul_Grasper` | 1 | 16 | 16 | `Workspace.Swords.Soul_Grasper.Main` |
| 31 | `Glacier_Scythe` | 1 | 5 | 0 | `Workspace.Swords.Glacier_Scythe.Main` |
| 32 | `Infernal_Judicator` | 1 | 5 | 1 | `Workspace.Swords.Infernal_Judicator.Main` |
| 33 | `Wooden_Sword` | 1 | 4 | 1 | `Workspace.Swords.Wooden_Sword.Main` |
| 34 | `Ruby_Sword` | 1 | 5 | 1 | `Workspace.Swords.Ruby_Sword.Main` |
| 35 | `Iron_Sword` | 1 | 4 | 2 | `Workspace.Swords.Iron_Sword.Main` |
| 36 | `Stone_Sword` | 1 | 4 | 2 | `Workspace.Swords.Stone_Sword.Main` |
| 37 | `Aetherium_Edge` | 1 | 5 | 1 | `Workspace.Swords.Aetherium_Edge.Main` |
| 38 | `Sigma_Sword` | 1 | 9 | 2 | `Workspace.Swords.Sigma_Sword.Main` |
| 39 | `Obsidian_Fangblade` | 1 | 3 | 1 | `Workspace.Swords.Obsidian_Fangblade.Main` |
| 40 | `Evil_Sword` | 1 | 4 | 1 | `Workspace.Swords.Evil_Sword.Main` |
| 41 | `Gingerbread_Sword` | 1 | 7 | 2 | `Workspace.Swords.Gingerbread_Sword.Main` |
| 42 | `Gold_Sword` | 1 | 5 | 4 | `Workspace.Swords.Gold_Sword.Main` |
| 43 | `Stone_Dagger` | 4 | 0 | 0 | `Workspace.Swords.Stone_Dagger.Main` |
| 44 | `Mechanical_Devistator` | 1 | 9 | 2 | `Workspace.Swords.Mechanical_Devistator.Main` |
| 45 | `Doodle_Sword` | 1 | 8 | 1 | `Workspace.Swords.Doodle_Sword.Main` |
| 46 | `Blazefury` | 4 | 7 | 2 | `Workspace.Swords.Blazefury.Main` |
| 47 | `Eclipsion` | 4 | 4 | 2 | `Workspace.Swords.Eclipsion.Main` |
| 48 | `Gold_Resistance` | 6 | 4 | 0 | `Workspace.Swords.Gold_Resistance.Main` |

## Lootbox inspection
Five existing card names are visual/source labels, not an approved rarity ordering: Ocean, Enchanted, Energy, Silver and Luxury. Header is **SKIN CRATES**, suitable for later replacement with the agreed sword-crate wording. Source text includes repeated **0.5%**, **150,000**, **400,000** and **Robux ???** placeholders. These are **not accepted Blade Strikers prices or actual odds**. RegionLocked text is present, but no source handler in this GUI proves policy checks or gating. Buttons include Buy1/Buy5/Gift/Inspect/Absorb; these labels do not approve bulk opening, gifting or absorbing.

| Existing card | Buttons observed | Implementation evidence |
| --- | --- | --- |
| `Ocean Crate` | Buy1, Gift, Buy5, Gift, Absorb, Inspect | No crate scripts/Action attributes found |
| `Enchanted Crate` | Buy1, Gift, Buy5, Gift, Absorb, Inspect | No crate scripts/Action attributes found |
| `Energy Crate` | Buy1, Absorb, Inspect | No crate scripts/Action attributes found |
| `Silver Crate` | Buy1, Absorb, Inspect | No crate scripts/Action attributes found |
| `Luxury Crate` | Buy1, Gift, Buy5, Gift, Absorb, Inspect | No crate scripts/Action attributes found |

No physical 3D Lootbox/crate Model was found in the scanned authored content services. The user's Lootbox reference resolves to this GUI. This does not prove no separate file exists elsewhere.

## Roll inspection
`RollSpinner.SpinnerController` is a **LocalScript**. Source lines 50–60 implement weighted local pick; lines 194–195 choose and assign the winner locally. `RewardWon` is a BindableEvent, fired around line 169; no other captured source subscribes to it, and no sword inventory grant is present. No Lootbox reference ties those five cards to this spinner in captured sources.

Its RewardConfig has seven sample rewards: Cash, Gift, DarkSword, Crystal, MysteryBox, MagicPotion and MysteryCube, with weights 40/28/15/10/7/20/9 (sum 129). These are demo entries, not the 48 sword pool or approved probability percentages. SpinTime is 5 seconds, PopupTime 2 seconds, and the reel creates 50 visual cards with winning slot 44. Those are inspected presentation settings, not a gameplay timer or rarity guarantee.

Reuse proposal: preserve art, reel easing, pointers, rarity colors and reveal sequence; display an authoritative sword result after validated crate purchase/selection. Do not treat the local BindableEvent or LastReward attribute as authoritative ownership. No implementation was performed.

## MainHUD inspection and proposed game mapping
Current left menu: Shop, Rewards, Daily, Codes, Lucky Wheel and Time. Right offers: spins, secret pack and cash. Includes cash counter, windows/toasts, settings and shop. HUDController scales from viewport height with MinScale 0.55 / MaxScale 1.25; this is source behavior, not native-device certification.

ServerSetup (997 characters) installs Shared HUDConfig/HUDRequest/HUDNotify/GiftRowTemplate into ReplicatedStorage and moves/enables HUDServer in ServerScriptService when the user's game runs. The earlier runtime summary showed these installed paths; Edit preserved their authored nested origin. HUDServer includes DataStore `PlayerData_v1`, currency/spin rewards, code claims, shop/gift/receipt paths. It is **not just decorative art**. Load/save/purchase paths were reviewed statically; no datastore calls, remotes, claims or receipts were invoked by this inspection. Existing demo reward amounts and zero product/group IDs do not approve an economy.

SettingsController explicitly targets `Workspace.Pets` and PetUid/OwnerUserId and includes HideOtherPets/HideSelfPets. Shop/config contains speed, growth, VIP/teleporter, paid cash/spin and reward templates. These are unrelated template assumptions to review before adoption, not confirmed Blade Strikers features. No pet system is inferred.

| Reusable foundation | Proposed Blade Strikers use |
| --- | --- |
| Menu art, pop-up window style, settings, cash counter | Style shop, sword inventory/equip, crates and settings; actual labels/screens to agree |
| New match strip/overlay needed | Mode vote, score and timer, regulation/overtime state, team and selected/waiting status |
| New compact action/status area needed | Chosen breathing/style, equipped sword, agreed action prompts/cooldowns |
| Lobby versus match visibility | Keep shopping/roll UI readable in lobby and avoid obstructing field play; exact screen rules unapproved |

In authored Edit state, all three ScreenGuis are Enabled with DisplayOrder 0. MainHUD/Lootbox ResetOnSpawn=false; Roll=true. Lootbox main and RollSpinner are visible in saved properties; SpinnerController hides the spinner at runtime startup. The Edit capture below visibly overlaps the crate menu, demo reel and HUD. This is a **static authored overlay**, not proof the same overlap persists in a normal runtime. Overlay coordination, close/button routing, respawn behavior and small-screen readability need later UI work.

![[Raw Sources/Screenshots and Videos/Blade Strikers/2026-10-30 - Imported UI inspection/Blade Strikers - authored UI overlay.jpg]]
Capture SHA-256: `20ecaeb7bcfd5570107538ae8dcc7cf2c63cb0a2aa6e5fdfc0621d2e1ab3413a`. Existing camera; no GUI properties changed to produce this view. No clicks/opening/purchase/demo roll performed by the assistant.

## Source script snapshots and dependency evidence
All thirteen full sources were collected read-only. Detailed review focused on installer, HUDConfig, HUDServer, RewardConfig and SpinnerController; HUD/Panel/Settings/Shop controllers were reviewed for routing/layout and template assumptions. Cosmetic helper sources were captured for provenance, not exhaustively audited or played.

| Original source Instance path | Characters reported | Captured source |
| --- | ---: | --- |
| `StarterGui.MainHUD.HUDController` | 9,590 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/01-HUDController.luau]] |
| `StarterGui.MainHUD.PanelController` | 16,330 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/02-PanelController.luau]] |
| `StarterGui.MainHUD.Settings.SettingsController` | 8,063 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/03-SettingsController.luau]] |
| `StarterGui.MainHUD.ShopMenu.ShopMenuController` | 12,515 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/04-ShopMenuController.luau]] |
| `StarterGui.MainHUD.ServerSetup` | 997 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/05-ServerSetup.luau]] |
| `StarterGui.MainHUD.ServerSetup.Shared.HUDConfig` | 3,501 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/06-HUDConfig.luau]] |
| `StarterGui.MainHUD.ServerSetup.HUDServer` | 9,775 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/07-HUDServer.luau]] |
| `StarterGui.Roll.RollButton.RollEffects` | 2,979 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/08-RollEffects.luau]] |
| `StarterGui.Roll.RollButton.RollClickParticles` | 3,466 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/09-RollClickParticles.luau]] |
| `StarterGui.Roll.RollButton.ButtonBackground.InnerStroke.InnerStrokeAnimation` | 1,110 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/10-InnerStrokeAnimation.luau]] |
| `StarterGui.Roll.RollSpinner.RewardConfig` | 2,856 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/11-RewardConfig.luau]] |
| `StarterGui.Roll.RollSpinner.SpinnerController` | 9,542 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/12-SpinnerController.luau]] |
| `StarterGui.Roll.RollSpinner.GlowPulse` | 1,065 | [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/scripts/13-GlowPulse.luau]] |

Dependency pairs by root: Swords **336**, MainHUD **39**, Lootbox **18**, Roll **18**. Counts are distinct kind/string pairs per root, not necessarily distinct asset IDs across roots. Meshes, maps, textures, images and sounds remain external references; access/moderation/loading under every account/device was not tested. Source/property snapshots:
- [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/edit-inventory.json]]
- [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/runtime-summary.json]]
- [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/asset-details.json]]
- [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/gui-bindings.json]]
- [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/dependency-summary.json]]
- [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/script-manifest.json]]
- [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/dependencies-swords.json]]
- [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/dependencies-mainhud.json]]
- [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/dependencies-lootbox.json]]
- [[Raw Sources/Code and Project Exports/Blade Strikers/2026-10-30 - Core concept and imported UI inspection/dependencies-roll.json]]

## Technical grounding and conditional monetization concern
Accessed 2026-10-30: [Roblox client-server boundary](https://create.roblox.com/docs/scripting/security/client-server-boundary) requires server validation for progression, currency and item requests; it supports the proposed authoritative crate integration. [Paid random items guidance](https://create.roblox.com/docs/production/monetization/paid-random-items) applies if crates are paid directly/indirectly with Robux. The source already contains Robux placeholders and currency-product templates, so this is relevant to review **if that monetization path is selected**; none is approved now. A RegionLocked label alone is not a verified implementation.

## Verification limits and next step
Verified inspection only: root identities/counts, source capture, class/metadata scan, GUI fields/text/button labels, dependency strings and one static visual capture. No gameplay functionality, matchmaking, purchases, prize delivery, saving, receipt handling, GUI interactions, animations, device fit or performance tested. No target/source model, script or GUI property modified. Original map attachment preserved with equal hash. Next: agree interaction/economy/timer details, then authorize scoped implementation separately. [[01 - Game Projects/ANIME SOCCER/CORE GAME CONCEPT]] · [[01 - Game Projects/ANIME SOCCER/GAME DESIGN DOCUMENT]] · [[01 - Game Projects/ANIME SOCCER/VFX AND ASSET CATALOG]] · [[01 - Game Projects/ANIME SOCCER/MAP CONCEPT]].
