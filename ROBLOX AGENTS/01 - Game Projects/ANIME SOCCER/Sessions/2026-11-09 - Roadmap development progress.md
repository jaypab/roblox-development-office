---
type: progress
project: Blade Strikers
updated: 2026-11-09
---

# Development roadmap progress

The [[01 - Game Projects/ANIME SOCCER/Sessions/2026-11-09 - Blade Strikers development roadmap|five-part roadmap]] is active for place 98732023665160.

| Phase | Installed or prepared | Evidence and remaining work |
|---|---|---|
| Solo play | Practice While You Wait opens the existing public practice menu through a server-validated arrival request. The coach is another entry point. | In one client, the lobby buttons appeared for a waiting player and Practice While You Wait opened the expected panel. Full map entry and normal-match selection handoff need more verification. |
| Tutorial | Learn the Basics opens a private practice pitch with two return-pass partners. Server-confirmed possession, targeted pass contact, shot contact, dash and goal advance the guide. Skip returns to free practice. Replay is available from the lobby. | One client entered through Learn the Basics, spawned near the ball and showed step one with the configured control binding. A Studio dialog interrupted keyboard input. A complete playthrough, skip and replay still need verification. |
| NPCs | Five sanitized imported visuals replaced the existing station rigs. Existing paths, prompts, style showcases and Swordsmith stall were retained. The user corrected the labeling during development. Player-facing names now use Style Merchant, Featured Style, Starter Style, Swordsmith and Practice Coach. | Edit readback confirmed all five role labels and the three role-only prompt names. Original imports and previous rigs are archived under BeforeRoadmapNPCs20261109. Verify each interaction and visual alignment in Play. |
| Crates | Training, Elite and Mythic chests face the lobby approach with distinct pads and short overhead names. Custom prompt rows show prices and odds actions. The client previews the authored lid motion locally, using a static display with reduced effects. | Edit readback confirmed three stands, custom prompts and separate controller keys. Actual prompt interaction, lid motion and input coverage need Play verification. |
| Menus | An isolated Skill Shop preview uses the original UIverse Shop frame and product cards with real Blade Strikers content. | Desktop editor render reviewed for fit. Bear Trap needs its live viewport binding. Functional adoption and the rest of the player menus remain pending. Preview: exports/qa/roadmap-20261109/skill-shop-preview.jpg. |

Four practice-related sources were compared to live, compiled, archived and installed as a guarded batch. Studio compiled 194 active sources after crate prompt installation. The two NPC wording modules also compiled during the role-name correction. The goal remains active. No publish was performed.



## 9 November | One-client QA and original pack rollout

One-client fixtures passed solo entry and return, all five tutorial actions, skip and replay, and normal match assignment handoff. Training crate custom prompts appeared, R opened odds, lid motion restored, and coins held at 843,745. Style Merchant and Swordsmith passed server eligibility checks. User reviewed the Skill Shop and approved original pack layouts for remaining menus. Skill Shop and Daily verified visually in desktop Play. Settings installed and all 17 button bindings retained in a detached check. 194 active sources compiled. Free Spin candidate passed detached binding checks. Remaining menu rollout and device testing continue.


## 9 November | Remaining original pack menus installed

Nine remaining player GUI roots were updated from original pack components. Backups and binding guards retained the original controls, including five regional lock absorbers. 194 active sources compiled. Native single-client menu fixture passed collection, Swordsmith, Settings, Daily, Style Crates, local voting/results, wheel odds, 48 Elite odds rows and 11 donation cards. Sword reveal Continue restored the camera. The follow-up realigned the wheel sword mask and layered eight reveal captions. No economy transactions were requested. Device checks and final native presentation checks remain. Evidence: exports/qa/roadmap-20261109/original-pack-batch.json.


## 9 November | Free Spin and practice on phones

Free Spin and Practice now reflow for phones while retaining their desktop compositions. One iPhone 17 Pro simulator client selected Mount Sagiri Glacier through the visible map card and entered the private Frost arena. The six practice photos and names passed a portrait runtime visual check after the layering and sizing fixes. Free Spin rendered in portrait and showed the featured sword in landscape. A separate presentation-only Training Crate reveal showed Continue and restored the Custom camera when clicked. Installed layout modules passed geometry checks at 401 × 720, 750 × 323 and 910 × 375, with desktop restoration. Studio compiled 213 sources outside the named archive and returned to Edit with simulation off. Shared menus, touch gestures and controller focus still need compact QA.


