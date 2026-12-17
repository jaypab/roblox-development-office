# Grand Stadium goal presentation

On 7 November the user requested a goal appearance enhancement before further arena rollout. Grand Stadium now has white frames, graphite supports and post pads, team-colored bands and slim accent lights, a sloping net roof with open back/side mesh, and small team goal headers. The original semi-transparent net collider planes and coarse net threads become visually transparent. New geometry is decorative and nonphysical. There are 214 new parts across both goals.

StadiumGoalPresentation owns the treatment and property restoration. ArenaThemeService restores existing goal styling before theme changes and applies the Stadium treatment after the existing stud finish. ArenaLayout moves new goal details to the current goal plane without scaling their opening. PublicPracticeBuilder restores cloned source styling before applying the selected training theme, and Classic rooms receive the same goal design.

Backups are in ServerStorage.BladeStrikersArchive.StadiumGoals20261107. Source snapshots and results are in exports/qa/stadium-goals.

## Checks

546 Edit checks passed for decorative part properties, existing pitch part geometry/collision flags, repeated 3v3/5v5 positioning, theme restoration and private practice. A one-client native Studio check entered Stadium 5v5 and verified goals at X plus/minus 225, the actual scoring method at the goal plane, Frost restoration and Stadium rebuilding. Client inspection found all 214 decorative parts replicated at the correct goals. Existing frame physical properties match their backup. Four final production sources match disk. Temporary helpers were removed. Native Edit visual review showed the new goal frame and open net.

Studio is left in Edit with the 450 by 264 Stadium preview. Human design approval, a full match balance test and multiplayer behavior remain unverified. No publication was performed.

## Enclosure gap correction
The user clarified that the goal-to-stand gaps were the intended enhancement. ArenaLayout now scales the enclosure back wall, roof and floor width with the end-stand opening. Previously the side walls moved outward while these three surfaces retained width40, leaving sky gaps. Both goals now use width60 in Stadium 5v5 and width40 in the standard layout. Eighteen checks passed across 5v5, 3v3 and back to 5v5 for all six enclosure parts, with their nonphysical flags verified. Original script is archived as ArenaLayoutBeforeGoalGapFill. The final screenshot capture returned a blank viewport, so this correction has geometry verification but no successful final visual capture.


## Full Stadium enclosure repair
The next user review reported additional holes and explicitly invoked roblox-map. A new scoped regression in tools/qa/StadiumEnclosure.luau found 2,220 missing wall samples across the original backings, which stopped at Y31.5 while the canopy underside is Y35.35 and left under-seat voids. Classic Stadium back walls now span Y5.5 to35.5. A full-perimeter audit then caught 490 additional samples at corner joins. Eight matching visual returns join the four main walls. They remain nonphysical and nonqueryable during gameplay; the test temporarily enables their query flag and restores it afterward.
Expanded Stadium now passes 3,080 height/perimeter samples with zero holes and all six goal-enclosure joins. Standard Stadium passes 2,254 samples with zero holes. Other-theme wall heights restore to their authored values. Pitch-level Blue goal, Red goal and corner screenshots were successfully reviewed after setting Camera.Focus and Camera.CFrame together, correcting the stale-focus capture issue from the prior change. The measured enclosure tree and annotated plan are in exports/qa/stadium-enclosure/resolved.json and plan.png.
Native one-client startup/practice, scoring-plane, Frost restoration and Stadium reconstruction checks passed. Client saw 222 goal/enclosure detail parts at half-length225. Two final sources match disk and temporary helpers were removed. Scope is visible enclosure continuity below the canopy, with ordinary sky above roof height. The audit is not a multiplayer or movement containment certification. Original gameplay ball containment remains its separate system.


## User-marked front alcoves
The user supplied an annotated screenshot identifying the two recessed faces directly beside each net and requested a simple cover. Added four matching GoalWingCover panels, one per side per goal. ArenaLayout fits their width to standard or expanded goal enclosures. Four expanded covers verified and front-on native screenshot reviewed. This clarifies the intended cover location after the broader wall-gap interpretation.

