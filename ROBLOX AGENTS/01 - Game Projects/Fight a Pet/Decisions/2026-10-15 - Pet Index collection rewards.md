---
type: decision
scope: project
project: "Fight a Pet"
status: active
created: 2026-10-15
updated: 2026-10-15
tags:
  - roblox
  - project/fight-a-pet
---
# Pet Index collection rewards

## Context and problem
GDD P15/P8 requests discovery tracking, an Index Board and permanent Power multiplier rewards. The user authorized implementation and explicitly chose 27 variant-specific entries.

## Options
Nine species-only entries versus 27 Normal/Gold/Diamond entries; user chose 27. Automatic rewards versus manual claims; manual one-time claims follow the GDD loop. Compounded multipliers versus a bounded additive bonus; use additive percentages for predictable progression.

## Decision
Accepted task implementation, 2026-10-15. User authorized Pet Index/collection rewards and explicitly selected separate Normal, Gold and Diamond discoveries: 27 entries across the nine hatchable species. New profile version 3 stores PetIndex.Discovered and PetIndex.Claimed maps keyed species|mutation. Starter ownership, hatch results and successfully saved mutation crafts register discoveries. Old saves backfill only currently owned variants; missing historical variants are not invented. Discovery and claim history survives later mutations and removal of current pet records.

Each manually claimed discovery adds 200 basis points (+2 percentage points) to permanent Garden Power generation. This configurable implementation choice fills an unspecified GDD reward amount: bonuses add rather than compound, max current multiplier 1.54x at 27 claims. The bonus applies to future Garden ticks after Normal/Gold/Diamond base increments; existing accumulated Power is not retroactively multiplied, and mount stats still use accumulated Power through the previous formula. Claims are server-authoritative, recognized/discovered/unclaimed only, require a living character outside dungeon runs and no busy save/inventory lock, and save a detached candidate before granting the bonus. Failed/throwing saves leave the reward unclaimed. Replayed requests cannot stack.

Temple PetIndexBoard with IndexPrompt is installed idempotently for existing worlds, plus a PET INDEX HUD button. The scrollable UI renders all 27 entries, actual model previews for discoveries, unknown/claimed/claimable states, progress and bonus totals. Opening Index closes inventory/forge; claim actions are disabled during runs and pending replies. Power HUD supports fractional generation values.

The +2% reward value and its Garden-generation application are implementation choices communicated during the task, not numeric rules present in the original GDD.

## Rationale
Collection progress is independent of current inventory and therefore survives upgrade-in-place crafting. A derived multiplier counts only valid, discovered, claimed catalog entries; no client-supplied multiplier is accepted. Saved candidates and existing session locks protect claims from replay/concurrent inventory changes and simulated save failure.

## Verification
Evidence: tests/pet-index-results.json (95 passing server checks), pet-index-ui-results.json (8 passing UI checks), pet-index-mutation-regression-results.json (90 passing mutation checks), pet-index-garden-results.json (actual Garden delta 1.04 matching the 1.04x bonus after two live UI claims). Forge/mutation rules and rare single-shard drop configuration preserved. UI screenshot inspected. Normal startup with session-only fixture booted successfully; no profile DataStore reads/writes in tests. Saved-candidate serialization/restore and simulated failures were tested, not an actual DataStore rejoin. tests/verify_pet_index_build.py passed; generated place rebuilt: 15,971 instances, 37 verified source scripts and 3 Index remotes. All 37 normalized Studio source hashes match package. Temporary profile loader/bootstrap scripts removed, normal ServerMain restored and enabled, Studio returned to Edit. No publishing or root-place overwrite.

## Consequences
Unverified: actual isolated DataStore save/rejoin and service-outage recovery; concurrent players; native touch/gamepad and adverse network; long-term collection reward balance. Existing deleted/upgraded variants absent from pre-Index saves cannot be reconstructed from current ownership. Next: test real isolated profile recovery and native-device claims before publication.

## Affected documentation
[[01 - Game Projects/Fight a Pet/Systems/Index and Collection Rewards]] · [[01 - Game Projects/Fight a Pet/Systems/Garden Power and Rebirth]] · [[01 - Game Projects/Fight a Pet/Systems/Pet Inventory and Equipment]] · [[01 - Game Projects/Fight a Pet/Current Development State]] · [[01 - Game Projects/Fight a Pet/Testing and Verification Log]]

## Supersession
Replaces historical no-Index implementation findings for the current local revision. Extends the mutation decision with retained discovery history; its recipes, variant stats and stage-scaled rare drops remain unchanged.


## [2026-10-15] session | Economy scaling and rebirth
Extended/superseded where applicable by [[01 - Game Projects/Fight a Pet/Decisions/2026-10-15 - Economy scaling and rebirth]]. Current Garden interval/pause, Power stat formula, general Coins migration and rebirth behavior follow that newer user-authorized decision. Preserve this note as historical evidence; typed rare drops, mutation recipes, Index rewards and attack timing otherwise remain unchanged.