## 9 November | Shared player menus on phones

Backpack, Swordsmith, Settings and Daily Rewards now use a compact original-pack shell. In one iPhone 17 Pro simulator client, a sword card changed the live preview, Styles and Skills tabs opened, Settings scrolled to Reset, and Swordsmith displayed the last-copy restriction. Daily showed the live Day 2 sword and all 28 card labels fit at usable areas of 401 by 720 and 750 by 323. Desktop composition restored when simulation stopped. The wallet held at 843,745. Studio compiled 214 sources outside the archive and returned to Edit. Touch, controller and remaining compact screens still need verification.


## 9 November | Match screens and Donations on phones

Map voting, match results and Donations now reflow on phone screens using the installed UIverse cards. A one-client iPhone 17 Pro simulator rendered all three arena photos and fit the vote and result labels in portrait and landscape. Map and format buttons activated, Close and Reopen worked, and the losing-team tab showed the correct test player. Match state was client-side only. The active vote restored its desktop geometry when simulation stopped. Donations rendered all 11 tiers in both orientations, scrolled to the final tier and closed in landscape. Every purchase control stayed disabled in preview and coins held at 843,745. Studio compiled 215 sources outside the archive and returned to Edit. Style Crates and Skill Shop need a focused compact pass.


## 9 November | Landscape orientation and standalone shops

Mobile support now targets landscape. The place changed from Sensor to LandscapeSensor, and a fresh client inherited the setting. Both landscape directions rendered Style Crates in two columns with 44-pixel controls, and desktop geometry restored. Training odds displayed its current rates, the drawer closed back to the crate list, Skills switched shops, the Bear Trap viewport loaded and the last skill card was reachable. One iPhone 17 Pro simulator client used mouse input. Wallet held at 843,745. Studio compiled 216 sources outside the archive and returned to Edit with simulation off.


## 9 November | Lobby crates and NPC station checks

The landscape simulator exposed invisible crate billboard actions and a clipped sword odds panel. The crate client now projects the prompt into the safe area, and the odds window fits with a 44-pixel Close. In one iPhone simulator client, actual simulated Touch opened Elite odds, swiped the list and closed it. All 48 labels fit and the final row was reachable. Injected ButtonY opened Mythic odds, although Studio reported Keyboard and zero connected gamepads. Elite and Mythic lids moved about 4.47 studs and returned to rest. Reduced Effects held Mythic static. All five role signs read back and the three vendor prompts opened their menus. The wallet held at 843,745. Studio compiled 216 sources and returned to Edit with all purchase prompts enabled and no temporary fixture.


## Private practice touch and tutorial respawn

Private practice now provides touch Control, Pass, Shoot and Dash. A one-client landscape iPhone simulation completed all five server-confirmed tutorial steps through Touch, including a charged shot across the blue goal line. The fixture positioned the player, ball and camera. Resetting respawned in the lobby and cleared the practice room, ball reference, guide and touch actions. Learn the Basics was available again. Wallet stayed at 843,745. Studio compiled 217 sources and ended in Edit with the fixture removed.


## 10 November | Landscape reward and arena regression

Natural touch entry and return each moved the player while all 60 arena wipe tiles covered the landscape viewport. The camera returned to Custom and all tiles cleared. The first spin check exposed an off-screen wallet target. A fallback now keeps the shared reward coin and total inside the viewport. Replayed Free Spin, Daily and match reward messages showed the expected local totals while the server wallet held at 843,745. Studio compiled 217 sources and returned to Edit with the fixture gone.


## 10 November | Landscape crate and style reveals

Original-pack Skip and Continue controls now use 220 by 44 on the checked landscape viewport and restore their desktop sizes. Simulator Touch skipped and continued through the Training Crate reveal, the style reel and the saved sword reel. The sword camera returned to Custom. The style screen dimmed its background for readable captions. Presentation-only fixtures left coins at 843,745 and commerce sequence at 8. Studio compiled 217 sources and returned to Edit.


