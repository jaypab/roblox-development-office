# NPC, Donate and Free Spin menu restoration

User reported that E no longer opened NPC or donation menus after the Studio cloud
update. Client inspection found ProximityPromptService enabled, Waiting role and
enabled E prompts, including nearby MIRA. Client errors reported nil calls from
FreeSpin line44 and Donate line25.

## Cause and correction

The cloud-status change installed the older disk Menus controller over a newer
live controller. Although the write guarded the exact live baseline, it failed to
merge that baseline's newer behavior into the proposed source. The older version
removed Menus.Get/Active, the VendorMenu listener, owned-item pages and the native
GUI path. It created a second BladeStrikersMenus GUI. My earlier assurance that
the Backpack was the updated version was incorrect for that installed controller.

Recovered the newer controller from the exact pre-cloud backup, then merged only
the small cloud-status helper and profile-attribute listener into it. Restored:

- Native existing menu GUI and owned-only sword/style pages/previews.
- Menus.Get/Active used by Donate and Free Spin.
- VendorMenu event dispatch for Styles, Sell and Crates.
- Donation/free-spin modal handling, preview cleanup and existing equipment/sales.

Cloud store selection, saving, successful-save timestamp and status footer remain.
No profile/economy mutation, no change to donation purchase restrictions. The
donation menu may preview in Studio; actual purchase buttons remain disabled as
previously requested. Hold E briefly (existing hold duration0.15seconds).

## Evidence and limits

- Exact pre-cloud archive matched the recovered newer source.
- Installed source matched the known cloud-installed baseline before replacement;
  no unrelated/new concurrent edit was overwritten.
- Backup of the replaced regression:
  BladeStrikersArchive.BeforeNPCMenuRestore20261103.
- All103 project sources compiled; getter and vendor handler restored; disk/live
  source readback matched at installation.
- Restarted one client. New runtime source began with the newer owned-item
  controller, there was one menu ScreenGui instead of two, and client error log
  inspection was empty at that point.
- Direct character repositioning was rejected by existing movement validation,
  so it was not treated as successful prompt validation. A later intended
  position-only QA script never ran because Studio had returned externally to
  Edit. No movement guard was disabled. No temporary QA script was installed.
- Native E-to-menu verification remains pending: the session returned to Edit
  during the attempt. User was asked for a normal manual E check. Last observed
  Studio Edit; no further Play was launched after that observation.

The real cloud save/reload evidence remains valid. Its initial Backpack visual
review used the older controller, which this change corrects. No new network or
published-client persistence claim. Evidence: exports/qa/npc-prompt-fix.


## User-confirmed E-key validation
User tested the repaired session and confirmed: “yes everything is opening now”.
This supersedes the pending manual E-check notes above. NPC and Donate menu
opening is human-confirmed; no claim of completing a donation purchase.
