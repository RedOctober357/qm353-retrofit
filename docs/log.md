---
tags: [cmm, log]
type: log
updated: 2026-12-07
---
# CMM Retrofit Log

Dated work log for the whole project, newest first. Add new entries at the top; never rewrite or delete old ones (corrections go in a new entry). Start-of-session context is in [Current State](current-state.md).

- 2026-12-07 — Wrote the [Pin Measurement Plan](pin-measurement-plan.md) (Ryan asked for exactly how to measure each pin, then for a best guess from the board photos). Power-off continuity from the 26C31 output legs first (TP5 won't beep through: it's pre-interpolator analog), then a power-on axis check. Best guess: 9 pairs used (FL28–FL36), one 26C31 per axis with A/B/Z, chip pin 1 at the label end, +12 V and GND on the connector, GND checked against TP21 not the shell. Housekeeping: the `Reference/` folder had moved under `Steps/` in an Obsidian backup (links broke), moved back; Step 5 had been overwritten by an older copy in the 2026-12-06 23:48 backup (enclosure design and frontmatter lost), restored from 2026-12-05.
- 2026-12-05 — Ryan's reader design: small enclosure mounted below the SIC-1, one 12 V input (fused 1.5 A slow-blow, switched) powering the SIC-1 through a short E36 jumper and the Pico through a buck, USB/Wi-Fi out. Original cable stays on the shelf. Block diagram and buy list (Honda plug + hood, fuse, switch, panel USB) added to Step 5; RJ45 kept as an alternative.
- 2026-12-05 — Ryan asked about RJ45 from the Honda plug to the Pico. Added a proposed cabling option to Step 5 (3 shielded Cat6 cables, one per axis, T568B pin table), its parts to the buy list, and a proposal row in Decisions for Ryan to confirm.
- 2026-12-05 — Reorganized the CMM notes for AI reading (Ryan asked): new [Current State](current-state.md) (entry point), [Hardware Facts](hardware-facts.md), [Decisions](decisions.md) and this Log (moved out of the overview, entries unchanged). Overview is now the index. Consistent frontmatter (type, status, updated) on every note; Test Plan, Phase 2 Pin Guide and Wiring Setup marked superseded, Feasibility historical. Sync now mirrors the new notes and turns wikilinks into working repo links.
- 2026-12-05 — Ryan opened the original PC cable plug: Honda PCS-E36FA, IDC type. Added a cable probing procedure to Step 2 (continuity to TP21/TP23 and the 26C31 pins, then scope per axis, then the probe line) and a fill-in table in the Pinout Log. Step 5 now has a complete buy list (must-haves about $95–140).
- 2026-12-05 — Step 5: buy the Pico 2 W instead of the Pico 2 (same pins, wireless for later; USB first). Added a 12→5 V buck so one supply runs the Pico and the SIC-1. OpenCMM's app is serial-only, so wireless needs a virtual COM bridge or a TCP option in the app.
- 2026-12-05 — Step 5: added the receiver wiring (3× AM26LV32E on breadboard/perfboard, 120 Ω terminations, enables tied on) and a Pico 2 GPIO table matching OpenCMM. No PCB needed.
- 2026-12-05 — Original PC cable plug is a Honda PCS-E36FA (solder cups, shielded cable). It can be reused, so a spare plug is optional; its populated cups show which pins are used.
- 2026-12-05 — Next-session plan written (order Step 5 parts, map the 36-pin A/B pairs, optional checks). Parts list links added to Step 5.
- 2026-12-05 — Ryan: skip the TP4 and Y/Z test-point mapping (optional now). Step 4 closed; next is the Step 5 parts order (shopping list on the Step 5 page). Switched the receivers to 3.3 V AM26LV32 so they can feed the Pico directly.
- 2026-12-05 — Confirmed (Ryan): TP5 is X. Moving X gives a clean ~1.76 Vpp sine at 747 Hz around 2.5 V, so the heads are analog sin/cos. Earlier Y-axis waves on TP5 were likely carriage vibration.
- 2026-12-05 — Correction (Ryan): the TP5 captures were with the Y axis moving. Test-point-to-axis mapping is unconfirmed; mapping added as the first Step 4 task.
- 2026-12-05 — TP5 moving at 5 ms/div: smooth ~840 mVpp swing around ~2.5 V, no square edges. Strong evidence the heads are analog sin/cos.
- 2026-12-05 — Last captures of the night: TP5 shows a signal while the axis lock is tightened, and a flat ~2–2.5 V rest level when locked. Likely analog; clean sine capture is the first job next session.
- 2026-12-05 — TP5: flat during steady motion, waves only on stops and taps, so most likely aliasing at 200 ms/div (a real scale signal). Next session: 1–2 ms/div with steady motion and RUN/STOP.
- 2026-12-05 — Correction: the sine trace was TP5 and was erratic (tapping the CMM made it jump), so "analog" is downgraded to likely, pending a steady-motion test.
- 2026-12-05 — Step 4: scope working; sine waves ~1.58 Vpp on ~2 V offset at a board A/B test point. Heads are analog sin/cos, so keep the SIC-1 (Scale Interface Options plan A).
- 2026-12-05 — End of session (~2 AM): Step 3 power-up passed (12.00 V, 0.238 A, TP22 = 5 V, green LEDs per axis). Step 4 first scope attempt showed 0 V even on TP22, so the scope setup was off; signal type still unknown.
- 2026-12-05 — Step 3: board powered at 12.00 V / 0.238 A with a 1.0 A limit; the earlier current-limit hold was start-up surge. Green LED lit on each axis. Rails next, then scope.
- 2026-12-05 — Step 3 paused by Ryan (board holds the supply in current limit); next diagnostics listed in Step 3 Results. Moving on to the unpowered board-side pin mapping (Step 2 quick path).
- 2026-12-05 — Step 3: at a 0.3 A limit the board still holds the supply in CC at 3.89 V. Load-splitting next (heat check, rail readings, unplug head connectors).
- 2026-12-05 — Step 3: first power-up stuck in current limit at 1.96 V / 0.095 A (0.1 A limit). Investigating (polarity, ohms, diode check, 0.3 A test).
- 2026-12-05 — Step 1: air connected, all axes move (Ryan). Pressure and the other Step 1 checks still to record.
- 2026-12-05 — Step 3 started: pre-power checks passed (TP23–TP21 no short, TP21 to chassis OK).
- 2026-12-05 — Added no-breakout quick paths: Step 3 (power the SIC-1 at TP23/TP21 from a bench supply) and Step 4 (2-channel handheld scope on TP4/TP5, TP10/11, TP16/17). Ryan has a bench supply and a FNIRSI 2C53T, no breakout.
- 2026-12-05 — Ryan: Google's AI answer says the 908926 head is analog 1 Vpp-style sin/cos. Recorded as likely, unverified. Added an analog comparison (keep SIC-1 + Pico 2 vs Heidenhain IBV/EXE boxes vs iC-Haus interpolator) to Scale Interface Options; recommendation still keep the SIC-1 first.
- 2026-12-05 — Z read head identified from Ryan's photo: Mitutoyo SRD HEAD, part 908926 ("10/10"), matching the board's UD1SRDABS ID. No public datasheet; spares ~$850–1,050. Signal type still to confirm in Step 4.
- 2026-12-05 — Read Ryan's LinuxCNC link on analog scales: the usual fix is a Heidenhain IBV (1 Vpp) or EXE (11 µA) box per axis; Arduino-style ADC interpolation was not recommended. Added to Scale Interface Options and the OpenCMM alignment table.
- 2026-12-05 — Ryan: check every step and decision against his friend's [OpenCMM](https://github.com/jlsmachine/OpenCMM). Added an "OpenCMM check" section to each step page (Steps 0–7).
- 2026-12-05 — Ryan: keep OpenCMM in mind for every decision. Added rule 16 to CLAUDE.md, an alignment table to the OpenCMM Review, and switched Step 5 to Pico 2 + OpenCMM firmware/protocol and Step 7 to building on the OpenCMM app. Step 4 now checks whether the heads are analog or digital.
- 2026-12-05 — Researched replacing the SIC-1 scale board ([Scale Interface Options](scale-interface-options.md)): no off-the-shelf drop-in. The scales are most likely analog sin/cos, interpolated by the board's MN181 chips. A Pico can replace the board easily only if Step 4 shows the heads are digital; otherwise it needs an interpolator front end. For now, keep the SIC-1 and read its RS-422 output. Reviewed [OpenCMM](opencmm-review.md) (similar open-source retrofit, Pico 2 + GPL-3.0 software): its firmware protocol, PIO decoder and desktop software can be reused behind the SIC-1.
- 2026-12-05 — Connector settled (Ryan, close-up photo): Honda PCS-E36LMD, 36-pin. Guide pages, pinout log and buy list updated from 50-pin.
- 2026-12-05 — Step 0: logged board details from the photos (MN181 ASICs, per-axis A/B test points, power test points, DIP/jumper settings to record, unpopulated CNs). Debris in the cable tray: check for a nest/chewed wires before power-up (added to Step 3).
- 2026-12-05 — Step 2 started. Zoomed photo shows three TI 26C31 RS-422 line drivers at the PC cable connector, so the cable likely carries RS-422 quadrature.
- 2026-12-05 — Correction (Ryan): the PC cable connector is a 50-pin SCSI, not a 36-pin Honda as Claude read from the photo. The 50-pin breakout stays on the buy list.
- 2026-12-05 — Step 0: 13 photos filed in `images/00-inventory/`. Serial BD000030, code 198-314, MH20 head confirmed. Found the SIC-1 scale interface board; its PC connector is a 36-pin Honda PCS-E36LMD, not 50-pin.
- 2026-12-05 — Step 0: floppy backup copied from Drive into the repo (`data/calibration/00D030/`, 70 files, checksums). Step 0 set to in progress.
- 2026-12-05 — Started hands-on work at Step 0. Photos now go in a folder per step (`images/00-inventory/` … `images/07-software/`), mirrored to the repo by `cmm_sync.py` (Ryan asked for photos to be filed by step).
- 2026-12-05 — Checked vault vs repo: guide and reference docs were in sync. Brought the repo-only Phase 2 pin guide into `Reference/` and added it to the sync script.
- 2026-12-04 — Moved out of Strato into its own vault folder; step pages and reference docs copied into Obsidian.
- 2026-12-04 — Step-by-step guide (steps 0–7) added to the repo under `docs/guide/`, with rules so every session updates it.
- 2026-10-14 — Repo scaffolded: feasibility, test plan, wiring setup, MH20 notes, pinout log.
- 2026-09-09/10 — Floppy and MCOSMOS disc contents backed up to Drive.