## 10 November | Final roadmap audit

All five roadmap phases are installed in Studio. The final landscape check confirmed Touch on the rightmost voting card, the opened admin panel above voting and the shortcut visible after dismissing voting. HUD, admin and boost GUI fingerprints match the saved baseline. Ten live player menu roots, five sanitized role-labeled rigs, all three pairs of custom crate prompts and the archived originals were verified. Studio compiled 217 sources. The isolated checks passed 43 reward, 19 travel and 123 economy cases. The economy expectation was updated to the approved Bear Trap starter and used fake profiles and storage. Studio ended in Edit. The one-client checks exclude physical hardware and real multiplayer. No publish was performed.


## 10 November | Practice Coach and Admin Panel UIverse follow-up

User extended the UIverse scope to Practice Coach home and Admin Panel. The original Store header and card artwork were installed on both Studio GUI roots. The detached comparison preserved 12 practice and 91 admin input, textbox and viewport paths, including all twelve admin pages. Old roots remain in BeforePracticeAdminOriginalPack20261110. A desktop client rendered Practice Coach and the admin Arena page. The Heaven & Hell follow-up found overlapping captions; its single outlined label with a cool-to-warm tint passed the running preview.


The single outlined Heaven & Hell caption was installed in Edit. A fresh Studio client confirmed the blue-to-ember tint, full text fit and active hit target. Play was left open on the Arena page for review.


## 10 November | First-session tutorial

First-session tutorial now starts from server-confirmed new profile creation. Existing accounts and rejoined zero-balance profiles were excluded, and the two lobby buttons were removed. In one landscape Studio client, the automatic admission path reached all five steps with a staged fixture and showed dots, target outlines and touch-action highlights. Touch Skip kept ordinary private practice open. The wallet held at 773,745. The capture background was black even in the untouched lobby, so world guidance was verified through live target and position checks. Studio compiled 218 sources.

## 10 November | Tutorial after a progress wipe

- The admin wipe replaces progress while retaining the profile key and audit receipts. The tutorial originally recognized only a missing key. A confirmed wipe now saves a pending tutorial flag, which the next successful profile load consumes while acquiring its session lock. Retrying the same wipe request does not set the flag again.
- For earlier wipes, a matching latest admin wipe receipt qualifies if the player has no subsequent match, commerce, spin or daily progress. An ordinary returning profile with zero coins still bypasses the tutorial.
- Compiled the three changed modules in Studio and passed 10 isolated fake-store checks covering new and returning joins, wipe and rejoin, wipe replay, a competing lease, and legacy profiles. Installed and read back the three sources in the editable place. Left the real profile's first test join to the user. Cloud rejoin and published servers were outside this check.

## 10 November | Tutorial direction guide

- Increased the size of the ground dots and distributed them across the whole route. A gold chevron ends at the ball, closest eligible pass partner, dash point or center of the blue goal. The shot and scoring steps point to the loose ball until the player has possession. Within 2.5 studs, the target outline takes over.
- A detached one-client Studio fixture verified both arrow tips, a moving ball, the nearest partner, the full-pitch path, dash placement, close-range behavior and cleanup. Compiled and read back the installed module in Edit mode. The geometry was verified in the client. Visual review from the normal tutorial camera remains open.

## 10 November | Practice partner footing

- The two return-pass partners use an R6 rig with zero hip height. The old spawn put their soles 1.85 studs below the turf. Practice now measures the cloned rig's soles and places them 0.03 studs above the floor, using the corrected root transform for later placements. The lobby coach's soles were already level with the plaza.
- Reproduced the original offset in an isolated fixture and checked the correction at two private-room elevations. In a fresh single-client Studio session, opened the coach prompt, selected Pass Training and entered Classic. Both partners replicated at 0.03 studs above the turf. Left that session open for review.

## 10 November | Backpack Styles background

