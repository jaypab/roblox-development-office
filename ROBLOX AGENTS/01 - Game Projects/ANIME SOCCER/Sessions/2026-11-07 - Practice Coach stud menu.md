# Practice Coach stud menu - 7 November 2026

User requested the imported stud menu design for the Practice Coach menu. The
existing shared UIverseMenuTemplates used by the other game menus now supply its
window borders/body studs, purple header, close art, card faces and Back button.
Removed the old staff crown and pop layer from presentation. Status/current-arena
cards remain visible above green Solo Practice, purple Pass Training and red
Return to Lobby actions. Six existing arena preview images/names remain.

Only the practice branch of ReplicatedStorage.BladeStrikers.UIverseMenus changed.
Other menu branches and the Practice Coach gameplay controller were preserved.
The adapter was applied permanently to StarterGui.BladeStrikersPublicPractice;
all rectangles, labels and imported decoration clones remain editable there.
BSPracticeStudVersion2 identifies this layout. Originals (GUI and adapter) are in
ServerStorage.BladeStrikersArchive.CoachStudMenu20261107.

## Verification

One-client native E interaction opened the menu. Solo Practice opened map
selection; Back returned home and Close worked. Pass Training selected Classic,
entered private practice and created two stationary return-pass partners. The
Practice Menu toggle reopened with PRACTICING/Grand Stadium status. A final Solo
entry and Return to Lobby click completed with private flag false, menu closed
and character at the elevated lobby Y149.624.

Header, footer, heading and all six map names passed TextFits at the tested
desktop viewport. Reviewed native home and map-selection screenshots. Corrected
foreground ZIndex for map previews (45/46); initial lower layers hid them behind
the imported surface. Back uses separate imported artwork/white caption for
contrast. Image assets may briefly load on first open; the loaded previews were
visually checked. No purchases, rewards, multiple clients or publication.
Mobile/touch sizing and real-player network sessions remain untested.

Fresh live source guards preserved other menu behavior. Source and UI checkpoints
are in exports/qa/coach-stud-menu. The final installed-source.json supersedes
earlier layout snapshots. Temporary interaction QA script removed after Play.
