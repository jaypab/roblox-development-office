# Fight a Pet — infinite tiered animal waves

Implemented and verified in Studio place **138632412329123** on 2026-10-15. The specification's “Fight For Pet” title applies to this fightApet project by the user's earlier clarification. Source specification: references/tiered-animal-specification.md.

## Current behavior

`ReplicatedStorage["animal pack"]` now holds the imported pack, relocated from its old Workspace display. Normal, Gold and Diamond assets are preserved. `AnimalCatalog` recursively discovers eligible rigs; DungeonEngine no longer selects enemies from the fixed friendly PetModels paths.

| Stage bracket | Standard pool | Boss pool |
| --- | ---: | ---: |
| 1–10 | 13 small/farm animals | 3: Chupacabra, Minotaur, Cerberus |
| 11–20 | 63 domestic/wildlife animals | 8 mythical guardians |
| 21–30 | 29 large predators/herbivores | 6, including Kraken, Hydra and Wyvern |
| 31 onward | 39 prehistoric/fantasy animals | 3: Leviathan, T-Rex, Classic Dragon |

There are **164 eligible normal animals**, separated into StandardMobs and BossMobs dictionaries with four tiers. The scan rejects 330 variant models. Name tokens, variant attributes and ancestor groups exclude Gold/Golden/Diamond; true Normal species named Goldfish or GoldenRetriver remain eligible. Classification rules use species names/themes, without hardcoded model paths. Scanning happens at runtime; restarting Play includes newly imported species. Unknown wildlife defaults to tier 2, while threatening dragon/kraken/etc. names are boss-only.

Every wave has exactly **five enemies**. Ordinary stages select five standards. Every fifth stage selects four standards at X offsets −32, −17, +17 and +32, plus a boss at X=0 farther back. The boss receives a larger normalized model scale, fivefold base HP, increased damage and a distinct red/gold BOSS tag. Models are fitted to room dimensions before the boss multiplier is applied. Standard formation uses X offsets −28, −14, 0, +14 and +28.

StageConfig.EnemyStats uses tier base stats and polynomial stage growth, with no terminal stage or stat cap. This avoids the early numeric overflow of exponential scaling. Contact damage uses each enemy's own damage; boss telegraphs use the living boss's damage and stop after its defeat. A stage clears only when all five enemies are dead.

EnemyNavigation pursues the mount directly when clear and uses PathfindingService waypoints around obstacles. Enemies wait while a blocked path is being computed and return to Idle when close to the mount.

## Animation replacement

All eight sampled original Idle/Walk track pairs returned zero lengths because the assets were inaccessible to this experience. The user explicitly authorized replacement procedural animations. EnemyMotion now supplies authored Idle/Walk motion for 12 skeleton families, with rest-axis conversion and smooth state blending. EnemyAnimator evaluates Bone.Transform on the client; the server keeps each Animator and replicates Walking/AnimationState. This is a procedural replacement, not a claim that new Roblox animation IDs were uploaded or that the inaccessible original tracks now load.

## Acceptance audit

| Requirement | Authoritative evidence |
| --- | --- |
| Discover animals from the target folder | Current Studio folder; AnimalCatalog.Scan; all 30 installed sources match packaged sources apart from trailing whitespace. |
| Exclude every mutation variant | Full-pool ancestry checks, synthetic variant labels/groups, and 200 seeded selections across stages 1–100. |
| Five standards on stages 1–4 | Actual DungeonEngine.SpawnStage integration checks for each of stages 1, 2, 3 and 4. |
| Four standards and one intimidating boss on stage 5 | Actual stage 5 composition, boss-only classification, tag, scale, centered placement, and last-enemy clearance checks. |
| Tier variety changes by stage | Bracket boundaries 10/11, 20/21 and 30/31, actual spawns through stage 10001, and all four populated pools. |
| Infinite stage-based HP and damage | Increasing finite stats sampled through stage 10001; actual enemies carry expected tier and stage stats. |
| Idle and Walk animations | All 164 normal rigs passed live-client Idle → Walk → Idle bone-motion checks (492 assertions). Actual server navigation switches enemy animation state. |
| Obstacle navigation | Four checks: wait when blocked, compute a route around a stone wall, follow an off-axis waypoint, and return to Idle near the mount. |
| Existing environment and eight-player home layout retained | 104 world checks and 62 garden checks, including extraction and death at assigned homes. The garden harness temporarily holds movement to prevent live input from invalidating position assertions. |

Saved results: tests/tiered-enemy-final-results.json (**881** checks), tests/enemy-animation-final-results.json (**492**), tests/enemy-navigation-results.json (**4**), tests/world-progression-results.json (**104**), tests/eight-player-ranch-results.json (**62**). Server/client console had no game errors after final tests. Server tests use a real local player and controlled stages/fixtures; they are not an eight-network-client test or a full manual infinite run.

Visual review: build/tiered-boss-wave.png shows a tier-4 wave with four standards flanking Leviathan and a readable boss HP tag. All rigs received functional animation checks; detailed animation art review was a spot-check.

## Artifacts and cleanup

- Current connected Studio is back in Edit mode. Eight gardens, eight spawns and StreamingEnabled remain present. Temporary runtime tests and camera overrides disappeared when Play stopped.
- build/fightApet-current.rbxl contains **15,955 instances and 30 verified script sources**, including the full 15,195-instance animal pack. The original fightApet.rbxl is preserved.
- `python tests/verify_enemy_pack.py` verifies pack instance/property identity, original mesh/texture/clip IDs, and valid reference/SharedString remapping. The original pack includes 10,260 bones and 328 clips. Binary merging follows the [rbx-dom format](https://dom.rojo.space/binary.html).
- Opening the generated place in a fresh Studio process remains untested; the connected Studio implementation was tested directly. The build upgrades its older saved world geometry when Play starts.
- No publishing or Creator Dashboard matchmaking change was performed. The earlier eight-client isolation and Max Players setting verification remain separate outstanding setup items.