- Styles now uses the same dark preview artwork and projection as Swords. It displays the animated avatar and its scaled strike effects in front of the normal gameplay camera, so the lobby stays visible around the Backpack window. Reconciled the workspace preview module with Studio's existing sword-grip adjustments before editing.
- Compiled and installed the three affected client modules across the two corrections. A fresh single-client Studio test switched through Swords, Styles and Skills and verified the normal camera stayed active. Captured Styles with the lobby visible, the matching artwork loaded, and the animated avatar in the panel. Left Studio open on Styles for review.

## 10 November | Lobby NPC idle loops

- Authored five upper-body idle loops for the installed R6 rigs. The Style Merchant welcomes, the Swordsmith inspects the counter, the Practice Coach cues the field, the Starter Style demonstrator nods with a low sword carry, and the Featured Style demonstrator scans and raises the sword slightly.
- The client poses the anchored head and arms while preserving the imported rest offsets, props, and planted feet. Both showcases retain their style presentation. The controller discovers rigs when they stream in near the lobby.
- Reviewed two angles of the real rigs at rest and at the gesture peaks. Sampled 36 points per loop on detached rigs to check seams, footing and attached props. A fresh single-client Studio test observed movement on all five, fixed stance, both sword grips, and the two running style presentations. Left Studio Play open in the lobby.

## 10 November | Starter and Featured showcase swing

- The two showcase rigs play the original swing sampler's shoulder and neck channels during the attack. Their individual idle loops blend out before contact and resume after recovery. The original strike effect still fires at the authored contact time.
- Verified the authored shoulder poses at contact and follow-through on copies of both R6 rigs. A fresh one-client Studio test saw both swings and strike effects with stable feet and sword grips. Left Play open in the lobby.

## 10 November | Wooden Starter Katana model

- Built the first of the nine katana concepts as an editable Blender model and a textured GLB under `assets/models/wooden-starter-katana`. The model follows the wooden concept's curved hardwood blade, rounded tip, walnut guard and tan diamond wrap. Its origin is at the center of the grip.
- Reviewed the rendered model and re-imported the GLB in Blender. The export contains one mesh, 544 triangles, one UV layer and an embedded 1024 × 1024 color atlas. This was an asset export and round-trip check. Studio import and equipment fitting remain unverified.

## 10 November | Wooden Starter contact VFX audition

- The equipped starter template has no native effects. The catalog Wooden Sword has a smoke beam and four particle layers. The new audition reuses its Spec22 texture for warm flecks, Katana of Deflection's Star103 for a brief contact tick and the existing Shockwave library dust for sawdust. The recipe is saved as `assets/vfx/wooden-starter-contact.luau`.
- Reviewed early, middle and late phases in Studio Edit using the current wooden sword as the stand-in. Verified that the saved Luau recipe emits three burst layers with no idle emission and removed the audition fixture. The new GLB and the gameplay hit event were outside this check.

## 10 November | Wooden Starter contact wiring and fit preparation

- Installed the server and client contact wiring in Studio Edit. A confirmed ball hit sends the contact frame for a sword tagged `BSWoodenStarterContact`. The client plays Sawdust Pop within its existing effect budget and respects Reduced Effects.
- Isolated server checks covered tagged hit, untagged hit, miss and lobby swing. A single-client Studio test delivered fixture events through the normal effect remote and verified three emitters, cleanup and Reduced Effects suppression. A detached fit using the GLB's measured bounds aligned with the current starter length and grip profile.
- Roblox Open Cloud returned an upload-folder denial before creating an asset, including after the user indicated approval. The original equipped model is still in its catalog slot. The imported texture and in-hand fit remain to be checked on the actual katana.

## 10 November | Wooden Starter Katana installed

- After the user saved the approved upload folder, Roblox approved model asset `74578495160993`. Studio imported mesh `89357162208821` with wood texture `133517700171424`. The fitted copy retains the 3.5085-stud starter length and the original `Wooden_Sword` inventory key. The old catalog model is archived under `BeforeWoodenStarterKatana`.
- Verified the loaded texture in Studio and measured the equipped grip alignment in a fresh single-client Classic practice session. A real ball strike with the equipped katana released the ball and created all three Sawdust Pop emitters at contact. Verified cleanup, removed the test observers, and left the practice client open. The place was not published.

