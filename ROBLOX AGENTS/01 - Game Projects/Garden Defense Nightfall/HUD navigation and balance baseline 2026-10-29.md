---
type: session
scope: project
project: 'Garden Defense: Nightfall'
status: active
created: 2026-10-29
updated: 2026-10-29
tags: [roblox, project/nightfall]
---
# HUD navigation and balance baseline

User selected existing plant/pet progression for the HUD, then explicitly prioritized core gameplay/survival balance over further mobile/tablet enhancement. [[01 - Game Projects/Garden Defense Nightfall/Decisions/2026-10-29 - Existing plant and pet HUD progression]].

Installed HUDShared/NavigationHUD and seven affected clients provide player health/avatar, selected plant level, own phase/day/timer/core/count, coins/save feedback, equipped-pet stats, schematic actual-world minimap/directions and coordinated menus. Native Tab and Backpack retained; no new player XP or server economy/schema changes.25-source exact Edit parity,232 installed shared presentation checks and12 installed desktop client checks passed. Desktop native map/destination/menu transitions passed earlier. Fifty client-only mock pets rendered/scrolled without measured text overflow and were fully removed; server saw zero pets. Phone visuals inspected; simulator duplicate/misdirected touch evidence means native mobile input is unverified. Further mobile/tablet work deferred.

Startup investigation found NightfallWorld ungrouped, leaving production scripts waiting. A temporary hierarchy-only repair regrouped34 existing objects and preserved415 part transforms plus external4,118-descendant Model. Fresh server/client Ready profile retained2,820coins/Highest19/PeaXP900Lv10/FrostXP110Lv2; no grants/resets. User subsequently confirmed active map editing, and grouping was removed again. Do not repeatedly regroup/rebuild or start Play while they edit. Latest Edit/default device/eight Workspace.Plots/no BalanceFixture; live startup awaits map grouping after editing. Current rbxl checkpoint not saved; older rearrangement checkpoint remains historical.

Core baseline: tests/survival-economy.luau ran in Edit with detached clones/fake owner19501;333 assertions passed. Production wave construction/defeat rewards, free-bat damage validation, purchases/crops/repairs, one-time floor10% breach loss and retained seeds/XP exercised. Zero coins/seeds can mechanically earn20 from first two waves (10 controlled hits), enough for a Peashooter or carrot. Carrot15cost/20sale/15s growth/net5. First seven waves140coins; broken-gate full repair50, all structures290. These expose repair burden to measure; no prices/stats changed. Controlled fixture positioning/cadence is not human difficulty or natural pathing acceptance.

Natural Day1/3/7/14 three-starter-plant measurement fixture prepared. First setup failed before any case because the map was ungrouped; helper/fixture removed, Play stopped. Preflight revised locally, unrun. No passing natural-balance result. FullMVP/eight actual clients/whole-frame/performance/release save-load remain incomplete; capacity60 still needs8.

Evidence: C:/roblox stuff/game/GARDEN DEFENSE night fall/HUD_STATUS.md, BALANCE_STATUS.md, HUD_PROGRESS.md, tests/hud-layout.luau, tests/hud-client-state.luau, tests/survival-economy.luau, tests/survival-balance-natural.server.luau. Latest GDD hash attempt was blocked by another process holding the DOCX; no fresh unchanged-hash claim. Actual DOCX UI passages read before implementation.

Read: AGENTS, AI Instructions, Home, Master Index, Vault Guide, Knowledge Maintenance Workflow, recent Development Log, Decision Log, project overview, decision/session templates; actual GDD passages and affected production/test sources. Unrelated projects/Raw Sources preserved. Next after user finishes map: natural wave/repair spending/new-player/recovery measurements before tuning.
