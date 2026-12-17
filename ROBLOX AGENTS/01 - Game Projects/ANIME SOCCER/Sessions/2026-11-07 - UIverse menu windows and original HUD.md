---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-11-07
updated: 2026-11-07
tags: [roblox, project/blade-strikers, ui]
---

# UIverse menu windows — 7 November 2026

Implemented in existing place **98732023665160**. The approved scope is the
**windows opened by player controls and NPCs**. The entire HUD, including the
original green/red/gold/blue navigation buttons, remains original. Admin menus,
staff controls, persistent boost badges, running effects and donation effects are
excluded. This supersedes the main menu-window styling in UNIFIED-PLAYER-MENUS.md;
the current gameplay, rewards, inventory and cloud-profile rules remain current.

An initial interpretation incorrectly included HUD navigation artwork. The user
corrected this explicitly with a screenshot. Twelve decorative subtrees and the
boost caption were restored from the pre-change originals without replacing any
HUD input target. Final presentation/property fingerprints match the original HUD
and boost GUI. The adapter now rejects those GUIs even if passed another target
name. The final one-client restart had zero UIverse nodes/markers in the HUD.

## Installed presentation

Ten player ScreenGuis use imported UIverse decorations: BladeStrikersMenus
(Backpack Swords/Styles/Skills, Settings, Daily Login, Swordsmith and existing store
pages), BladeStrikersDonate, BladeStrikersFreeSpin, BladeStrikersCrateOdds,
BladeStrikersStyleCrates, BladeStrikersSkillShop, BladeStrikersMatchPresentation,
BladeStrikersPublicPractice, BladeStrikersRoll and BladeStrikersStyleRoll.
The last two retain their existing reveal/reel scenes; their menu action controls
receive the shared treatment. No new commercial feature is added.

Window edges, stud surfaces, header/shines, button gradients, close artwork and
card treatment come from Workspace.UIverse UI Pack.StarterGui.MainHUD. Forty-one
sanitized decorative descendants are in
ReplicatedStorage.BladeStrikersAssets.GUI.UIverseMenuTemplates. They contain no
scripts, remotes or GuiButtons. UI by UIverse; the imported pack attributes its
icons to @gvesster. Existing item/map images and actual model previews remain.
The pack's cash, receipt, movement, trading, rebirth and persistence scripts were
not installed.

Layouts stay editable in StarterGui. New disk sources are
src/Client/UIverseMenus.luau and src/Client/UIverseMenus.client.luau, installed as
ReplicatedStorage.BladeStrikers.UIverseMenus and the
StarterPlayerScripts.BladeStrikersUIverseMenus LocalScript. The later startup fix
below changes only the existing PublicPractice client; 179 original production
sources remain unchanged. Presentation observes existing tint/state
changes for selected tabs and disabled controls; it sends no gameplay requests.
It also handles newly created player-menu controls. Admin/HUD resources are never
used as mutable shared templates.

Native review corrected inherited tiny title text, card/image foreground layers,
Daily Login's upward offset, actions protruding from skill cards and the Practice
Coach's duplicate close-button underlay. Preview masks retain the clear windows
needed by live Workspace sword/avatar effects. Original region-lock overlay
visual properties were restored in place; their inputs remain and their entire
subtrees are excluded from restyling.

## Actual checks

- All ten installed menu GUIs match the final staged candidates. A second apply
  is stable for each candidate. Explicit alternate-name attempts to style HUD,
  boost, admin and staff GUIs are rejected.
- All **286** original menu button paths/classes and **55** ViewportFrame paths,
  local sizes, positions and anchors are retained. Parent content layout changes
  are intentional; this is not a claim that all absolute pixel sizes stayed fixed.
- All **182** active project sources compile; **179** original source
  fingerprints remain identical. PublicPractice contains the guarded startup fix
  below. Both new presentation sources and that fix match their disk candidates.
  Admin, staff override, run-speed and donation-effect GUI fingerprints match
  their pre-change baselines. HUD/boost fingerprints match their restored originals.
