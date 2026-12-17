# Text encoding and voting layout repair — 5 November 2026

The user reported garbled separators across HUD/menus and a voting heading extending past its imported banner. The main Controller contained six double-encoded bullet separators; MatchService had four once-corrupted bullet messages; Donations contained four Unicode replacement characters in two status-message lines. These are literal source strings, not a missing font. Replaced only those broken separators with ASCII pipes. Correct existing bullets, icons, flags and player names are preserved.

The voting HUD uses a wider existing arrow banner, a fitted title rectangle, readable scaling, shorter participant text and map counts below the names. The current countdown still comes from the existing RenderStepped binding. Edited both desktop and compact StarterGui.BladeStrikersHUD templates. The first visual check exposed a Roblox coupling: assigning TextWrapped=false also disables TextScaled. The final layout enables both, retaining MaxTextSize limits. Actual final title bounds 230×28 inside 290×40; description 273×20 inside 467×29; all six sampled voting labels reported TextFits. Native capture text-format-voting-loaded-final shows the banner loaded and clean text.

Modified active sources: src/Client/Controller.client.luau, src/Server/MatchService.luau, src/Server/Donations.luau. They were derived from freshly inspected live sources, including the newest authorized lobby-bot roster behavior. A quoted-string-stripped comparison passed for all three, proving the non-string code was unchanged. No match minimum, vote tally, roster, bot, donation receipt, pricing, animation or input logic changed. src/Client/Menus.luau is an older unused source copy on disk; its six corrupted separators were also cleaned to avoid reintroducing them during a future build. It was not installed over the newer active MenuController.

Backups: ServerStorage.BladeStrikersArchive.BeforeTextFormat20261105 holds the pre-change HUD and three active scripts. Fresh raw/correctly escaped source snapshots and disk originals are in exports/qa/backups/text-format-*. The source-baseline JSON uses proper Unicode roundtripping, including U+FFFD. The tool's oversized all-live response returned [Complex Table] sentinels; that diagnostic file is not a source backup or verification input. The scoped installation compared all three newest live sources before writing. Source readback matches the proposed disk versions. Layout builder: tools/fix_vote_text_layout.luau. Preparation/diff: tools/prepare_text_format_fix.py and exports/qa/text-format-source.diff.

Verification completed:

- 131 active sources compiled, zero errors. Scan of those sources and 1,360 editable StarterGui text objects found zero known corruption markers.
- tools/check_text_encoding.py passed across 113 on-disk Luau files, including a deliberately corrupted detection probe. It scans current src, excluding historical archives/evidence.
- One-client actual HUD controller displayed a client-local Voting fixture matching the reference's ten actors, 8/1 mode votes and sample map votes. No server phase, roster, bot spawning or vote was changed. Every patched vote text binding ran naturally through the existing controller. Runtime scan of 2,173 GUI text objects found zero corruption markers.
- Native Backpack inspection confirmed clean “Epic • 1 COPY,” Studio status and skill key hints. Its existing cold-loaded sword/card images were not acceptance evidence for VFX; this change only verifies text.
- Removed the temporary client fixture and restored its original replicated-attribute values. Final server state: Waiting, one actor, zero lobby bots; coins remained 10,649 throughout this scoped check. No purchase, spin, grant/reset or gameplay action was issued.
- Both saved desktop/compact templates retain TextScaled=true for heading/description. Compact geometry was inspected, but mobile rendering and real network concurrency were not tested. Existing Donate/FreeSpin startup WaitForChild warnings remain outside scope; no new text-fix runtime error appeared.

Evidence: exports/qa/text-format-20261105.json. Captures: text-format-voting-loaded-final and text-format-backpack-live. Earlier loading/font-isolation captures are diagnostic, not the final layout. Studio left in one-client Play with the fixture removed. No publication or completed cloud place-save claim. The isolated Studio QA profile transport and imported originals remain unchanged.


[[01 - Game Projects/ANIME SOCCER/SYSTEMS INDEX]]
