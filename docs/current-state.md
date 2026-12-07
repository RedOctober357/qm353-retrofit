---
tags: [cmm, state, status]
type: state
updated: 2026-12-07
---
# Current State: start here

**Canonical entry point for every CMM session.** Read this note first, then only the step page you're working on. Update it at the end of every session (status, next actions, open questions).

## Status (2026-12-05)
The SIC-1 scale board powers up (12.00 V, 0.238 A, +5 V present) and the read heads are confirmed **analog sin/cos**, so the SIC-1 stays as the interpolator. Next: map the original cable plug and order the Step 5 reader parts. Design (Ryan): a small reader enclosure mounted below the SIC-1, one 12 V input, short E36 jumper, USB/Wi-Fi out.

| Step | Page | Status | Where it stands |
|---|---|---|---|
| 0 | [Inventory](guide/00-inventory.md) | 🟨 in progress | Photos, serial, MH20, floppy backup done. Probe/stylus/sphere and Mitutoyo call open |
| 1 | [Mechanical and Air](guide/01-mechanical-air.md) | 🟨 in progress | Air on, all axes move. Pressure and other checks not recorded |
| 2 | [Pinout Map](guide/02-pinout.md) | 🟨 in progress | 26C31 drivers found. Cable plug opened (IDC). Measurement plan with best-guess pinout written 2026-12-07; mapping not done |
| 3 | [Power-Up](guide/03-power-up.md) | 🟨 in progress | Powers up at 1.0 A limit. TP20 reading and heat check open |
| 4 | [Signals](guide/04-signals.md) | ✅ done | Analog sin/cos confirmed (TP5 = X) |
| 5 | [Counter and DRO](guide/05-counter-dro.md) | ⬜ not started | Enclosure design, buy list, wiring and GPIO map ready; parts not ordered |
| 6 | [Accuracy Baseline](guide/06-accuracy.md) | ⬜ not started | — |
| 7 | [Software](guide/07-software.md) | ⬜ not started | Plan: use OpenCMM's app |

## Next actions
1. **Order the Step 5 parts** from the buy list on [Step 5](guide/05-counter-dro.md) (must-haves about $95–140).
2. **Map the 36-pin connector** with the [Pin Measurement Plan](pin-measurement-plan.md) (power-off continuity from the 26C31 legs, then power-on axis check); fill in the chip tables and the cable plug table in [Pinout Log](../hardware/pinout.md).
3. Step 3: read TP20 (+A5V) and do the heat check.
4. Step 1: record air pressure and the remaining checks.
5. Step 0: record probe, stylus and sphere; optional Mitutoyo call with the serial.
6. When the parts arrive: breadboard the receivers, flash OpenCMM's firmware, check counts per axis (Step 5).

## Open questions
| Question | How to answer |
|---|---|
| Which cable contacts carry X/Y/Z A, B and reference, and which is +12 V? | [Pin Measurement Plan](pin-measurement-plan.md) (best guess: one 26C31 per axis, A/B/Z each) |
| Does the probe signal go through the 36-pin cable, or only to CN10? | Step 2 cable procedure, part C |
| Does the SIC-1 output reference marks? | Step 2 cable procedure, part B |
| Is the probe a TP20? Is there a reference sphere? | Step 0 |
| Does the E36 connector carry +12 V and GND (so the jumper can power the SIC-1)? | Step 2 cable procedure, part A |
| Counts per mm? | Step 5 |

## Key notes
| Note | What it holds |
|---|---|
| [Hardware Facts](hardware-facts.md) | Machine, board, test points, power, reader pin map, tools |
| [Decisions](decisions.md) | Every decision, who made it, and why |
| [OpenCMM Review](opencmm-review.md) | What we reuse from OpenCMM and where we differ |
| [Pin Measurement Plan](pin-measurement-plan.md) | How to measure each 36-pin contact; best-guess pinout from photos |
| [Pinout Log](../hardware/pinout.md) | 36-pin cable map (fill-in) |
| [Log](log.md) | Dated work log |
| [Overview](../README.md) | Index of every note |
