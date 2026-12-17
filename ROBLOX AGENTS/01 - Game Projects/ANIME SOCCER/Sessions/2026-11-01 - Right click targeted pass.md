---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-11-01
updated: 2026-11-01
---

# Right-click targeted passing — 1 November 2026

Added the user's requested teammate-selection pass. With possession, **hold right mouse, aim at a teammate to highlight/select them, then release to pass**. The current selection is outlined in white/gold and named in the HUD. Shift Lock uses the center of the viewport for selection. Practice teammate bots are eligible; opponents, self, dead, offscreen and out-of-range actors are excluded. No selection cancels the held charge instead of firing an untargeted shot. Focus loss, menu, respawn, timeout and loss of possession clear selection. Left-click keeps the existing facing-based shot/pass controls.

The same ChargeInput BeginCharge/BSCharging path drives the approved hold, charge meter and server StrikeWindup sword animation. Right-click release sends only the selected actor ID. BallService validates possession, membership, team, target life/position/range and practice-bot restrictions, then schedules the existing authoritative sword contact delay/window. At contact it revalidates both actors and possession and rejects recipient respawn/team change/disappearance. Direction uses the recipient's current position relative to the ball. Tap/held power reuses existing pass/shot speed tuning. The released ball travels normally and can be intercepted; there is no homing or automatic recipient possession. F retains receiving/dribbling. No damage, stun or foot-kick mechanic.

Prototype settings: TargetPassRange=160 studs and PassSelectPixels=150 screen pixels. GDD controls were updated to record this explicitly requested addition and its exception to character-facing aim. No changes to official waiting/team selection, bot roster policies, dash/jump physics, sword assets or approved animation IDs/data.

Changed src/Server/BallService.luau, Game.luau; src/Client/ChargeInput.luau, Controller.client.luau; src/Shared/PrototypeSettings.luau. Added src/Client/PassTarget.luau. Live sources were inspected and guarded; backup ServerStorage.BladeStrikersArchive.BeforeTargetPass20261101 and exports/qa/backups/pre-target-pass-2026-11-01.json. Six affected Studio modules/scripts compiled and exactly matched local payloads. tools/implement_target_pass.py reproduces the edit from that captured baseline; exports/qa/target-pass-sources-2026-11-01.json records the final sources.

Verification: **29 targeted-pass checks**, **32 existing ball checks**, **16 existing charge-input checks** passed in Studio. Fixtures cover malformed/self/opponent/unknown/range/invalid-movement targets, possession, windup/contact timing, current recipient position, light/held power, no automatic claiming, possession loss, team change, respawn/disappearance, practice-only bots, no-target cancellation and unchanged facing-based left-click. The existing tests retain their isolated-module scope.

Actual one-client input test used mouse down/up through the production Controller: Striker 2 highlighted, charging observed, approved sampled swing observed, ball ownership released and velocity toward selected teammate recorded (about 102.26 total speed at the strongest sampled moment). A separate actual right-click with no target left possession intact, BSCharging false and highlight disabled. Screenshot RightClickPassSelection was inspected and showed the intended teammate outline, recipient name/release instruction, charge meter and new controls text. A staged stationary two-bot practice fixture made the selection deterministic; its temporary frozen roots and disabled bot decision step were restored, then Play was stopped, removing all runtime fixtures. No bot test is claimed as real networking.

Initial mouse-release dispatch omitted coordinates and failed; the completed actual down/wait/up test supplied position in the same batch, within the existing 4-second charge timeout. An initial asset-path mouse action was rejected because it targeted a Part instead of GUI; the completed input tests used viewport coordinates. These dispatch failures are not passes. No place publication or cloud-save completion is claimed. Studio is restarted in one-client Play for user review. Evidence exports/qa/target-pass-2026-11-01.json and tools/verify_target_pass.luau. Real-network concurrency and human feel approval remain unverified.