- Sequential one-client sessions were used; never multiple clients. Native
  clicks exercised Backpack tabs/open/close, sword/avatar previews, Settings,
  Daily Login and style/skill shop navigation. Selected Skills tab and unselected
  Styles tab had the expected selection borders. Settings SFX changed 100 to 90
  and back to 100; the subsequent real session loaded SFX100/Music10.
- Native movement/E prompts opened Practice Coach, KAI, Free Spin and Donate.
  Practice opened map selection, returned Back and closed without allocating a
  room. KAI displayed last-copy protection with its sale button disabled. Free
  Spin rendered the loaded wheel, actual featured sword, odds drawer and close.
  Donation displayed current regional prices and Studio-disabled purchasing.
  Physical Training Crate **R** opened its exact odds; E/open was not used.
- Voting/results were reviewed only in disposable client-local GUI clones using
  sample text and actual map images. The three map images loaded; visible voting
  labels all passed TextFits. This is presentation evidence, not a natural match,
  real voting, reward grant, avatar-loading guarantee or network test.
- Wallet stayed **954,245**. Comparing the published inventory views before/after
  found only normal PlaySeconds changes; commerce, ownership, equipment, daily and
  spin data were preserved. Wooden Sword, Lightning and LoveBoost remained
  selected. No purchase, sale, spin, claim, grant, reset or match reward was issued.
- Final inspected client error log was empty. Final VFX library count observed:
  **3,857** descendants; this task did not edit it. Temporary preview/fixture GUIs
  were removed. Studio was returned to Edit.

Evidence: exports/qa/uiverse-menus-20261107/verification-final.json, baseline
fingerprints/inventories and twelve captured live client sources in that folder.
Native captures include uiverse-original-hud-restored,
uiverse-backpack-native-1, uiverse-backpack-styles-native-1,
uiverse-daily-native-loaded-2, uiverse-free-spin-npc-native-2,
uiverse-free-spin-odds-native-2, uiverse-swordsmith-npc-native-2,
uiverse-donate-npc-native-2, uiverse-crate-odds-native-2,
uiverse-practice-final-native and uiverse-vote-fixture-loaded-final.

## Limits and preservation

### Final startup-readiness follow-up

A later Play session exposed `MatchBall is not a valid member of Model
"Workspace.BladeStrikersWorld"` in the existing PublicPractice client. Its newest
live source still matched the initial baseline. The client subscribed to the ball
with a direct property lookup before the server had created it. The merged fix
in src/Client/PublicPractice.luau waits for the world and ball inside a separate
task, allowing menu binding to complete immediately. It retains the existing
private-practice descendant visibility callback and sends no additional requests.
The original is archived as PublicPracticeBeforeReadiness.

Four isolated engine checks reproduce the old missing-ball failure, prove that
startup returns before ball creation, retain filtering for a delayed private ball
child, and leave a public ball child unaffected. These use fake player state and
disposable Instances, not network clients or persistence. A fresh actual
one-client session then had a Ready profile, a present MatchBall, zero client
errors, zero UIverse nodes in the original HUD, and a normally opening/closing
Practice Coach menu through E. Final 182-source compilation and candidate readback
pass. See completion-audit.json for the superseding final result; the earlier
post-cleanup error is retained there as historical evidence. Studio was returned
to Edit after this check.

Desktop is the verification scope. Mobile/controller gameplay, every possible
long localized string, a controlled FPS benchmark, purchases and real multiplayer
were not tested. No new persistence guarantee follows from the UI work. Rojo,
Lune, Selene and StyLua are unavailable; no installation was attempted and those
gates are not claimed. Python and Studio MCP were used for the native import
workflow. No API access setting, selected profile transport or gameplay tuning
changed. No publication or completed cloud place-save claim.

Original GUIs are preserved in
ServerStorage.BladeStrikersArchive.BeforeUIverseMenus20261107. Authored tools:
tools/install_uiverse_menu_templates.luau, tools/install_uiverse_menus.luau,
tools/uiverse_menu_fingerprint.luau and tools/uiverse_menu_preview.luau; design
scope is assets/ui/UIverseMenus/spec.json. A future edit must capture the newest
live sources/properties again, merge current behavior, and guard that baseline.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
