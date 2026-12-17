# TASK SPECIFICATION: Infinite Stage Engine & Tiered Animal Spawning

## 1. Project Context
We are expanding the linear dungeon crawler combat loop for "Fight For Pet" into an infinite stage progression. The developer has imported the enemy/pet models into the project under a folder named exactly `animal pack`. This folder contains Normal, Gold, and Diamond variants of various creatures. 
**Crucial Distinction:** The Gold and Diamond variants are strictly for the player's Mutation/Enhancement system. The dungeon stages must ONLY spawn the base (Normal) animal variants as enemies. To support infinite stages, the spawning engine must progressively introduce different, visually tougher base animals as the stage level increases.

## 2. Objective
Update the `DungeonEngine` and `StageConfig` to dynamically pull ONLY base/normal enemy models from the `animal pack` folder. Implement a tiered wave structure where standard stages contain 5 standard enemies, every 5th stage contains 4 standard enemies and 1 Boss enemy, and the specific animal models selected scale in visual intimidation and base stats as the stage number climbs.

## 3. Reference Materials
*   **Target Folder:** `ReplicatedStorage["animal pack"]`
*   **Variant Rule:** Strictly filter out any models labeled or grouped as "Gold" or "Diamond".
*   **Boss Logic:** "Intimidating" base creatures must be reserved for the Boss slot (e.g., Kraken, Cerberus, Leviathan, Minotaur, Dragon, Wyvern).

## 4. Detailed Functional Requirements

### 4.1. Animal Classification & Dynamic Tiering
*   Create a categorization script or module that scans the `animal pack` folder and ignores any Gold or Diamond variants.
*   Separate the remaining base animals into two primary dictionaries (`StandardMobs` and `BossMobs`), and subdivide them into progression Tiers based on their names/themes to ensure visual variety as the game gets harder. For example:
    *   **Tier 1 (Stages 1-10):** Snail, Chicken, Pig, Cow, Bunny.
    *   **Tier 2 (Stages 11-20):** Dog, Cat, Fox, Turtle.
    *   **Tier 3 (Stages 21-30):** Bear, Tiger, Gorilla, Rhino.
    *   **Tier 4 (Stages 31+):** Prehistoric and fantasy base creatures.
    *   *Apply a similar tiering system to `BossMobs`.*

### 4.2. Infinite Spawning & Scaling Logic
Modify the wave spawner in the `DungeonEngine` to follow this strict sequence:
*   **Determine Spawn Pool:** Based on the current `StageNumber`, select the corresponding Tier of animals from the dictionaries.
*   **For Stage % 5 ~= 0 (Standard Stages: 1-4, 6-9, etc.):**
    *   Spawn exactly **5** random models from the active Tier's `StandardMobs` list.
*   **For Stage % 5 == 0 (Boss Stages: 5, 10, 15, 20...):**
    *   Spawn exactly **4** random models from the active Tier's `StandardMobs` list.
    *   Spawn exactly **1** random model from the active Tier's `BossMobs` list.
    *   Scale the Boss model's size (e.g., `Size * 2`) and assign it a Boss UI Tag.
*   **Infinite Stat Scaling:** Apply a mathematical formula to calculate enemy HP and Damage based on the stage number (e.g., `MobHP = BaseStat * (1.15 ^ StageNumber)`).

### 4.3. Instantiation & Placement
*   When a stage is triggered, clone the selected base animals from the active tier.
*   Position the 5 enemies in a spread formation at the center-back of the current stage room.
*   In Boss stages, place the 1 Boss mob in the absolute center-back, with the 4 standard mobs flanking it.
*   Ensure all spawned animals have their `Animator` load and play the `@Idle` animation from their respective model upon spawning, transitioning to `@Walk` when pathfinding toward the player's mount.

## 5. Acceptance Criteria
* [ ] The game successfully fetches models directly from the `animal pack` folder without hardcoding individual paths.
* [ ] ZERO Gold or Diamond variants spawn as enemies in the dungeon stages.
* [ ] Stages 1-4 strictly spawn 5 standard base animals.
* [ ] Stage 5 strictly spawns 4 standard base animals and 1 intimidating boss animal.
* [ ] The variety of spawned animals changes as the player progresses to higher stage brackets (Tiering system works).
* [ ] Enemy HP and Damage scale infinitely based on the current stage number.
* [ ] Spawned enemies correctly play their idle and walk animations.