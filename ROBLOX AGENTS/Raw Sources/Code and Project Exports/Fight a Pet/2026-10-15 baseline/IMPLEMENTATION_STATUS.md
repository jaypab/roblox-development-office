# Fight a Pet implementation status

**Camera correction (2026-10-15):** PetMountClient now locks the pointer during fallback right-mouse orbit, releases it on mouse-up/focus loss, supports full horizontal rotation and a wider pitch range, computes touch-look from touch position changes, and accepts right-stick look. Native PlayerModule clients explicitly use Roblox's Custom camera. Fourteen actual virtual-input desktop checks passed, including 360-degree rotation, vertical look, zoom and cursor restoration (`tests/camera-input-results.json`). Touch and gamepad changes were not verified on physical devices.

**Tiered enemy update:** see [TIERED_ENEMY_STATUS.md](TIERED_ENEMY_STATUS.md). All waves now contain five normal animal-pack enemies, with four standards and one boss every fifth stage. Four tiers, procedural Idle/Walk replacements for all 164 animals, obstacle navigation, and readable boss tags are installed. The current build has 15,955 instances and 30 verified source scripts, including the full animal pack; these counts supersede the older counts below.

**Current world:** see [WORLD_ENVIRONMENT_STATUS.md](WORLD_ENVIRONMENT_STATUS.md). The Ancient Temple / infinite Z-axis biome system supersedes the older seven-room map descriptions below. The current build has 755 instances and 25 verified sources. Eight gardens, eight spawns and 32 pet beds are present; 104 world checks and 62 current temple garden checks passed.

The attached specification titled Fight For Pet applies to **fightApet** by explicit user confirmation. The separate Fight For Pet project is not modified.

## Current artifacts

- `fightApet.rbxl`: user-saved Studio place, preserved unchanged by the build script.
- `build/fightApet-current.rbxl`: separate build preserving all saved instances and updating 20 script sources and including the normalized Chupacabra rig.
- `src/`: editable game source.
- `references/`: specification, map, original-place backup, and extracted asset metadata.
- `tests/runtime_acceptance.server.luau`: Studio-only integration harness. Run as a server Script during a dedicated local playtest with the player at the ranch. It temporarily changes the session profile and restores it afterward. Do not deploy this test in a published game.
- `tests/acceptance-results.json`: latest 40-check result, run after the dungeon Loading-state, physical stage crossing, and extraction-clear fixes.

## Verified in Studio on 2026-10-15

- Nine Animal Pack rigs are imported, including Chupacabra, Griffin and T-Rex.
- Shop, ranch, incubator, garden, and seven sequential stage rooms exist.
- 60% Common and 0.01% Ancient rarity configuration sums to 100%.
- Currency hatching updates the server pet inventory and rejects repeated requests during cooldown.
- Mount has RigidConstraint, GuardianTurner, and GuardianMover; stationary position drift measured zero during the test window.
- Spatial attack damages an enemy inside range and excludes an enemy outside range.
- Room clear opens the forward barrier and heals 12.5% rounded upward.
- Duplicate egg pickup is rejected; a fourth egg is rejected at base capacity three.
- Extraction remains active after one second and banks eggs after the three-second channel.
- Mount death discards run eggs while preserving banked eggs and collected shards.
- The startup race discovered during the first test was fixed by a Loading state that excludes combat ticking and extraction until room setup finishes.
- Default Studio viewport restored after phone checks; playtest stopped.
- All six stage boundaries advance to the next room when crossed after clearance. This was verified with controlled server positioning, not a full manual traversal.
- Boss red telegraph was created; remaining inside damaged the mount, while moving outside avoided damage.
- Clearing a room during extraction preserved the channel and awarded healing/loot exactly once.
- Both supplied icon ImageLabels reported IsLoaded=true in the live client.
- Four additional extraction-race checks passed (`tests/extraction-race-results.json`): injected save failure preserves the active run, rolls back banked eggs, death cancels an active extraction timer, and death during extraction retains shards. This uses a failing Save stub in a session-only Studio profile; it does not prove real DataStore error/retry behavior.
- Portrait iPhone 17 Pro and landscape iPad Pro M5 inventory screenshots show the pet grid and both action buttons within the viewport. Device-emulation click activation was unreliable through MCP, so actual touch interaction remains unverified.
- A real HatchEgg remote request deducted 25 shards and produced a Rare Lion. The shaking egg and resulting pet reveal were visually inspected; the reveal fits iPhone portrait.
- A 1.5-second W-key input moved the mount approximately 41 studs. Rider and mount retained their relative vertical offset; this is a basic movement check, not exhaustive jitter testing.
- A subsequent 12-second movement sample covered 160.25 studs using W/D/S/A input. Maximum measured rider attachment separation was zero, maximum vertical drift was 0.000000381 studs, and maximum sampled speed was 31.35 studs/s (`tests/movement-results.json`). Network-latency/multiplayer jitter remains untested.
- Real SetGarden remote calls removed the equipped mount, created one garden model, and increased passive Power from 2 to 3 over an 11-second observation. Recall removed the garden model and EquipPet restored the mount.
- Real Dismount, SetGarden, and EquipPet requests during an active dungeon left InRun=true, Mounted=true, the RigidConstraint intact, and zero garden pets.
- Fixed stale garden action labels after an inventory update. A live client test verified SEND TO GARDEN changes to RECALL FROM GARDEN and back after recall (`tests/garden-label-results.json`).

