# HUD startup and movement repair — 2026-10-21

## Confirmed cause

The current Studio HUD lacked `HUDZones.RunStage`. `DungeonHUDController.Init()` asserted on that missing label, aborting `ClientMain` before `PetMountClient.Init()`. The server had already mounted the player and placed the Humanoid in PlatformStand, so neither default walking nor mount controls could move the player.

## Applied fixes

- `src/ClientMain.client.luau`: initialize pet movement before binding the HUD. Future UI initialization failures cannot prevent this movement controller from starting.
- `src/DungeonHUDController.luau`: recreate the optional RunStage caption if it is absent. Restore the saved StarterGui caption too.
- `src/FantasyTheme.luau`: mark generated shadows with a stable `FantasyShadowFor` identity and reuse matching shadows after an editor rename.
- Current saved HUD: align the egg group, egg icon, egg text and mutation counter at the top-left, away from the bottom-left multiplier list; reuse the renamed mutation shadow. Other authored group positions were preserved.

## Verification

- Fresh startup: `MountControls` exists, live currency labels update, and `FightAPet client ready` is reached.
- Studio game-input API W key held650ms: mount moved53.0007studs at TargetSpeed80.
- Dismount: Mounted=false, PlatformStand=false, WalkSpeed16. W held600ms moved the character9.8668studs.
- Missing-caption regression: temporarily detached the saved RunStage caption, started a fresh Play, and confirmed `captionRecovered=true`, `movementInitialized=true`, plus `Restored missing HUD RunStage caption` and `FightAPet client ready` in Output. Restored the authored caption and removed the regression fixture afterwards.
- Actual game-input interactions passed for Index open/filter/close, Settings toggles and full music cycle, Shop→Upgrades, Admin category swaps, and invalid amount rejection. Both cosmetic preferences were last explicitly setOFF and music restored100% during the session.
- Invalid Admin amount displayed `COMMAND REJECTED`, the sound was loaded and its Played event fired, and the Run button remained available. No valid Admin grant command was submitted.
- Desktop modal close restored health/menu visibility. Phone-sized live Index filter input rendered the selected Diamond category correctly.
- Tablet-sized live rendering was inspected at reduced presentation scale. Some subsequent game-input actions resolved unexpected UI state, so broad tablet interaction acceptance is **not claimed**. The temporary viewport host was restored/removed. No sale confirmation, crafting confirmation, rebirth, hatch purchase, claim or valid Admin grant was intentionally submitted. Runtime profile/mount state changed during the review; it was not a controlled account-state baseline, and no blanket unchanged-profile claim is made.
- Windows screen helper repeatedly returned Codex screenshots with Studio target metadata and cancelled actions for user-input detection, even after the user reauthorized control and reported Studio foreground/idle. No Windows inputs were issued against a Codex screenshot. Studio game-input API checks are distinct from physical-device touch testing.

## Saved artifacts and remaining scope

Studio instance `5e6f5d03-7543-4a44-b5fe-c9fc3676ef61`, place138632412329123, left in Edit mode. Temporary Play QA scripts ended with the session; the saved missing-caption fixture was explicitly removed.

Current export572authored GUI instances; standalone `build/MainHUD.rbxm`; separate `build/fightApet-current.rbxl`16623instances/95sources. All95Studio Edit source classes and normalized UTF8length/Adler32 matched the package before the final GUI-only egg-icon alignment. Independent binary verification passed23052GUI-property assertions after that alignment. The final exported egg-icon position/size match the applied Studio values. No publication was performed.

The reported movement failure is repaired and verified both mounted and on foot. Full earlier material-kit acceptance still has device/emulator interaction coverage limitations; renewed user permission is no longer the blocker. See `VERIFIED_UI_STATUS.md` for the earlier material audit, superseded by this checkpoint where facts differ.

## [2026-10-21] Supplied material UI acceptance completed
User explicitly requested retry. Temporary live-controller responsive review executed successfully; prior usage-limit review failure resolved. Phone750x323Settings buttons changed ring/damage attributesOFF and close restored HUD. Tablet1024x710virtual safe area (0.5presentation) passed Shop/Sell navigation, actual hit targets, Sell All enabling long confirmation, Clear disabling to Pebble, Rewards category image switching, Index Gold filter/scroll (Y100)/close. No sale confirmation or reward claim submitted. Restored normalHUD/removed fixture and stopped Play. Actual physical-touch/device-emulator testing is not claimed; verified Studio viewport/controller/game-input coverage is recorded explicitly. All original material requirements and supplemental tab/Admin states have scoped source/render/runtime evidence; missing RunStage/movement regression already repaired. Final source parity95/95, uploaded crop hashes23/23, current authoritative savedHUD569nodes, standaloneHUD plus16620instance separateplace,22896decoded GUI assertions pass. Studio Edit, no publication. Captures and completion audit: C:/roblox stuff/game/fight a pet/VERIFIED_UI_STATUS.md; [[Verified UI Material Kit 2026-10-21]]. This supersedes earlier pending/blocked acceptance entries.
