---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-31
updated: 2026-10-31
tags:
  - roblox
  - project/blade-strikers
---

# Starter VFX phase review and save follow-up — 31 October 2026

The user requested continued local checks because separate real-player testers
are not yet available. No additional local clients were launched.

The existing Blade Strikers Edit window received Ctrl+S successfully; its tab
changed from a timestamped name to plain Blade Strikers. This confirms save-shortcut
dispatch and the observed UI response. Cloud persistence was not independently
verified by reopening. No publish action occurred. The inspected run/swing IDs
and per-style slash corrections were present before and after the shortcut.

## Visual observations

Each style was captured at 0.12, 0.35 and 0.9 seconds, with Strike, Control and
Dash arranged left to right beside five-stud avatar-scale proxies. Split light/dark
surfaces made contrast visible. These are real Studio particle captures, not
offline simulations. All nine screenshots were viewed in this chat's tool results.

| Style | Strike | Control | Dash |
| --- | --- | --- | --- |
| Fire | Clear orange/red flame crescent early; separates into embers by mid; almost absent late | Orange flame curls/ring early; embers fade through mid/late | Sparse small spark burst, subtler than the other actions; nearly gone late |
| Water | White/cyan outlined water slash early; spray/ink-like fragments mid; little left late | Blue splash early, pale/black outlined fragments mid, few late flecks | Sparse droplets early, outlined spray mid, little or none late |
| Beast | Broad cyan/white/black claw crescent, visibly larger than Fire/Water; direction uses the user-confirmed Beast yaw; main slash gone by mid/late | White streaks/sparks with dark puffs around proxy, then dissipates | White streaks/dark puffs from the shared DodgeEmit template, fading away |

All nine templates produced visible output during the sequence, and no persistent
particle cloud remained at the late inspected phase. This closes the earlier blank
capture limitation for this staged review. Full moving-character timing, crowded
match readability and every supported camera/device remain unverified. The user
has confirmed Beast direction; this review does not invent broader user approval.

## Method and limits

tools/qa/FrozenStyleReview.luau clones the installed Effects source. The preview
changes its output namespace and cleanup scheduling, freezes particle TimeScale
at the selected age, and cancels delayed emission jobs after that age. Burst counts,
template scale, offsets, style yaw and textures come from production. Accent parts
are cloned at observation time so their already-applied fade state remains still.
Only three actions are staged together, avoiding the earlier nine-cell root-cap
problem. The fixtures use no real avatar or gameplay input.

The first stage call returned an Edit network-response error. A read proved the
stage/adapter/probe existed, so the same handle was resumed rather than duplicated.
An attempted local image export was rejected by node_repl's 64,000-byte automatic
review limit. A native screenshot fallback showed another active app and was not
saved as effect evidence. No standalone image files are claimed; the actual Studio
captures remain inline in the tool history and are indexed in the JSON evidence.

The stage and adapter were removed. All 20 installed production sources compile
and exactly match the prior slash checkpoint. VFX originals still have 3,839
descendants. No gameplay or authored animation source changed in this pass.
Studio remained in Edit throughout; no Play restart occurred.

Evidence: exports/qa/vfx-phase-review-2026-10-31.json and
exports/qa/save-followup-2026-10-31.json. Fixture cleanup was inspected, not inferred
from intended cleanup code. The entire first milestone remains uncompleted until
real-team transport/selection, latency fairness, human game feel and appropriate
long-session/device validation have suitable evidence. Shops/crates/economy remain
deferred; unavailable external testers do not authorize skipping the open gates.

Vault sources read: AI Instructions, Home, Master Index, Development Log, maintenance workflow, Development Session Template, project README, CURRENT STATE, implementation, systems, VFX catalog, known issues, backlog and verification handover. Local authoritative inputs: GDD, latest handoff/readiness, actual Studio sources and the nine viewed tool captures. Related: [[01 - Game Projects/ANIME SOCCER/CURRENT STATE]]; [[01 - Game Projects/ANIME SOCCER/KNOWN ISSUES]]; [[01 - Game Projects/ANIME SOCCER/PROTOTYPE BACKLOG]].