## Completion is NOT yet proven

- Place is now published: PlaceId 138632412329123, GameId 10770940074. Studio API access is enabled and the real player session reports Persistent. Ten isolated production DataStore checks passed, including saved egg recovery, shards/power recovery, idempotent extraction commits, competing-session lease rejection, and lease release. Full real-player cross-server rejoin and production service-failure recovery still need verification.
- By user request, inaccessible Idle/Walk assets are replaced by procedural animations for the eight original rigs. Chupacabra uses a procedural Idle and the user-provided Walk. All 27 Idle/Walk/ReturnedIdle client checks passed with no missing configured bones. The original inaccessible Animation objects remain in templates as asset provenance but MountManager skips loading them.
- Phone/tablet inventory and phone hatch overlays were visually inspected. Emulated touch opened the inventory, selected a pet, closed inventory, and confirmed the hatch reveal. Small-phone button targets were enlarged to at least 44.8px at the minimum UI scale. Physical-device hardware interaction remains unverified.
- A continuous seven-stage automated traversal passed with normal Epic Chupacabra stats (405 HP, 48 damage): physical boundary crossing, normal combat, boss defeat, and extraction completed in 71.48 seconds. Steering was programmatic; full manual traversal and multiplayer/network conditions remain unverified. Two StudioTestService multiplayer launch attempts connected zero simulated clients, so no multiplayer assertions executed.
- The integration test passing does not prove all acceptance criteria above.

## Rebuild

Run `python tools/package_sources.py`, then `python tools/build_place.py` from this project directory. The latter uses the local saved `fightApet.rbxl` as the instance-preserving base, inserts the exported normalized Chupacabra when absent, and writes the separate build output.

## Chupacabra animation update
- Imported the matching Normal.Chupacabra rig into the open Studio place, with user-provided Walk 101839855521067.
- Verified Walk length 0.8 seconds, advancing playback, and nonidentity client bone transforms.
- Original Chupacabra Idle failed to load. Added a procedural breathing/head idle in PetMountClient and a mount animation skip for the unavailable Idle; deployed both sources and the rig attribute to Studio.
- Procedural idle runtime test passed after Studio reconnected. Client head rotation changed 1.394 degrees during idle. Walk loaded at 0.8 seconds during movement and stopped after movement; idle resumed with a further 0.569-degree head change. Playtest stopped afterward.
- Chupacabra is in the Epic hatch pool. A controlled hatch charged 25 shards, returned Epic Chupacabra, and displayed its reveal and inventory label.
- Reproducible rig importer: build/import_chupacabra.luau. The user-saved base place does not yet contain this new rig. build_place.py now inserts references/Chupacabra-studio.json when absent; the separate build contains 750 instances, including the normalized rig and its Walk ID. Binary round-trip verified, but opening this generated build in fresh Studio remains unverified.

## Latest runtime checks
- tests/continuous-traversal-results.json: all seven stages reached, boss defeated, extracted, normal combat and physics; only initial entrance setup used teleport.
- tests/persistent-storage-results.json: 10 real DataStore checks passed and isolated negative-user-id test key removed; real player data was not modified by the isolated probe.
- Playtest stopped after verification. Current published place identity: fight a pet / 138632412329123.

