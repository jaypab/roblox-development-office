---
project: Fight a Pet
type: implementation
status: verified-render
updated: 2026-10-21
---

# Mount bar reference proportions

User requested the health/mount design match the previously supplied UI reference. Current small flattened bar screenshot: codex-clipboard-b1fd459d-5242-4944-9d50-90241b9b9468.png. Consulted original material sheet image-1.png and exact cropped HUD_Mount_Bar_Frame.png (544x91, uploaded86927802318498). No replacement art generated or uploaded.

Changed FantasyTheme and FantasyHUDLayout plus the saved StarterGui health frame. Desktop logical frame500x84 (approximately350x59 at0.7scale) restores the supplied rounded-heart proportions, replacing the prior500x54 flattening. Full frame uses Stretch at the matching aspect ratio. Mobile width remains responsive and height derives from width*91/544, replacing the fixed40px height. Mobile health/action safe-area placement stays intact.

HealthTitle, HP trough and mount/damage footer now have separate lines at7.5%,35%and73%vertical positions. The extra slate panel inside the rail is hidden so the supplied frame's own recessed well remains visible. Existing moss fill and its live damage tween remain in use. The separate heart icon stays hidden because the approved frame already contains the pink heart. Saved NO MOUNT preview starts with zero green fill. Raised desktop controls/tip and positioned mobile actions8px above the health frame to avoid crowding.

Fresh normal Play rendered340x56bar (pixel-rounded) with live full HP, correct supplied asset, Stretch mode, hidden extra rail panel and9px measured action gap. Screenshot visually reviewed. Production mobile regression reran successfully:325checks at750x323,844x332,568x262,390x780,320x568 including control and health clearance, target sizes and desktop restoration.

An attempted direct-tool production H.Update fill probe stopped at its initial missing-review-state assertion before any state update. Zero/partial HP runtime visuals were not newly certified; controller damage/fill logic was unchanged. No profile grant/reset, hatch, sale, claim, crafting or rebirth submitted; normal passive Play progress occurred. Play stopped after review.

Changed sources exactly match Studio Edit after CRLF normalization. Re-exported569GUI nodes, built standalone build/MainHUD.rbxm and separate build/fightApet-current.rbxl (16620instances/95sources).22896independent decoded GUI checks passed. Studio left in Edit. No root-place overwrite or publication. This health-specific design supersedes earlier54logical-pixel desktop /40physical-pixel mobile bar presentations; other mobile/desktop HUD layout decisions remain.
