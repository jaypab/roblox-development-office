---
type: session
scope: project
project: Blade Strikers
created: 2026-11-02
updated: 2026-11-03
status: active
---

# Reference lobby, leaderboards and donations

Session crossed midnight Manila time. User supplied three reference screenshots,
Workspace.crate, Workspace.TopDonators and existing STUD PACK assets. Authorized
scope: animated style displays/shop, physical crates beside merchant, floating
Top Wins/Most Time Played/Top Donators boards, and removal of unnecessary lobby
objects. Later instructions supplied seven Developer Products and moved Beast
from starter ownership into the shop for1,500 coins. Fire/Water are the only new
starter grants. Existing valid owned unlocks remain intact.

## Installed in place98732023665160, universe10773764003

Workspace.BladeStrikersWorld.Lobby contains editable Structures, Props,
Leaderboards, Showcases and LobbySpawn. LobbyVendors contains Kai, Mira,
StyleMaster and three physical chest interactions. STUD PACK shops, trees,
bushes, benches and lamps replace old filler. The old arena arch is retained at
55% scale so it does not obstruct the marketplace overview. No soccer field,
ball physics, match minimums/voting or action controls changed.

Three supplied chest variants display featured Training/Elite/Mythic tiers;
interacting opens the existing browser with all five original crates. Prices,
odds, rewards and last-copy seller protections are preserved. Animation-save
trees are removed only from display clones (roughly640 descendants per source
become7–9 before signs/proxies). Visible imported mesh geometry is retained;
stale imported engine bounds are handled with measured collision boxes.

Two local mannequins swing held Wooden Swords and show actual style effects.
One cycles Fire/Water; the other cycles paid styles, including Beast. Bodies use
the existing uploaded swing's sampler. Rendering pauses beyond95 studs/outside
Waiting. Each mannequin emits at most once per2.8-second cycle, styles change
every8 seconds, and the existing effect particle budget applies. They are not
practice bots, connected players or gameplay actors. Per-style yaw/scales remain.

All three world boards reuse the supplied TopDonators physical frame and
native UIverse header/row artwork, compacted into ten rows with avatars/names.
They are gold/cyan/pink and face the plaza. Donation E interaction is explicitly
in front of its corrected board. UIverse credit remains. The imported installer,
demo grants, hunter ranks and donation FX scripts never execute.

PlaySeconds is an additive profile field; valid older profiles migrate to zero.
Whole monotonic seconds accrue once per connected real player, retain fractions,
and flush before save/close. Bots are excluded. Time grants no coins/wins.
Production indexes Wins/PlaySeconds/Donations in ordered stores every60 seconds;
Studio deliberately stays memory-only. Boards identify Studio scope or global
unavailability. Cloud/global results have not been proven by this session.

## Developer Products

Earlier IDs2064640756/2064313599/2064395225/2064682622/2064728748 were declared by
the user to be game passes and were never configured as Developer Products.
GetProductInfoAsync(Product) also rejected those IDs. The replacement products
were enumerated through GetDeveloperProductsAsync for this exact universe:

| Nominal tier/name | Product ID | Price returned in this session |
| --- | --- | --- |
|1|3727244789|1 R$|
|5|3727245183|2 R$|
|10|3727245366|4 R$|
|25|3727245620|10 R$|
|50|3727245795|20 R$|
|75|3727246009|30 R$|
|100|3727246135|40 R$|

Returned prices may reflect regional pricing; this is an observation, not a
claim about every buyer. The client displays its current Roblox product price.
Only the actual server receipt CurrencySpent is credited, never a nominal name
or a client completion event. UpdateAsync stores the total and unpruned receipt
IDs atomically. Retries cannot double count; failed/unknown receipts stay pending.
Known configured receipts remain processable even if catalog enumeration fails;
prompting requires an experience-catalog match and live lobby proximity.

The native editable StarterGui.BladeStrikersDonate panel uses existing Lootbox
art and button assets. Seven buttons open Roblox's normal confirmation only in
a live server. Studio explicitly disables purchase buttons and grants no fake
donations. This session made NO real Robux purchase. No donation confers gameplay
power. Future Robux shop products must share/integrate the single receipt handler.

## Source/build files

Modified: Shared/ProgressionConfig, ProgressionRules, LobbyVendorConfig,
StyleCatalog, DesignConstants; Server/ProfileService, LobbyVendors,
ProgressionService (starter comment); Client/MenuController. Catalog source
assets/catalog/styles.json and docs/GDD-v0.1.md match the Beast policy.

Added: Shared/LobbyStats, DonationConfig, DonationRules; Server/LobbyLeaderboards,
Donations, LobbySystems.server; Client/LobbyShowcase.client, Donate.client.
Runtime source is in src; native GUI/map objects remain editable in Studio.