- Build pet serialization checked against all exported non-reference properties (names, meshes, bones, dimensions, colors, materials, animation IDs); the current Studio place remains the runtime-tested authority.

## Mobile interaction fixes and verification
- tests/mobile-interaction-results.json records Samsung Galaxy A06 landscape and iPhone 17 Pro portrait checks.
- Emulated touch drove the mounted pet 37.49 studs with the custom joystick. The duplicate default thumbstick is hidden when the fallback is in use; the default jump button remains visible.
- PetMountClient now adopts controls if PlayerModule appears after initialization. This branch was code-inspected; a naturally late PlayerModule did not appear in the final session.
- Shared buttons have a minimum logical width/height of 64px for fixed-size dimensions. Inventory action layout, close button, extraction/dismount actions, and hatch confirmation were adjusted.
- MCP touch coordinates need device-to-camera offsets; several early click attempts missed due to the testing tool coordinate mapping. Successful activation was verified from UI state changes.
- Device simulation, scaling mode, and orientation restored to default/FitToWindow/landscape; Play stopped.

## New procedural pet animations
- Added PetAnimationConfig (shared rig profiles) and PetAnimator (client bone animation); 20 deployed source scripts.
- Cat, Wolf, Lion and Bear use alternating diagonal steps, breathing, head motion and tails. Bunny uses paired-leg hopping. T-Rex has alternating biped steps, arms, jaw and tail balance. Griffin and ClassicDragon include wings and tails.
- Chupacabra retains uploaded Walk 101839855521067 and procedural breathing/head Idle.
- Authored offsets are transformed into each imported bone's rest axes. Previous base transforms are restored before Animator evaluation so offsets do not accumulate.
- Fixed Model replication timing: waits for the profile attribute and registers bones delivered after the model.
- tests/pet-animation-results.json: 27 checks passed, covering Idle, Walk, ReturnedIdle for all nine pets. Chupacabra external Walk length remains 0.8 seconds. No inaccessible-animation load errors appeared in the final solo session.
- tests/multiplayer-isolation-results.json: two launch attempts; zero clients joined, including after AddPlayers. Gameplay isolation checks remain unexecuted. The temporary Edit-mode harness was removed.
- Final preview showed multiple rig poses; this is a visual spot-check, not detailed frame-by-frame animation quality acceptance.
- Play stopped; runtime-only gallery and test objects removed automatically.

## Eight-player ranch correction
- User clarified that fight a pet is an eight-player game, requiring eight gardens and eight spawns.
- Rebuilt the Studio hub as a 330 x 300 stud ranch with four private numbered gardens on each side of the main path, each with four pet beds and a SpawnLocation.
- Shared shop remains west of the ranch; incubator/plaza and Stage 1 entrance remain east. Expanded mounted movement bounds include the full shop and both garden rows.
- Added RanchManager: server assigns one free plot per player; sets RespawnLocation; labels ownership; positions garden pets within the owner's beds; releases and clears the plot on leave.
- Extraction and character respawn use the assigned home spawn instead of a shared coordinate.
- Prior map preserved in ServerStorage.FightAPetWorld_BeforeEightPlots in the current Studio place.
- WorldBuilder uses LayoutVersion=2. Builds based on the older saved place regenerate the expanded world when Play starts; the open Studio Edit world is already expanded.
- tests/eight-player-ranch-results.json: 62 checks passed. This uses the real local player plus seven lightweight assignment fixtures; it verifies eight unique slots/spawns, four owned garden pets per fixture, ninth-player rejection, plot reuse, expanded movement bounds, extraction home return, and death home return. It does not prove eight network clients.
- First extraction assertion used a fixed 3.5-second deadline and ran before the persistent save finished. Test now waits for completion (up to 15 seconds); verified return distance zero.
- 21 source scripts packaged and binary source round-trip verified.
- Studio's Players.MaxPlayers currently reads 60; the saved Creator Dashboard limit has not been independently verified. Roblox documentation says this is configured through the place's Creator Dashboard settings. Connected browser is not signed in; user was asked to sign in or set Max Players to 8. This setting has NOT been changed by the assistant.
- Temporary earlier isolation harness and workspace test-enable attribute were removed before the map rebuild. Play stopped after ranch tests.
