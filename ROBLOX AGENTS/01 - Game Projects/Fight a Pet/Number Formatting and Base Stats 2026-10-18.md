---
type: verification
project: Fight a Pet
status: verified-local
date: 2026-10-18
---

# Universal number formatting and base stats

Implemented the user's number-formatting/base-stat goal in the connected Fight a Pet Studio place 138632412329123. No publication or actual account-store writes.

## Behavior

ReplicatedStorage.Config.FormatNumber.Format is the shared utility. Suffixes: K, M, B, T, Qa, Qi, Sx, Sp, Oc, No, Dc. Maximum two decimal places, rounded, with trailing zeros removed. Negative values work; rounding promotes suffix boundaries (999999 becomes 1M). Invalid/NaN inputs display 0; infinities display infinity. Values beyond the named suffix range continue using Dc. Numeric gameplay/profile data is not converted to strings.

PowerConfig.Format and DungeonHUDController.Format delegate to the utility. Integration covers HUD currencies/Power/HP/damage, death/extraction summaries, stage/enemy health labels and stage signs, floating damage, Garden popups/podium generation labels, hatch/upgrade/sell prices, check-in reward cards and claim notices, mutation balances/costs, rebirth values and leaderboard stage rows. Fixed small counters/clock notation remain conventional. Leaderstats Coins, Power/s and Stage are StringValues with numeric RawValue attributes; legacy numeric instances migrate on Ensure. Global rankings still use numeric profile HighestStage.

Common Garden production is 100 Power/s. All rarity PPS values increased by the same 100x factor; mutation, Index and timed gift multipliers remain. Common base pet damage is 100, with existing rarity/mutation/Power scaling retained. Both dictionary metadata and saved-rarity PetStatsConfig agree with the baseline.

StageConfig health tiers are 800/1360/2320/3600, with 5x boss health and existing polynomial stage growth. Stage-one baseline boss health is 4000. Spawned enemy health follows the stage's configured difficulty tier rather than randomly selected animal rarity; animal rarity/model identity remains intact. Natural boss rooms still follow the existing biome schedule. A starting, unboosted Common pet hits for 100 each automatic one-second tick; manual attacks or higher accumulated Power can defeat enemies faster.

## Evidence and audit

- tests/number-baseline-server-results.json: 53 checks pass on final sources. All eleven suffixes plus unsuffixed output, fractions, rounding/negative/NaN cases; real PowerService.Tick grants exactly 100; leaderstat formatted strings preserve raw values; actual stage-one spawn creates five Humanoids with 800 health. An actual equipped Common mount using DungeonEngine.Step and its real spatial-query damage path deals 100 each of eight automatic ticks and defeats the target exactly on tick eight. Baseline boss config is 4000 and deep-stage growth remains finite/increasing.
- tests/number-format-client-results.json: six final-source checks pass with the production client. Actual event-rendered damage is 1.25M; actual Garden popup renderer shows + 1.25M; HUD coins/shards/Power/health/damage and shop prices abbreviate correctly.
- tests/number-format-parity-results.json: all 74 production sources match Studio after normalizing line endings/trailing whitespace only. Four pre-existing whitespace differences were inspected and backed up under build/number-format-backup; no unrelated code was replaced.
- tools/build_place.py rebuilt build/fightApet-current.rbxl and verified all 74 packaged script sources, 16024 instances. The root saved place was preserved.
- Isolated fixture disabled ServerMain, used I.New/in-memory profile, and never called account Load/Save or leaderboard submission. All exact fixtures removed; normal ServerMain/ClientMain enabled; final Studio Edit.

The initial combat fixture failed because its hitbox was positioned before its parent model was pivoted, moving it twice. Correcting fixture geometry order and allowing mount teleport to settle produced the passing result; production attack logic was unchanged. Historical tests with 1 PPS/18 damage/20 HP expectations are historical, not claimed rerun.

Changed production sources: FormatNumber (new), PowerConfig, StageConfig, PetStatsConfig, PetDictionaryBuilder, PetDictionary, LeaderstatManager, LeaderboardBoard, DungeonEngine, StageGenerator, DungeonHUDController, CombatFeedback, EnemyAnimator, ClientMain, HubShopController, SellController, RewardsService, RewardsController, InventoryUIController, RebirthController, PetIndexController. Packaging includes the new module. Added two isolated test scripts and three result JSON files; refreshed separate build/package.

Vault context actually read: AI Instructions, Home, Master Index, Development Log; Fight a Pet Project Overview, Current Development State, Technical Decisions, My Pets Equip Best Fix, Podium Picker and Equip Best; Systems/Safezone and Garden, Garden Power and Rebirth, Pet Riding and Combat, Dungeon Stages and Enemies, Leaderboards. Combat System.md and Economy and Progression.md did not exist; used the actual system-note names instead. Raw Sources untouched.

Published verification, native mobile/gamepad layout and full natural-progression balance remain release checks. No claim that a published server has these local changes. Logical next step: private progression/device review, then publication when requested.

## [2026-10-18] verified local | Universal economy calibration and eight rebirth tiers
Latest user specification supersedes prior polynomial HP,25-Coin eggs,three/infinite rebirth gates and earlier formatter rules. Shared.FormatNumber now uses integer-below1000/invalid-negative0 rules with K–Dc and safe scientific overflow fallback; Config compatibility path retained. Standard/boss baseHP800/4000 grows1.18 per stage with authoritative raw double HP and finite Humanoid mirror. Mob defeats pay floor(MaxHP*.125) exactly once:100 each and500 for stage-one clear; legacy room Coin pickup removed. Base hatch1K with Open1/5/10/Max, server cost validation, free banked eggs retained. Eight fixed Rare→Celestial gates1M→2.5Qa; +1 Garden slot each, keep pets/currencies, no backpack reward. HUD adds formatted PPS, coin popup uses existing icon_02, rebirth shows current/target.164 scoped checks pass including actual isolated numeric DataStore save/read/reload with key removed;76-source/16029-instance separate build and Studio parity verified. Normal startup restored, exact fixtures removed, Studio Edit; no normal account data writes or publication. Full evidence, numeric limits and remaining release checks: [[Economy Calibration and Progression 2026-10-18]].
