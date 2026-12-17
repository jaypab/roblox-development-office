---
type: session
scope: project
project: Blade Strikers
created: 2026-11-03
updated: 2026-11-03
status: installed-scoped-checks
---

# Donation simulation off and leaderboard columns — 3 November 2026

User confirmed donation effects work, requested removal of donation test data,
actual Robux donations and correction of overlapping text on all three boards.
Follow-up: remove the visible “BOARD ART • UIVERSE” footer.

## Completed

- `src/Shared/DonationConfig.luau`: StudioTestEnabled=false. All11 Developer
  Product IDs and celebration settings remain. Published servers retain actual
  CurrencySpent and the durable receipt path. Studio purchase buttons are disabled.
- Discarded the current21,500 simulated total and volatile donation ledger with
  the restart. Neither was restored. No production donation record/index was
  deleted or reset. No simulated donation was written to a production store.
- Preserved the unrelated Studio-memory profile, grant/flag state, coins, sword,
  styles, wins, sequences and accumulated time using a guarded fresh-record
  restore. The50,000 temporary game coins are separate from donation test data.
- All3 editable native SurfaceGuis use a1000×1132 fixed canvas,76-pixel rows and
  8-pixel gaps. Rank,56-pixel avatar, name and right-aligned amount have bounded
  disjoint columns. Long text scales/truncates. Headers fit their full titles.
- `src/Server/LobbyLeaderboards.luau` hides the duplicate Robux icon, because the
  formatted amount already includes R$. Ranking/index rules were not changed.
- Removed AssetCredit from the three visible board GUIs. Original imported assets
  and archived provenance are preserved.

The old37-pixel rows contained avatars/text extending to61 pixels; fixed child
columns reached888 pixels beyond the available width. PixelsPerStud sizing also
made the inherited900-pixel title wider than its header. The new layout fixes both.

## Native instances, artifacts and backups

Editable location: `Workspace.BladeStrikersWorld.Lobby.Leaderboards`, then each
board's `Screen.Leaderboard.Header` and `Rows.RowTemplate`. Runtime entries clone
that native template. Layout data: `assets/ui/Leaderboards/Layout.json`;
builder: `tools/fix_board_layout.luau`; projection:
`tools/preview_board_layout.py`, `assets/ui/Leaderboards/review/Columns.png`.

Live sources were read and guarded. Prior scripts/full board models are in
`ServerStorage.BladeStrikersArchive.BeforeProductionDonationsBoardColumns20261103`;
local source/profile backups are under `exports/qa/backups/board-refinement-*`.

## Evidence

- **71** native geometry/config checks passed: ten rows fit, cells remain inside
  rows, columns are disjoint, title fits and11 IDs remain with simulation disabled.
- **93** actual rendered text-bound checks passed on3 off-map preview clones with
  30 stress rows: long names, billion wins, trillion donations and million-hour
  playtimes. All titles fit. The preview was visually reviewed after footer
  removal, then deleted. Fake preview values never entered live rankings/profiles.
- Fresh one-client Play: donation Store=nil, StudioTest=false, BSDonated absent;
  all11 buttons non-interactable. The menu says purchases disabled/no Robux charged.
  Top Donators has ten empty slots; Wins/Time show the actual current player,
  0 wins and retained playtime. Profile restore left50,000 coins unchanged.
- Two changed source strings match disk. All3 native templates retain76-pixel
  rows and have no AssetCredit. No preview fixture remains. Temporary helper
  scripts and diagnostic attribute were removed.

Evidence: `exports/qa/production-donations-board-layout-evidence.json` and
`leaderboards-columns-preview.jpg`.

## Limits

Installed in Studio, not published. No real Robux purchase, production donation
save/rejoin or network concurrency test occurred. No production donor data was
cleared, no API settings changed and no extra clients launched. Device/performance
certification is not implied. Existing delayed Donate/FreeSpin GUI wait warnings
appeared at startup; both GUIs subsequently existed. Last observed mode: Play.

Reference checked3 November2026:
[Roblox Developer Products](https://create.roblox.com/docs/production/monetization/developer-products).


Related: [[CURRENT STATE]], [[KNOWN ISSUES]].
