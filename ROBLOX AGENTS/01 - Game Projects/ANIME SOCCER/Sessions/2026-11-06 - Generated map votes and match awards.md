# Map vote artwork and match awards — 6 November 2026

The user requested three random illustrated map votes and separate winning/losing
team award tabs using the existing menu artwork. Award recipients earn extra coins;
the same player may win several awards. The user subsequently rejected rendered
map thumbnails and requested generated images similar to the actual arenas.

## Installed behavior

- Server samples three unique choices each vote cycle from the six active arenas.
  Normal map votes and lobby bot votes use only these choices. Studio free-practice
  map selection still permits all arenas. Team/mode selection and waiting rules stay.
- Existing blue chevron, dark stud cards, close artwork and native button textures
  used in an editable StarterGui.BladeStrikersMatchPresentation. No full-screen
  black overlay. Close/reopen, 3v3/5v5 availability and actual deadline countdown.
- Results have winning/losing-team tabs, MVP/Top Scorer/Best Assist cards and personal
  credited base/bonus/total coins. Snapshots freeze before roster cleanup, including
  the winning overtime goal. Cancellation has no awards. Practice has no saved coins.
- Goals, own goals, completed-pass assists and opponent steals are server facts.
  Assist window12seconds; receiver must score with no intervening opponent touch.
  Targeted automatic and ordinary controlled low-power pass receives can qualify.
  Self-passes, expired passes and own goals never yield positive assists.
- MVP prototype weights: goal3, assist2, steal1. Positive contribution required;
  deterministic user-ID-string tie-break. No fabricated zero-stat award recipient.
- Base reward remains the user's current1000completion+500win. Prototype bonuses:

| Award | Winning team | Losing team |
|---|---:|---:|
| MVP |500|250|
| Top Scorer |250|125|
| Best Assist |300|150|

Bonuses stack and are flat (timed boosts apply to existing base match coins only).
Base and bonus share the existing round receipt, cap and profile save lifecycle.
No bot, spectator, practice or cancelled-match payout. A local credited reward is
not independent proof that the subsequent cloud save completed.

## Generated map images

Built-in imagegen produced six1536x1024PNG images, saved with the exact prompts and
asset manifest in assets/maps/vote-images/. References were isolated clones of the
actual arena geometry; no live arena theme cycling or map redesign was performed.
All images keep the rectangular soccer pitch and covered stands, with theme landmarks:
ice cliffs/arch; wisteria grove/shrine pavilions; square volcano/basalt columns;
purple icing cliffs/lollipops/rainbow promenade; opposite infernal hands/portal and
celestial gold-capped columns. These are polished promotional illustrations, not
pixel-exact screenshots; atmospheric backgrounds are artistic.

| Arena | Image asset |
|---|---|
| Grand Stadium |95787425218431|
| Mount Sagiri Glacier |112451534069091|
| Mount Fujikasane Shrine |102085426631889|
| Demon Forge Caldera |120570882715965|
| Candy Kingdom |102086793276897|
| Heaven & Hell |128742268187575|

ImageLabel replaces all three runtime ViewportFrames; Fit preserves the full image.
The client uses ArenaVoteImages and preloads the images. Old generated geometry
previews are archived, not replicated/rendered at runtime. Imported originals and
VFX are untouched. Backup folders: MatchPresentation20261106 and
MapVoteGeneratedImages20261106 in ServerStorage.BladeStrikersArchive.

## Actual verification and current limit

45 private pure-rule/reward checks and22 private integration checks passed. These
cover unique map choices, rejected unoffered votes, assist expiry/opponent touches,
overtime final-goal awards, own goals, stacked bonuses, receipt replay, coin caps,
practice/cancellation/bot exclusions and serialized credited rewards. Fixtures use
plain tables/private module clones, no real profiles or cloud writes.

160 active sources compile with no errors. Static Edit menu placement was reviewed.
Runtime native Play testing remains with the user; no multiple clients or publish.

Six images uploaded as Image assets under the existing creator. Grand Stadium's
Open Cloud status was Approved/Active/published. Initial ContentProvider results
were Failure and asset delivery returned403. After the user enabled and saved
asset-permissions:write, the Universe10773764003 Use grant returned200 with all six
IDs successful and no errors. Studio's cached PreloadAsync results initially still
said Failure, but actual ImageLabel.IsLoaded was true for all six images, and two
Edit screenshots visually confirmed all six cards. Do not describe the earlier
cached Failure as the final image visibility result.

Studio remains in Edit with the menu disabled until Voting/Results. Temporary
reference geometry/CoreGui probes and local upload server are removed/stopped.
No game publish, real profile mutation or native Play test by the agent.

Evidence: exports/qa/match-presentation/verification.json.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
