# All styles and Moon variants

# All-style shop and Moon variants — 1 November 2026

The user selected all available owned-pack styles, then requested old/new Moon be
named Moon Style V1 and Moon Style V2. Fifteen styles are available: free Fire,
Water, Beast; paid Thunder, Lightning, Mist, Ice, Insect, Moon V1, Moon V2, Blood,
Butter, Sickles, Sound, Shockwave. Lightning (blue source) and Thunder (gold source)
are distinct. Generic clashes, finishers and body models are not extra styles.
The imported Butter/Lightningreathing spelling is retained in asset paths.

Moon V1 maps OLDM1-1/OLDM1-2; V2 maps M1-1/M1-2. Their IDs and unlocks are separate,
and either can be purchased first. Neither has an authored dash, so both use the
existing default dash/start fallback. Every other style resolves its own dash.
Control effects come from the style's own group. Uploaded animation IDs, shot aim,
contact timing, run/dash physics and competitive strength are unchanged.

StyleCatalog is generated from tools/build_style_catalog.py into styles.json and
the shared Luau module. Costs/scales/colors are prototype defaults. Twelve paid
styles total 32,750 coins; Moon V1 costs 3,500 and V2 4,000. Studio-memory initial
test budget is now 50,000; production starter coins remain zero. STYLES buys and
equips; original three HUD quick buttons remain. HUD shows the selected style name.
Modal input releases Shift Lock and blocks game actions. Final visual theme and
GUI/animation refinement remain explicitly deferred by the user.

Server BuyStyle validates ID, profile readiness, official match restrictions,
ownership and funds. Unlock and debit commit together with a Kind=Style receipt
using the same sequence as crates/sales. Retry replays without charging; buying an
owned style or using an old receipt for a different item is rejected. Paid equip
requires ownership; free starters remain usable during a storage outage. The
existing session-locked adapter stores unlocks/equipment. Injected save/recovery
tests are not actual cloud persistence proof. Production publishing remains off.

Native paths were checked for all 60 strike/control/dash/start combinations. Sound
has a weld and visual part named "resounding slashes"; terminal lookup explicitly
selects the BasePart. Insect M1-1 was too brief to read in the frozen sample; M1-2
was selected and visually observed. New styles share the existing 90-particle
budget across layers so later layers are not discarded by a first-emitters-only
cap. Existing starter allocation and yaw remain unchanged.

Frozen Edit comparisons used gray facing actors and blue forward markers with
0/180 candidate carriers for all 12 paid styles, including both Moon versions.
Early samples .12/.16 and a .35 sample on the Ice/Moon page were inspected inline.
Candidate yaw0: Thunder, Lightning, Mist, Ice, MoonV1, MoonV2, Blood, Butter, Sickles;
candidate yaw180: Insect, Sound, Shockwave. Fire/Water180 and Beast0 retain prior
user approval. These candidate reviews are not human in-practice approval. A Moon
V1/V2 facing question remains pending. No exported screenshot-file claim.

Runtime testing found Roblox denied Mist texture17515545038 on two Smoke emitters.
Runtime clones alone substitute Smokey14945509165 from the same MistDash source;
ContentProvider preload returned Success. Six rewritten layers across control,
dash-start/dash were verified; originals retain their two old texture references.
VFX library remains 3,839 descendants. Native sword effects remain separate/intact.

95 style checks passed: all purchases/equips, independent Moon ownership, replay,
forged price, shared receipt kinds, insufficient funds, official restrictions,
session failure and injected save/reload. Existing 307 crate, 127 sale, 55 profile
and 15 reward checks pass. Live UI bought/equipped Moon V1 (46,500 remaining, V2
unowned), then V2 (42,500, both owned). Live server rejected unowned/unknown style
selection and owned rebuys and preserved a replay. Client constructed 45 effect
instances across 15 style/action cases; construction counts do not prove texture
appearance or facing. Final Mist replacement test and console are clean.

An initial disposable server QA script had a concatenation syntax error; corrected
and rerun successfully. One early staging payload also had a number/concatenation
parse error; fixed before any stage was created. Those failures are retained as
diagnostic history, not relabeled as passing checks. User restarted Play during
the Edit review; work resumed from actual state without overwriting their sources.

39 scripts compiled; 11 final sources match live. Scope is one-client Studio with
memory profiles. Latest observed carry retains both Moon unlocks, V2 equipped and
42,500 coins; user may continue testing. No multiple clients or real networking,
cloud save/reconnect, final GUI, full human pose review or mobile/gamepad claim.
Backups: exports/qa/backups/pre-style-shop-2026-11-01.json and archive
BeforeStyleShop20261101. Evidence: exports/qa/style-shop-2026-11-01.json.
Legacy four-tool gates remain unavailable; no Rojo/Lune/Selene/StyLua claim.

[[CURRENT STATE]] [[GAME DESIGN DOCUMENT]]
