---
type: session
scope: project
project: Blade Strikers
status: active
created: 2026-10-30
updated: 2026-10-30
tags:
  - roblox
  - project/blade-strikers
---

# Input interruption verification — build 0.1.6

30 October 2026. No production source changes and no additional clients.

## Real Roblox menu

The live controller received a held left-mouse input through the Studio input tool.
Native Escape then opened the actual Roblox CoreGui menu, observed in the screenshot
and through GuiService.MenuOpened. At that event, BSCharging was true and the charge
meter was full. The server-replicated attribute became false 45.92 ms later, and the
meter was zero at the settled snapshot. A subsequent mouse release was issued while
the menu was open. No player Strike effect appeared and BSStrikeReady stayed unchanged
through the later snapshot. The setup's normal native mouse tap had produced a Strike,
confirming that the observer was able to record that event.

Five recorded assertions pass: menu opened during an active charge; charge cleared
before expiry; meter cleared; no strike effect followed; strike cooldown unchanged.
This closes the menu case previously left unverified in 0.1.5. It is one-client input
integration evidence, not real-team network fairness evidence.

## Test controls and limits

Bots were disabled during the check so their goals could not cancel the player's
charge independently. An initial eight-second test charge expired before native
Escape ran and was excluded from the successful case. The runtime-only timeout was
then extended to 60 seconds, while maximum shot charge/power remained unchanged.
The valid menu opened 23.429 seconds after the server acknowledged that held charge,
well before the test deadline. The production default remains four seconds.

The OS focus-switch attempt occurred after its charge expired, so it does not prove
focus cancellation. A viewport-focus retry encountered user input. Further native
input stopped; focus-loss cancellation remains a manual integration check. No success
is inferred from its controlled ChargeInput checks alone.

Play ended before the final observer read and explicit runtime restoration could run.
The earlier complete menu snapshot is retained. Final Edit inspection confirmed both
runtime probes absent and compiled/evaluated the current PrototypeSettings source to
verify ChargeTimeoutSeconds = 4. The command-side require had returned an older cached
table, so it was not used as evidence of the saved default. Runtime overrides were
discarded with the Play session; no test setting was written to Edit or published.

## Files and next check

tools/qa/InputInterruptionClient.client.luau is a passive runtime-only observer;
it neither injects input nor replaces the production controller's handlers.
exports/qa/input-interruption-0.1.6.json retains the event times, menu assertions,
inconclusive focus attempt, failed final read and final Edit-default inspection.
Studio is Edit, build remains 0.1.6, and no public release or new cloud save was made.

Next: check a held charge interrupted by actual focus loss when the user is not
interacting with Studio, and continue human feedback on aiming, dash and match HUD.
Real 3v3/5v5 transport tests remain subject to the no-multi-client constraint on this PC.

Read AI Instructions, Home, Master Index, recent Development Log, project README/current state, decisions and Known Issues; reviewed local AGENTS, GDD readiness and ChargeInput. Created passive runtime QA observer and scoped event evidence, input-verification note; updated local README/readiness and linked vault state/issues/navigation. Raw sources and original assets unchanged.
