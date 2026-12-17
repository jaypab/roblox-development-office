# Crates-style skill shop — installed 5 November 2026

User approved the revised imported-Crates preview and asked to apply it. This supersedes the pending-approval status in SKILL-SHOP-CRATES-PREVIEW.md and CIRCULAR-SKILL-ICONS.md.

Shop → Skills opens seven scrollable circular-icon cards. Styles returns to the existing style-crate shop. Backpack → Skills shows owned skills only. Layout objects live in StarterGui.BladeStrikersSkillShop; StarterGui.BladeStrikersStyleCrates has the two new navigation buttons, and BladeStrikersMenus.SkillsPage has the corresponding circular icons. The new GUI contains no embedded scripts. Controllers bind the editable instances.

The builder clones ReplicatedStorage.BladeStrikersAssets.GUI.CrateShop.Main.Background and its exact title, glass panel, close, rectangular halftone/sunburst card and purchase art. Header geometry and Fit are retained. This does not restyle the existing Backpack or Admin UIverse kit. An inherited ItemName.LineHeight of zero stacked wrapped descriptions in the first native check; new labels now explicitly use LineHeight=1. The active tab is green. All-row image preloading runs asynchronously; cold image delivery can still take time.

| Skill | Permanent coin price | Uploaded image ID |
| --- | ---: | --- |
| Heart Surge | Free starter | 123213429130301 |
| Flash Intercept | Free starter | 125022581910204 |
| Resonant Slash | 1,500 | 117714929802649 |
| Frost Barrier | 2,000 | 130409554717960 |
| Meteor Burst | 2,500 | 72048963111652 |
| Stillwater Domain | 3,000 | 77698822985114 |
| Heavenfall Pulse | 3,000 | 85276851762858 |

Prices and icon IDs are in src/Shared/SkillShopConfig.luau. Stable internal IDs and SkillConfig mechanics/tuning are unchanged. The existing seven generated RGBA circular images were uploaded through Studio; no IDs were invented. Files, hashes and IDs are recorded in assets/ui/SkillIcons/ActionCircle-v1/manifest.json and roblox-asset-ids.json.

Profile migration adds Skills and EquippedSkill to valid version-one/two profiles. The two starters are permanent; older profiles receive those starters. Paid skills require server-owned profile data for equip and use. BuySkill uses the existing bounded shared commerce sequence/receipt ledger, exact server price, atomic coin subtraction and ownership grant. Safe retries return the committed receipt without another charge. Profile availability/session locking and existing save transport remain intact. Purchases request a save; equipped selection uses the existing autosave/shutdown path. Official match participants cannot purchase or change equipped skills midmatch; Studio practice remains selectable. Admin no-cooldown access does not bypass ownership. Client prices, targets or attributes cannot grant a skill.

Modified existing sources: src/Shared/ProgressionRules.luau; src/Server/ProfileService.luau, ProgressionService.luau, Game.luau and SkillService.luau; src/Client/Skills.luau and StyleCrates.luau. New sources: src/Shared/SkillShopConfig.luau, SkillShopRules.luau and src/Client/SkillShop.luau. New remote: ReplicatedStorage.BladeStrikers.Remotes.SkillResult. Reproducible build/install support: tools/install_skill_shop.luau and prepare_skill_shop_install.py; scoped tests: tools/verify_skill_shop.luau. MenuController and Controller were left untouched, including their newest live behavior.

Before installation, all seven existing target sources were compared with the newest live baseline and matched after newline normalization. The installer rechecked those bytes and asserted the new module names were absent. Backup: ServerStorage.BladeStrikersArchive.BeforeSkillShopInstall20261105 contains the seven original modules and original StyleCrates/Menus GUIs. Disk baseline: exports/qa/backups/skill-shop-install-live-20261105.json. Subsequent preload update used a fresh source guard. Imported GUI originals and all 3,839 VFX-library descendants remain present.

Actual checks:

- All 129 active sources compiled with zero errors; the subsequent small preload change also compiled.
- 67 checks passed against the real proposed rules/profile/progression/skill modules in private fixtures. Coverage: old-profile migration, malformed input, all five prices, insufficient funds, replay/conflict protection, owned equip/use, session loss, match gating and no-cooldown ownership enforcement. Four injected-storage writes proved serialized ownership/coins/equipped roundtrip. These fixtures are not cloud persistence evidence.
- One Studio client: native HUD Shop → Styles → Skills navigation, scroll to the lower three cards, return to Styles, close and reopen, and owned-only Backpack were exercised. All seven icons reported IsLoaded and both scroll positions were visually inspected. No unbound labels remained; descriptions reported TextFits. Free Flash Intercept equip updated both server-selected skill and profile selection; Heart Surge was restored afterward.
- An ordinary temporary server Script called the actual app dispatch for locked Heavenfall Pulse: rejected with “Unlock this skill first,” selected skill unchanged, coins 22,499 and commerce sequence 27. The Script was removed.
- Final restart loaded the existing Studio QA profile as Ready with coins 22,499, sequence 27, Ice style, Voidbane Sword and Space jump/C skill unchanged. Paid purchases were tested privately rather than spending the user's coins. No real paid-skill purchase/rejoin cloud roundtrip is claimed.
- Final native capture IDs: skill-shop-native-corrected-text; skill-shop-native-second-row-loaded; skill-shop-original-style-tab; skill-shop-owned-backpack-filter; skill-shop-final-preloaded-editable. First/opening captures taken during image delivery are not evidence of all icons being visible. Existing unapproved image 85675345100990 warning is outside this change.

Studio is left in single-client Play for review. No multiple local clients, official-match/network concurrency or mobile device test was performed. Rojo/Lune/Selene/StyLua are unavailable in the established workspace; Studio compile and the scoped runtime tests were used. No gameplay/VFX tuning, inventory reset, test grant, donation change, API-access change or game publication occurred. Installing into the open place does not claim a completed cloud place save.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
