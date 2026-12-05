---
tags: [cmm, reference, decisions]
type: reference
status: current
updated: 2026-12-05
---
# Decisions

Every project decision in one table, newest first. "By" says whether Ryan decided it or Claude recommended it. Reasons are only filled in where Ryan gave one; otherwise "(add reason)". Differences from OpenCMM are detailed in [OpenCMM Review](opencmm-review.md).

| Date | Decision | By | Reason | Where |
|---|---|---|---|---|
| 2026-12-05 | **Reader enclosure design:** one 12 V supply into a small enclosure mounted below the SIC-1; 12 V to the SIC-1 through the short E36 jumper (or a short separate lead if the E36 has no +12 V pin); 12→5 V buck into Pico VSYS through a Schottky; USB or Wi-Fi out to the PC/display; original cable kept on the shelf. Input fuse (1.5 A slow-blow) and power switch added by Claude | **Ryan** (fuse/switch: Claude recommendation) | The original Mitutoyo cable is too long to run into a box; wants one power input and USB/Wi-Fi out | [Step 5](guide/05-counter-dro.md) |
| 2026-12-05 | RJ45/Cat6 cabling kept only as an alternative | Claude, following Ryan's enclosure design | Not needed with the enclosure next to the SIC-1 | Step 5 |
| 2026-12-05 | **Proposal:** cable from the Honda plug to the Pico with 3 shielded Cat6 cables (one per axis: A±, B±, ref±, GND/probe), RJ45 jacks at the Honda end, screw-terminal breakouts at the Pico; shield grounded at the Pico end only | Claude recommendation after Ryan asked about RJ45; **Ryan to confirm** | Twisted pairs suit RS-422; cheap, standard cables | [Step 5](guide/05-counter-dro.md) |
| 2026-12-05 | Buy the **Pico 2 W** instead of the Pico 2; USB first, wireless later | Claude recommendation after Ryan asked about the W; confirm when ordering | Same pins and firmware; keeps wireless open | [Step 5](guide/05-counter-dro.md) |
| 2026-12-05 | Run everything from one 12 V supply (12→5 V buck for the Pico) | Claude recommendation | Pico doesn't depend on the PC's USB port | Step 5 |
| 2026-12-05 | No PCB: receivers on breadboard, then perfboard | Claude answer to Ryan's question | Three chips and a few resistors | Step 5 |
| 2026-12-05 | Reuse the original PC cable and its PCS-E36FA plug; a spare plug is optional | Claude recommendation | The plug is available and populated | Steps 2 and 5 |
| 2026-12-05 | Claude merges its own PRs in both repos once they're in sync (auto-merge) | Ryan | "don't wait on me" | CLAUDE.md rule 17 |
| 2026-12-05 | End every session with a full sync of both repos and Obsidian notes | Ryan | (add reason) | CLAUDE.md rule 15 |
| 2026-12-05 | Skip the TP4 and Y/Z test-point mapping (optional); close Step 4 | Ryan | (add reason) | [Step 4](guide/04-signals.md) |
| 2026-12-05 | 3.3 V **AM26LV32E** receivers instead of AM26C32 | Claude recommendation | Outputs 3.3 V, so they feed the Pico directly | Step 5 |
| 2026-12-05 | **Keep the SIC-1** as the interpolator and read its RS-422 outputs | Claude recommendation, after the scope showed analog heads | OpenCMM can't read sin/cos; the SIC-1 is factory-trimmed | [Scale Interface Options](scale-interface-options.md) |
| 2026-12-05 | Leave Step 3 open and continue ("forget this, let's just continue") | Ryan | (add reason) | [Step 3](guide/03-power-up.md) |
| 2026-12-05 | **Check every plan against OpenCMM** and reuse its firmware, protocol and app | Ryan | (add reason) | CLAUDE.md rule 16 |
| 2026-12-05 | Pico 2 + OpenCMM firmware/protocol instead of Teensy 4.1 (Teensy as fallback) | Follows Ryan's OpenCMM rule | Lets OpenCMM's app run unchanged | Step 5 |
| 2026-12-05 | Build on the OpenCMM desktop app instead of writing software from scratch | Ryan | (add reason) | [Step 7](guide/07-software.md) |
| 2026-12-05 | File every photo under its step's folder and embed it in that step's Results | Ryan | Documentation | All steps |
| 2026-10-14 | **Decision gate:** build DIY only if signals are quadrature and the probe is readable, all axes count cleanly, raw length error ≤ ~2× spec over ~150 mm, and sunk cost through Phase 5 < ~$300 and 40–60 h. Otherwise buy CMM-Manager (~$5k) | Original plan | Cost vs the ~$5k retrofit | [Feasibility](feasibility.md) |