Layout: assets/maps/lobby-v2.json and lobby-profile.json. The native builder is
tools/build_lobby_refinement.luau using tools/lobby_assets.luau and the same
placement spec. It is a one-shot guarded installer, not an automatic live
rebuild. Review/archive user edits before any future rebuild. Original imports,
old lobby, old stalls, replaced lobby foliage, complete donor kit and replaced
sources are in ServerStorage.BladeStrikersArchive.BeforeLobbyRefinement20261102.
Local source backups are exports/qa/backups/lobby-before-*.luau. Original swords
and ReplicatedStorage.BladeStrikersAssets.VFX were preserved.

## Actual evidence

- roblox-map structural/asset-envelope spec passes:828 standable nodes, sealed
  perimeter at112 samples. Profile gravity196.2/walk32/jump63 are configured;
  auto-step/body dimensions remain assumed. This is an engineered part lobby,
  explicitly exempted from natural-terrain generation.
-245 final actual geometry checks pass: measured asset bases, board fronts,
  spawn floor, seven approaches sampled with91 capsules plus floor rays, native
  GUI structure and front-side donation interaction. First244-check run found
  initialized-rig foot drift and a seller approach intersecting its body; both
  were corrected. The later reversed donation interaction was also corrected
  and received its own regression check. Initial failures remain in evidence.
-120 isolated clock/profile/order/receipt checks pass, including starter policy,
  paid Beast, preserved ownership, time-close flush, invalid data, duplicate and
  old receipt retries beyond32 entries, actual localized amount and storage
  failure. Mock stores do not establish cloud persistence.
-69 actual runtime sources compile in Edit; all17 affected installed sources
  exactly match local files on final readback.
- One-client native play: confirmed real floor/spawn, cycling display styles,
  six actual Fire/MoonV1 slash models over nine observed seconds, crate E browser,
  style-server authorization/Shop remote with Beast1500 COINS, seller last-copy
  panel, donation E menu, seven live-price buttons disabled in Studio, Close,
  real zero wins/elapsed-time board entries and empty donor rows. No complete
  all-style texture/facing or network approval is inferred.
- Native wide screenshots reviewed. exports/qa/lobby-refinement-final.jpg still
  includes the existing oversized HUD; its redesign is the next requested area.
  Camera/HUD inspection helpers restore themselves. Final camera Custom and
  character root unanchored; runtime QA scripts removed after completion.
- Console showed a delayed-GUI WaitForChild warning on one startup; the native
  donation GUI subsequently existed with all seven buttons. It was not missing
  permanently. Studio tooling's temporary camera-type reset also appeared.

Machine evidence: exports/qa/lobby-refinement-evidence.json,
lobby-spec-proof.json, lobby-asset-bounds.json, lobby-layout-plan.png,
tools/verify_lobby_geometry.luau and tools/verify_lobby_systems.luau.

User/another editor performed an Elemental purchase during the earlier Play
session. After explicit pause confirmation, the exact current Studio-memory
profile was captured and restored only into a guarded fresh memory record.
Final semantic comparison excluding advancing time matches:49,250 coins,
sequence1, Iron Spear and Wooden Sword, Fire/Water ownership, Fire/Wooden loadout,
zero wins. No currency/items were invented; no permanent restorer ships.

## Limits / next step

Real Robux receipt delivery, cloud profile/donation save/rejoin, cross-server
global boards, real networking, long-session/low-end performance and mobile/gamepad
remain unverified. Actual imported triangle counts are unavailable: the prover's
31 envelopes are NOT a full imported-mesh performance certification. No multiple
local clients, Studio API access enablement or publish action occurred. Studio
remains in one-client Play to preserve the testing inventory; cloud-save completion
has not been independently confirmed. Next: shrink/reposition lobby HUD so it
does not cover the new stations, then refine menu organization.

Primary documentation checked2026-11-02:
https://create.roblox.com/docs/production/monetization/developer-products
https://create.roblox.com/docs/production/monetization/passes
https://create.roblox.com/docs/reference/engine/classes/MarketplaceService
https://create.roblox.com/docs/cloud-services/data-stores

Final save note: two Ctrl+S attempts were blocked by the computer-use helper reporting fresh user input. No save dispatch is claimed from those attempts; no Publish command was sent. Source/native-object installation and the scoped tests above remain verified.


## Final externally changed state
Final state correction: Studio externally switched between Edit and Play during final bookkeeping, after the completed runtime checks. No further restart was issued by this work. The carried inventory matched before those transitions; its snapshot is preserved at exports/qa/backups/lobby-final-memory-profile.json. Do not claim a currently active memory-only session still contains it. All17 affected source strings last matched local files during the verified Play session, and245 actual Edit geometry checks passed before final play. Other-editor Play/Stop activity prevents a durable final-mode claim. This supersedes the earlier planned leave-Play state.
