# Bear Trap starter and paid Heart Surge/Flash Intercept — 5 November 2026

The user requested a new free starter skill using the imported `Bear Trap` model, withdrawing free access to Heart Surge and Flash Intercept. The user confirmed **opponents only**, then specifically requested both paid prices be updated. Both now cost **50,000 coins**. Bear Trap is the only free starter and the default for new profiles.

## Behavior

- Default C activation places one open trap on nearby level ground, three studs ahead of the actor. It is available in arena play and Studio practice, following existing skill eligibility. Controls are unchanged.
- A player can have only one placed trap at a time. It remains until triggered or cleared by a phase/lifetime change. The recharge is **20 seconds from placement**, but a second placement is denied while the first still exists, including under admin no-cooldown.
- After a short prototype arming interval of 0.25 seconds, only an opposing participating player's feet can trigger it. The owner and teammates pass safely. A player sufficiently above the trap can jump over it. Server-side segment checks help detect fast crossings between updates; footprint radius 1.55, foot tolerance 1.25 and maximum sweep 30 are prototype tuning.
- A catch swaps the imported Open mesh for the Close mesh. The existing authoritative immobilization path stops dash/charge/pending actions, holds the opponent for **3 seconds**, then restores movement/jump and root anchoring/network ownership. The HUD says TRAPPED. There is no health damage, dismemberment, permanent slowing or automatic possession transfer. Balls do not trigger or collide with the trap.
- The spent model disappears after the hold. Triggered traps retain their normal recharge.
- A goal reset or kickoff clears an **untriggered** trap and refunds its outstanding recharge, allowing another placement once play resumes. Cleanup does not refund a later cast of a different equipped skill. Current holds are released by the existing phase reset. Other phase transitions, owner removal, death/character replacement or team/round invalidation also remove old placements.

## Ownership migration

`SkillAccessVersion=2` marks the revised entitlement scheme. Valid older profiles receive Bear Trap, lose the two legacy automatic starter grants, and switch to Bear Trap only if their selected skill was one of those removed starters. Other already-owned skills, equipment, wallet, saved daily rewards, settings and history remain. The former starters could not be purchased while free. After migration, paid purchases of either skill survive subsequent validation/rejoin; the version prevents repeated withdrawal. Unknown future access versions are rejected rather than overwritten.

Current Studio QA profile was observed with 5,249 coins, SkillAccessVersion 2, Bear Trap owned, the two former starters unowned, and its existing paid Frost Barrier selection retained. During later user practice, the user selected Bear Trap; that choice was not overwritten. No agent coin grant, paid purchase, spin, daily claim or inventory reset occurred. Studio's isolated cloud profile transport is unchanged. This is not evidence of a real paid purchase persistence test.

## Assets, scripts and editable UI

The imported original contained damage, limb-breaking, welding, weakening and looping scripts. The exact original was preserved at:
`ServerStorage.BladeStrikersArchive.BearTrap20261105.Bear Trap`

The runtime/preview template is a sanitized copy at:
`ReplicatedStorage.BladeStrikersAssets.SkillModels.BearTrap`

Original mesh/texture geometry and relative placement are retained and normalized to an actual floor anchor. Runtime parts are anchored, noncolliding, nontouching and nonquerying. No imported script, sound, click detector, joint or embedded screen GUI executes. The original Workspace copy is archived so its bundled scripts do not run during soccer tests. All 48 swords and 3,839 VFX-library descendants remain.

New modules:
- `src/Server/BearTrapService.luau`: authoritative placement, opponent detection, model state and cleanup.
- `src/Client/TrapPreview.luau`: actual clean model in native ViewportFrames, no invented image ID.

Modified existing modules:
- `SkillConfig`, `SkillShopConfig`, `SkillShopRules`, `ProgressionRules`.
- `SkillService`, client `Skills`, client `SkillShop`.

There are nine installed source changes total. The existing MatchService was inspected but not edited; its phase-reset hook supplies cleanup. Current live sources were captured/compared before changes, including newer unrelated behavior. No change to ordinary animations, ball power, other skill effects, economy rewards or daily login.

Two native editable StarterGui rows were added:
- `BladeStrikersSkillShop.Main.Background.Items.ScrollingFrame.BearTrap`
- `BladeStrikersMenus` → `SkillsPage.SkillList.BearTrap`

They reuse imported menu cards/actions and contain actual-model ViewportFrames. Shop has eight skills; Backpack remains owned-only. Heart Surge and Flash Intercept display 50,000 coins and permanent unlock instead of free starter. Existing controls and source GUI originals remain. Preview geometry is created/cleared by the controller; no embedded GUI scripts were added.

Backups: `ServerStorage.BladeStrikersArchive.BearTrap20261105` contains original sources, both GUIs, imported model and installed source snapshot. Initial timestamp-fix sources are also retained there. Disk baseline/diff/final sources/evidence are under `exports/qa/bear-trap/`. Session-specific preparation script: `tools/prepare_bear_trap.py`; UI builder: `tools/install_bear_trap_ui.luau`. Do not blindly rerun these against future live sources.

## Actual checks and limits

- 144 active sources compiled with zero errors; final nine-source Edit readback matched the installed snapshot. Encoding checker reported 127 disk sources, no corruption and its detection probe passing.
- 24 isolated migration/purchase checks passed: sole starter/default, both 50k prices, old grants removed once, safe equipped fallback, other inventory/wallet retained, insufficient funds, exact paid purchases, future ownership survives save/load validation and unknown future entitlement version rejection.
- 54 single-client practice checks passed with two incrementally spawned registered avatars: real Use placement/cooldown, single-trap and no-cooldown limits, floor position, script-free/noncolliding runtime model, owner/friendly immunity, opponent capture, actual open→closed model switch, replicated hold timer, walk/jump/dash/skill restriction, health unchanged, timed release/restoration, spent cleanup, GoalReset/Kickoff removal/refund, no other-skill cooldown refund, swept crossing, phase release during a hold, jump-over behavior, character-lifetime cleanup and human profile retention. Fixture cleans back to Waiting with zero bots.
- The first runtime check caught placement and cooldown using different clock samples. They now share the original cast timestamp, making exact refund matching reliable. An intermediate test teleported a bot across the trap while preparing its sweep case, caught it early, then attempted a network-ownership operation on the correctly anchored root. The fixture was corrected to position the bot before arming. The final 54 checks pass; no production collision/hold rule was relaxed.
- Native shop/model visual capture: `bear-trap-native-card-preview`. Actual imported trap is visibly open on the free card, both paid prices show 50,000, and the trap description reports TextFits. This was a temporary read-only clone of the native runtime shop because the user continued practice during visual checks. It did not purchase/equip anything. The user also used the installed trap in their own practice session; this is not a separate controlled test result.
- Studio changed Play/Edit and user controls were used during some final UI/navigation probes. Failed menu probes from MCP also involved its separate ModuleScript cache (`MenuController.Get()` returned nil); they are not counted as successful native button navigation. The real shop data and read-only visual preview are verified. Final source readback/cleanup completed when Studio returned to Edit.
- No multi-client test, natural human-network dash crossing, mobile test, actual paid-purchase cloud rejoin or game publication was performed. Rojo/Lune/Selene/StyLua are unavailable on PATH as recorded during the previous task; Studio compilation plus scoped private/running tests were used. Temporary runtime QA script/UI were removed; source staging was moved into the archive as an inert installed snapshot. Final Studio mode: Edit. No cloud place-save completion claim.


[[01 - Game Projects/ANIME SOCCER/CURRENT STATE]]
