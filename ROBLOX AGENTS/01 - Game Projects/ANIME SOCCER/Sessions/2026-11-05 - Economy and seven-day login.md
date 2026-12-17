# Economy revision and seven-day login — 5 November 2026

User approved the suggested economy with paid skills starting at 50,000 coins, sword/style rolls starting at 5,000, and higher match/wheel rewards. The user also requested a seven-day login track, using the local UI Icon Pack and the game's imported menu design, with coins on Day 1, a sword on Day 2 and a style on Day 7. These values remain prototype balance.

## Prices and earnings

- Completed match: 1,000 coins; win bonus: 500. An ordinary win pays 1,500, 2× pays 3,000 and 3× pays 4,500. Loss completion pays 1,000 before boosts. Existing eligibility, receipts, practice exclusions and authorized human rewards in bot-filled lobby matches remain.
- Five paid skills: 50,000 each. Heart Surge and Flash Intercept remain free starters. Previously owned skills remain owned.
- Three physical sword crates: Training 5,000, Elite 15,000, Mythic 50,000.
- The five existing style crate cards remain: Ocean/Training 5,000, Enchanted/Elemental 10,000, Energy/Elite 15,000, Silver/Royal 30,000, Luxury/Mythic 50,000. The legacy intermediate tiers were retained, not removed. Prices still come from the shared catalog; rarity odds and each pool remain unchanged.
- Direct style unlocks: Uncommon 15,000; Rare 25,000; Epic 50,000; Legendary 75,000; Mythic 100,000. Fire and Water remain free. No change to style mechanics or sword-rarity gameplay strength.
- Spare-sword sell values: Common 250, Uncommon 600, Rare 1,500, Epic 4,000, Legendary 10,000, Mythic 25,000. Existing keep-one-copy restriction remains. Expected resale is below purchase price for every crate at the unchanged odds.
- Free wheel: coin prizes 500 / 1,000 / 2,500 / 5,000. Weights, 15-minute cooldown and 2×/3× 15-minute match-only boosts unchanged. Duplicate Sickles conversion becomes 3,000; sword-copy-cap fallback becomes 4,000. Past receipts retain their historical amounts.
- Existing wallets, ownership, equipped items, settings, receipts and selected Studio cloud store are retained. No balance multiplication, wipe, refund or test grant was applied. New players still start with zero coins and their existing free equipment.

## Seven-day track

| Day | Reward |
| --- | --- |
| 1 | 1,000 coins |
| 2 | Katana of Deflection, Rare, from the existing sword library |
| 3 | 2× completed-match coins for 15 minutes |
| 4 | 2,500 coins |
| 5 | 5,000 coins, enough for one basic roll |
| 6 | 3× completed-match coins for 15 minutes |
| 7 | Guaranteed unowned Epic style from Beast, Ice, Blood, Sickles, in that order |

If all four Epic styles are owned, Day 7 gives 5,000 coins instead. An already-owned Day 2 sword adds a spare; at the copy cap it converts to 1,500 coins. Coins are clamped to the wallet cap; a fully capped wallet does not consume a coin claim. The preview displays the next eligible Epic style and retains the awarded style during the completed-week countdown.

One claim is available immediately on a profile's first visit after this update, then one every 24 hours after a successful claim. Missing days preserves the next reward. After Day 7 the track repeats when the next 24-hour timer expires. This is a claim-based cycle, not a reset-at-midnight or missed-day streak. Boosts start at claim time, expire in real time including while offline, do not multiply daily coins/sales/wheel prizes, and queue behind an existing stronger boost using the wheel's established stacking behavior.

## Implementation and editable UI

New modules: `src/Shared/DailyLoginConfig.luau`, `src/Shared/DailyLoginRules.luau`, `src/Client/DailyLogin.luau`.

Modified: ProgressionConfig, CommerceCatalog, StyleCatalog, SkillShopConfig, FreeSpinConfig, ProgressionRules, ProfileService, ProgressionService, Game and client MenuController. Changes were generated from fresh captured live sources, with exact live guards before install. New DailyResult uses the existing Action dispatcher. Clients send only a claim sequence; the server chooses day/item/amount/time, checks profile readiness and lobby eligibility, commits reward/cooldown without yielding, increments revision and uses existing profile saves. An old sequence replays its prior result without granting again. Saved Version 1/2 profiles receive an additive validated Daily field; an unreadable profile is not overwritten.

