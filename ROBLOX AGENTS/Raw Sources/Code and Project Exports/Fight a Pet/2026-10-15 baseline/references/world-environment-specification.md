**MASTER TASK SPECIFICATION: World Building, Biome Progression & Safezone Environment**

## 1. Project Context

We are constructing the physical environment and modular level generation system for "Fight For Pet" (Roblox). The world consists of an "Ancient Temple" Safezone Hub that leads directly into an infinite, linear sequence of combat stages. We need a modular map system that transitions through scaling fantasy biomes, features distinct arena shapes for boss fights, and provides a highly atmospheric hub for out-of-combat progression.

## 2. Objective

Develop the 3D environment architecture and a modular level-loading engine that:

1. Constructs the Safezone Hub (Ancient Temple) with distinct functional zones (Garden, Hatching, Mutation).
2. Generates linear combat stages dynamically using a biome progression table.
3. Alternates room architecture between standard rectangular hallways (mob waves) and large circular colosseums (boss fights).
4. Handles seamless stage transitions via script-controlled barriers.

## 3. Reference Materials & Local Asset Bindings

* **Aesthetic Inspiration:** Inspect the developer's local directories at `research\raw\fandom_images` and `research\raw\guide_images`. Use these images strictly as thematic inspiration to build the color palettes, lighting, and asset placements. **Do not 1:1 copy these references; tweak them to fit a cohesive Roblox low-poly/fantasy aesthetic.**
* **Map Flow:** `map ref_2.png` â€” Strict linear sequence: Shop/Enhancement -> Safezone Hub -> Stage 1 -> Stage 2 -> etc.
* **Lighting & Atmosphere:** Utilize `Atmosphere`, `BloomEffect`, `DepthOfFieldEffect`, and `ColorCorrectionEffect` to give each biome a distinct visual identity.

## 4. Detailed Environmental Requirements

### 4.1. The Safezone Hub (Ancient Temple)

Construct a large, open-air ancient temple ruin that serves as the player's home base.

* **Spawn & Core Area:** Central stone courtyard containing the Egg Incubator (Hatching) and the Backpack Vendor.
* **The Garden (Passive Power):** A lush, overgrown wing of the temple with physical placement plots (e.g., glowing stone pedestals or grassy patches) where players can assign unequipped pets.
* **Mutation Station:** Located in the "Shop/Enhancement" wing. Design this as a high-tech crystal forge or a mystical magical cauldron to contrast with the ancient stone ruins.
* **Exit Gate:** A massive, imposing stone archway at the end of the hub that houses the Stage 1 entry barrier.

### 4.2. Biome Progression Engine

Implement a modular room-spawning script (`StageGenerator`) that clones pre-built room templates from `ServerStorage` and aligns them sequentially along the Z-axis.

* **Biome Cycle:**
* **Stages 1-4 (Forest):** Grassy terrain, large trees, sunbeams, bright ambient lighting.
* **Stage 5 (Overgrown Ruin - Boss):** Crumbling stone pillars wrapped in vines, darker lighting, circular arena.
* **Stages 6-9 (Desert):** Sand terrain, cacti, sandstone walls, harsh bright sunlight, heat haze.
* **Stage 10 (Oasis - Boss):** Water features, palm trees, circular arena.
* *(Engine must support adding infinite new biomes to this array pattern).*



### 4.3. Stage Architecture & Layouts

* **Standard Stages (Waves):** Rectangular "hallway" design. Wide enough to maneuver the largest pet mounts, but linear enough to push the player constantly forward.
* **Boss Stages (Every 5th Stage):** Transition the architecture into a large, circular Colosseum or Crater. This provides the necessary space to dodge massive boss AOE telegraphs.

### 4.4. Stage Transitions & Barriers

* **Seamless Flow:** The end of one stage must physically connect to the beginning of the next.
* **The Barriers:** Use semi-transparent, glowing energy walls (`CanCollide = true`) blocking the exit of the current room.
* **Barrier Logic:** When the final mob in a room dies, the energy wall instantly shatters (play particle effect/sound) and the next room's environment is fully revealed.
* **Biome Blending:** Ensure the doorway between two different biomes (e.g., Forest to Desert) has a clean architectural threshold (like a stone archway) to mask the sudden change in floor material.

## 5. Technical & Optimization Rules

* **Streaming Enabled:** Ensure `Workspace.StreamingEnabled` is active. The `StageGenerator` should only keep the current stage, the previous stage, and the next stage loaded in memory. Destroy stages that are 2+ rooms behind the player to maintain server performance during infinite runs.
* **Modular Asset Re-use:** Do not build 100 unique rooms. Build 1 base rectangular room and 1 base circular room, and use a script to swap the floor materials, wall colors, and decorative props based on the active biome.

## 6. Acceptance Criteria

* [ ] The Safezone Hub contains all requested functional zones with a cohesive Ancient Temple aesthetic.
* [ ] The `StageGenerator` successfully spawns rectangular rooms for standard stages and circular rooms for Boss stages.
* [ ] Biomes visually shift according to the stage number (e.g., switching to Desert at Stage 6).
* [ ] Stage barriers successfully block players and disappear seamlessly upon clearing the room.
* [ ] The environment design integrates the stylistic inspiration from the provided local image folders.