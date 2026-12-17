---
type: implementation
project: Blade Strikers
status: installed
updated: 2026-11-07
---

# Reward coins and arena transitions

Installed in existing place 98732023665160 at the user's request: UIverse-style
money collection for Free Spin and completed-match coins, extended to daily
claims; diagonal square wipes for arena travel. No publication.

Sixteen existing gold HUD icons scatter and fly to the wallet, with an arrival
pulse, +amount popup and SFXVolume-adjusted ticks. The numeric wallet continues
using its existing authoritative renderer. Every authored GUI fingerprint is
unchanged, including HUD, boosts and admin designs. Imported demo controllers
were not enabled or moved; imported originals and VFX library remain intact.

FreeSpin invokes the effect after its confirmed result animation completes.
DailyResult requires Ok, matching positive sequences, positive Coins and no
Replayed flag. Coin conversions qualify; equipment and boosts do not. Match
ResultsJSON uses only this human's positive confirmed Total after Red/Blue wins.
Practice, spectators, cancellations and unavailable rewards are excluded. A
bounded session ledger suppresses duplicates; old initial match results are
consumed without replaying. Reward rules, amounts, cooldowns and storage are
unchanged.

PlayerService.Place sends a server-only ArenaTravel event before its existing
placement, without waits, client acknowledgments or incoming travel handlers.
Only real humans receive notifications. Destination keys distinguish lobby,
arena map and private map/room height; same-destination goal resets and routine
corrections do not wipe. Team selection, membership and match clocks are intact.
The client holds the previous camera scene while diagonal squares cover it,
restores the character camera under cover, then reopens. Rapid travel coalesces;
timeouts clean up. Reduced Effects skips flights/wipes and retains a simple
reward popup. Budgets are 32 simultaneous flights and at most 320 wipe tiles.

## Installation and checks

Newest live PlayerService and FreeSpin sources matched captured baselines before
merging. All source/GUI fingerprints were guarded during installation; exact
newest presentation sources were checked again for the daily extension. Only
two existing scripts changed; five new sources were installed: RewardTravelConfig,
RewardTravelRules, RewardTravelFX, its client bootstrap and ArenaTravelPresentation.
Backups: ServerStorage.BladeStrikersArchive.BeforeRewardTravel20261107. Staged
review modules are in BSRewardTravelStage and are not game bootstraps.

All 187 active sources compile in Studio. tools/test_reward_travel.luau passed
43 pure eligibility, sequence, destination and ledger checks. Native one-client
QA verified coin spin rendering, duplicate suppression and non-coin rejection.
Daily/match confirmations used isolated native remotes/state with the installed
effect source and QA-labelled popups; both produced particles and rejected
duplicate keys. Mock preferences proved Reduced Effects skips flights and
camera changes without modifying the user's preferences.

The wipe was visually observed during interactive practice arena entry. Native
isolated presentation fixtures verified 220 tiles at the tested viewport, full
coverage/reopening, rapid destination coalescing and unreachable-destination
timeout recovery. Long MCP execute calls restored their captured Scriptable
camera type after the native effect had already restored Custom, as identified
in the console. Delayed native cleanup corrected that tool artifact. Final
readback: Custom camera, one production effect GUI, no disposable QA folder or
scripts. The user approved stopping Play for final installation and restarting
one client. Play remains running for review.

Evidence: exports/qa/reward-travel-20261107/verification.json and before snapshots.
All authored GUI fingerprints match. Studio cloud transport remains
BladeStrikersQA_StudioDevelopment_v1. Concurrent interactive profile changes
prevent claiming whole-session balance invariance; QA fixtures issued no grants,
claims or purchases.

## Limits and next review

Daily/match tests were isolated confirmations, not a new natural rewarded match
or real daily claim. Multiplayer, mobile/controller, network replication timing
and controlled FPS remain unverified. Existing imported demo scripts still warn
about missing UIPack/CashLeaderboard; existing asset 85675345100990 reports
permission failures. No errors from the installed effect code were observed.
Rojo/Lune/Selene/StyLua are unavailable, so those gates are not claimed. No
multi-client testing, API-access changes, publish or cloud place-save completion
claim. Next: natural spin/daily/match review and real network travel review.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]


## [2026-11-07] follow-up | Reward total above hidden HUD

Fixed the icons-only reward display: BSCoins and the HUD label were already907745, but the spin modal disabled the HUD. RewardTravelFX now mirrors the existing coin icon and current server-authoritative total above menus until the original wallet returns. No balance+reward arithmetic or HUD edits. Only one source changed; all authored GUI fingerprints unchanged;187 active sources compile. Native mock-balance increase/decrease, persistence after particles, cleanup on HUD return and installed replay of the already-credited last spin passed. QA removed, one Play client running, actual balance907745. No new reward transaction, grant, purchase, claim, publish or cloud place-save completion claim. Natural daily/match and mobile/network checks remain unverified. Evidence exports/qa/wallet-total-20261107 and docs/REWARD-AND-ARENA-TRANSITIONS.md.


## [2026-11-07] follow-up | Cover before arena placement

Fixed delayed arena wipe by replacing same-turn notification/movement with asynchronous Prepare, covered acknowledgement, server-owned placement and Commit/uncover. Sequence-only client acknowledgement cannot select positions or create travel;1.5s fallback prevents indefinite waits. Same-key resets and bots remain immediate; pending validation/actions and stale callbacks are guarded. Four live sources merged/guarded/backed up; GUI fingerprints unchanged;187 compile;19 isolated handshake checks pass. Native one-client observation callback committed after0.7203s while200 tiles covered the screen, then camera/tiles recovered. No real movement/reward in this fixture; cache returned to lobby and QA removed. Natural map/private-room and real network behavior remain for review. No extra clients, transactions, publish or cloud-save-completion claim. See docs/REWARD-AND-ARENA-TRANSITIONS.md and exports/qa/travel-timing-20261107.
