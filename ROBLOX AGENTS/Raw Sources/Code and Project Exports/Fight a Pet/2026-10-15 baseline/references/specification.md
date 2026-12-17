# MASTER TASK SPECIFICATION: "Fight For Pet" End-to-End Implementation

## 1. Project Context & Vision
You are building "Fight For Pet" (Roblox), a hybrid Pet Simulator and Action Dungeon Crawler. Players hatch pets in a central Safezone Hub, equip them as physical mounts, and ride them into linear, sequential combat stages. 
The core gameplay relies on a "push-your-luck" extraction mechanic:
*   **The Mount is the Weapon:** Players do not fight; the mounted pet handles movement, auto-attacking, and acts as the player's health pool.
*   **Progression & Penalty:** Clearing stages drops unhatched eggs and mutation shards. Players can extract anytime. If the mount's HP hits 0, the player dies, losing **all unhatched eggs** from that run, but retaining collected shards.

## 2. Reference Materials & Local Asset Bindings
You must strictly utilize the following developer-provided references and local assets:
*   **Map Layout:** `map ref_2.png`[cite: 12] — Strict linear sequence: Shop -> Ranch/Safezone Hub -> Stage 1 -> Stage 2 -> Stage 7.
*   **Pet Models:** `Massive Animal Pack v1_2.rbxm`[cite: 13] — Use these rigged creatures (e.g., Griffin, T-Rex) for hatched pets. They include `Idle` and `Walk` animations.
*   **Mount Physics:** `Ride A Pet 98% working_2.rbxl`[cite: 14] — Use the `GuardianTurner`, `GuardianMover`, `AlignOrientation`, and `RigidConstraint` configurations to weld the player and control the pet.
*   **UI Style Guide:** `FULL HUD UI PACK Simulator (1).rbxl`[cite: 4] — Replicate the visual style: pill-shaped frames, `UICorner`, thick `UIStroke` outlines, bright `UIGradient` fills, and `FredokaOne` / `BuilderSans` fonts.
*   **Local Icons:** Bind GUI ImageLabels to `C:\roblox stuff\assets\icon\icon_09.png` (Heart/HP) and `C:\roblox stuff\assets\icon\icon_02.png` (Gold Coin/Shards)[cite: 6, 8]. Inspect the UI pack/videos for suitable placeholders for the Backpack and Extra Skill icons until dedicated PNGs are provided.

## 3. Architecture & Service Structure
Organize the implementation cleanly across client and server:
*   **ReplicatedStorage:** `Config` (StageConfig, RarityConfig, PetStatsConfig), `Remotes` (RequestExtract, CollectEgg, PetDamaged, RunEnded, HatchEgg, EquipPet), `Assets` (VFX, EggModels).
*   **ServerScriptService:** `CombatServer` (MountManager, DungeonEngine, CombatValidator, RunSessionManager), `HubServer` (HatchService, InventoryManager).
*   **StarterPlayerScripts:** `CombatClient` (PetMountClient, DungeonHUDController, RadialFXRenderer), `HubClient` (InventoryUIController, HatchingAnimations).

## 4. Phase 1: Safezone Hub & Hatching System
*   **World Layout:** Construct the physical Safezone matching `map ref_2.png`[cite: 12]. Include a physical barrier/gate leading to Stage 1, an Egg Incubator, and a designated "Garden" zone for passive power generation.
*   **Hatching Engine:** Player interacts with the Incubator. Server deducts currency and rolls rarity (Common 60% to Ancient 0.01%). Client plays a 3-second shaking UI animation revealing the pet.
*   **Inventory UI:** A `ScrollingFrame` with a `UIGridLayout` showing hatched pets. Clicking a pet allows the player to "Equip as Mount" or "Send to Garden".
*   **Equip & Mount Logic:** Despawn current pet, clone the new pet from `Massive Animal Pack v1_2.rbxm`[cite: 13], apply the `RigidConstraint` and `AlignOrientation`/`AlignPosition` physics from the `Ride A Pet` reference[cite: 14], and trigger the `@Idle` animation.

## 5. Phase 2: Dungeon Engine & Combat Loop
*   **Sequential Stages:** Scripted barriers separate linear rooms. Player enters; rear barrier seals. Mobs spawn.
*   **Radial Combat:** Client projects a circular ground decal indicating attack radius. Server runs a continuous spatial query (`Workspace:GetPartBoundsInRadius`) on a 0.6s interval. Enemies inside take the pet's base damage.
*   **Room Clear & Bosses:** When `MobCount == 0`, drop physical eggs/shards, instantly drop the forward barrier, and heal the mount by 10-15% max HP. Boss stages (e.g., Stage 7) feature red ground telegraph AOEs that players must manually dodge.
*   **Dismount Lockout:** Manual dismounting is strictly disabled during active dungeon runs to prevent hitbox exploits.

## 6. Phase 3: Loot, HUD, & Extraction Penalty
*   **Backpack Constraint:** Players have a run-specific backpack limit (base: 3). If full, reject egg pickups and flash a "BACKPACK FULL!" warning.
*   **In-Run HUD (`DungeonHUD`):**
    *   *Bottom Center:* Pet HP bar (smooth tweening, uses `icon_09.png`) and formatted Damage Stat label.
    *   *Left Side:* Backpack Tracker (`Current/Max`) and Currency Pouch (uses `icon_02.png`).
    *   *Top Center:* A prominent "Return to Ranch" extraction button.
*   **Extraction Success:** Clicking "Back" initiates a 3-second channel. On success, server saves unhatched eggs to persistent inventory and teleports player to Safezone.
*   **Failure Penalty:** If Pet HP hits 0, freeze input, show full-screen "YOU DIED..", permanently destroy all unhatched eggs in the run backpack, retain shards, and teleport to Safezone.

## 7. Acceptance Criteria
* [ ] Safezone is laid out linearly leading into Stage 1.
* [ ] Purchasing an egg correctly rolls a pet from the Animal Pack and updates the UI grid.
* [ ] Equipping a pet welds the player to the mount using the specified constraints without physics jitter.
* [ ] Radial attack accurately ticks server-side damage to mobs within the visual ring.
* [ ] Run extraction safely saves eggs; mount death permanently wipes unhatched eggs while keeping shards.
* [ ] The HUD scales correctly across devices, utilizing the Simulator UI pack's visual identity and specified local icons.