Native editable location:
`StarterGui.BladeStrikersMenus.CanvasFrame.MenuShell.Face.MenuContent.DailyPage`

The seven RewardCards, large Day 7 card, actual sword ViewportFrame, claim button, progress, countdown and status are stored there. No source scripts are embedded in the menu. The production controller binds these existing objects and manages only the cloned sword/camera at runtime. The shared imported Crates banner, glass background, cards, action art and diamond close remain. The katana receives dedicated wide framing, asset preloading and camera rebinding; the shared sword preview module and original sword model are preserved.

The HUD's desktop and compact layouts use Calendar_Glossy.png, with a 7 DAYS badge and a readiness indicator. This supplied calendar artwork has a printed 31; the seven-day badge identifies the login track. Three supplied icons were imported through Studio:

- Calendar: `92174631388429`
- Coins: `117219619610019`
- Boost: `84255002533653`

Existing Beast/Ice/Blood/Sickles style icons are reused. Sources, spec, structural preview and rebuild script: `assets/ui/Daily-v1/`, `tools/build_daily_login.py`. The local PNG is a layout probe; Studio captures are the visual evidence. All world crate signs/E prompts, style card prices, skill initial labels, wheel GUI/world prize amounts, duplicate note and admin match-reward explanation were updated too.

## Backups and verification

- Disk baseline, final sources/diff and evidence: `exports/qa/economy-daily/`.
- In-place backup: `ServerStorage.BladeStrikersArchive.EconomyDaily20261105`, including original sources, six GUIs, vendor models and wheel station, plus the first preview-controller version.
- 140 active sources compiled with zero errors. Final 13-source readback matches the installed staged sources. Three new modules, ten changed existing modules. All 48 sword models and 3,839 VFX descendants remain.
- 122 private staged checks passed: exact roll/skill price boundaries, idempotent purchase receipts, preserved rarity odds, resale expectation, profile migration, invalid claims, 24-hour boundaries, seven rewards and next cycle, retries without mutation, missed days, full wallet, ownership/copy compensation, multiplier scope/queue and the real ProfileService save/load path against a fake store. The fixture initially caught a catalog generator matching the Mythic rarity before the Mythic crate; the generator was corrected before installation. A test that advanced time beyond a session lease was corrected to save/rejoin with a fresh lease, rather than relaxing production readiness.
- 42 actual running-server checks passed: selected Studio cloud profile ready; legacy wallet/history and all owned swords/styles/skills retained; the actual Game dispatcher rejects forged day/item/coins/skipped sequence and malformed sequence without altering the wallet or consuming a day.
- Production controller/native-card UI fixture: actual mouse claims on Days 1, 2 and 7, double-click rejection, intermediate injected private reward states, claimed markings and completed-week countdown. This fixture uses a private profile/request adapter, not the human profile or a real network purchase/claim.
- Native menu independently opened through the real HUD after the final restart: Day 1 ready, actual katana visibly rendered, no visible text overflow at viewport 1668×753, claim target about 50.5 px high. Close clears the preview; Backpack opens correctly; Shop and wheel display the new prices/rewards.
- Captures: `daily-login-final-native-ready`, `daily-seven-day-ready-final`, `daily-seven-day-complete-final`, `daily-preview-restored-transparent`. Initial images needed time to load; private preview probes were removed. Preloading and camera rebinding repaired the final native sword display.
- Actual human Studio QA profile reloaded with 5,249 coins and Daily Claims 0. No agent purchase, sale, wheel spin, coin grant/reset or daily claim touched that profile. Day 1 remains available for the user. Saved transport remains BladeStrikersQA_StudioDevelopment_v1, isolated from live BladeStrikersProfiles_v1.
- Only one local client used; no multiplayer test launched. Rojo/Wally/Lune/Selene/StyLua are unavailable on PATH; no tools installed. Studio compilation and explicit private rule/service checks were used instead. Real network concurrency, mobile/touch layout, a natural seven-day elapsed run and real cloud persistence of awarded daily claims remain unverified. Private fake-store results do not prove cloud reward persistence.
- Existing FreeSpin/Donate startup WaitForChild warnings resolved as their GUIs arrived; existing unapproved image `85675345100990` remains outside this change. No new daily-controller error in the final run. Temporary QA UI/scripts/staging modules removed. No publication or cloud place-save completion claim.


[[01 - Game Projects/ANIME SOCCER/CURRENT STATE]]
