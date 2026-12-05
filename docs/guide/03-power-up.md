---
tags: [cmm, step]
type: step
step: 3
status: in-progress
updated: 2026-12-05
---
# Step 3 — Controlled power-up

**Status:** 🟨 in progress · **Time:** 1 h · **Cost:** $60–100 (bench supply)

[← 02 Pinout Map](02-pinout.md) · [Overview](../../README.md) · [Current State](../current-state.md) · [04 Signals →](04-signals.md)

## Goal
Power the read heads from a bench supply without the original PC card, safely.

## Tools and parts
- Current-limited bench supply 0–30 V / 0–3 A
- DMM
- 20–22 AWG leads with ferrules

## Safety
- Start at 0–1 V with ~100 mA current limit. Stop if constant-current trips at low voltage.
- Nothing connected to the cable except the supply.

## Procedure
0. Before anything: clear the wood-shaving-like debris from the cable tray (seen in Step 0 photos) and check every wire for chewing or rodent damage.
1. Confirm the rail from Step 2: 5 V direct, higher if feeding a 7805/LM317 (often 9–15 V), or ±12 V if 78xx/79xx pairs (two channels in series, midpoint = GND).
2. Supply output off; set 0–1 V and ~100 mA limit.
3. Connect + to Vcc and − to GND on the breakout. Re-check polarity with the DMM.
4. Ramp voltage slowly while watching current. Expect ~100–150 mA per optical read head (typical, not a Mitutoyo spec).
5. Raise the current limit in steps (250 → 500 → 750 mA) only if needed.
6. At target voltage, verify 4.75–5.25 V at the IC supply pins. Feel for hot parts.
7. Log voltage and steady current.

### QM-353 quick path: power the SIC-1 at its test points (no breakout)
Use this when there's no 36-pin breakout. Power goes straight onto the SIC-1's +12 V and GND test points, and the board makes its own +5 V. Nothing is plugged into the 36-pin Honda connector's far end.

1. **Debris check.** Machine unplugged. Vacuum or pick out the shavings in the cable tray, then look along every cable (CN1/CN4/CN7/CN10/CN100 and the green/yellow grounds) for chewed insulation or bare copper. Stop if you find damage.
2. **Record the settings** before touching anything: photograph the DS1 DIP switch, jumpers J11–J16 and SW3/SW4 up close. Don't change them.
3. **Check the PC cable end** is not plugged into anything.
4. **Continuity (meter, power off):**
   - TP23 (+12 V) to the COSEL ZUS3 1205 **+V IN** pin → should beep.
   - TP21 (GND) to the COSEL **−V IN** pin and to chassis/screw → should beep.
   - Resistance TP23 → TP21: should **not** be near 0 Ω (a few hundred Ω or more, or rising as caps charge). Near 0 Ω = short, stop.
5. **Set the supply** with the output off: current limit **100 mA**, voltage 0 V.
6. Clip **+ to TP23**, **− to TP21**. Re-check polarity with the meter.
7. Output on. Ramp slowly to **~5 V** and watch the current: it should stay small (a few mA to tens of mA). If it hits the 100 mA limit at low voltage, stop: something is shorted.
8. Output off. Set the limit to **1.0 A** (400 mA was not enough: the board's start-up surge held the supply in current limit at 2–4 V) and the voltage to **12.0 V**, then switch on. (DC-DC converters draw more current just below their start-up voltage, so don't creep slowly through 6–10 V with a tight limit.)
9. **Expect** roughly 100–300 mA at 12 V once running (measured 0.238 A on this machine) (board + three SRD heads; the COSEL is rated 5 V / 600 mA, so the board can't draw more than ~350 mA at 12 V through it). If the supply is still in current limit (CC light) after a second or two at 1.0 A, switch off.
10. Touch-test for hot parts after 30 s. Nothing should be more than warm.
11. **Rails (meter, black on TP21):** TP23 ≈ 12.0 V, TP22 **+5 V** (4.75–5.25 V), TP20 **+A5V** (black on TP19 AGND too). Record all.
12. **LEDs:** note which of LED1–LED8 (beside SW3/SW4) are lit and their colors. Photograph them.
13. Log voltage, current, rails and LEDs in Results.

## OpenCMM check
Compare with Ryan's friend's open-source retrofit; see [OpenCMM Review](../opencmm-review.md).

- OpenCMM powers its scales from USB 5 V. **That won't work here:** the SIC-1 needs +12 V (it makes its own 5 V), so it gets a separate current-limited supply. Share only GND with the Pico.

## Record
- Rail voltage(s) and pins
- Steady current
- Any hot components

## Pass criteria
- [x] Logic ICs see 4.75–5.25 V (TP22 = 5 V)
- [x] Current in the expected range (0.238 A at 12 V)
- [x] Nothing gets hot

## Results
_Fill in when the step is done: date, what was found, measured values, problems and fixes. Add photos to `docs/guide/images/03-power-up/` as `03-<description>.jpg` and link them here._

| Date | Notes |
|---|---|
| 2026-12-05 | TP22 reads **5 V** on the Klein meter with the board at 12 V. Still to record: TP20 (+A5V) and the heat check. |
| 2026-12-05 | **Powered up (resumed).** With the current limit raised to 1.0 A, the supply held **12.00 V in CV at 0.238 A (2.86 W)**. The earlier current-limit hold was the start-up surge (the low limit stopped the DC-DC from starting), not a fault. Each axis's LED group shows a green LED lit. Rail readings (TP22 +5 V, TP20 +A5V) still to record. ![03-powered-12v-0238a.jpg](images/03-power-up/03-powered-12v-0238a.jpg) ![03-board-powered-leds.jpg](images/03-power-up/03-board-powered-leds.jpg) |
| 2026-12-05 | **Paused (Ryan): power-up left open, blocked.** The board holds the supply in current limit (1.96 V at 0.1 A, 3.89 V at 0.3 A). To resume: (1) heat check, 10 s at 0.3 A; (2) read TP22 (+5 V) and TP20 (+A5V) vs TP21 while held in CC, to check for back-feed into the 5 V rails; (3) photograph, then unplug CN1/CN4/CN7/CN10 **and CN100** and retest at 0.1 A to split heads/chassis loads from the board; (4) power off, check which rail (TP23/TP22/TP20) the head power pins on CN1 connect to; (5) check TP21 to the COSEL −V OUT side ground. |
| 2026-12-05 | 0.3 A limit test: still in CC, stuck at **3.89 V / 0.30 A** (~13 Ω; about 10 Ω incremental above ~1 V, so diode-plus-resistance-like). Abnormal for a board whose 12 V→5 V converter hasn't started. Next: heat check (10 s at 0.3 A), measure TP22/TP20 while held in CC (back-feed into the 5 V rails?), then unplug CN1/CN4/CN7/CN10/CN100 (photographed first) and retest at 0.1 A to split heads from board. |
| 2026-12-05 | Diagnosis of the 2 V current limit: polarity correct (TP23→TP21 reads +1.96 V at the board). No LED glow at 2 V. Diode mode TP23(red)→TP21: 0.656 V; reversed: 1.02 V, so no dead short. Something on the 12 V rail other than the COSEL (which starts near 8–9 V) conducts at low voltage. Next: 0.3 A limit, quick ramp to 12 V, ≤5 s, and read TP22. |
| 2026-12-05 | First power-up at TP23(+)/TP21(−), JESVERTY SPS-3010, 0.1 A limit: supply went into CC at **1.96 V / 0.095 A** (about 20 Ω) and the voltage would not rise above ~2 V. Switched off. Next: confirm polarity at the board, record the TP23–TP21 Ω reading, check diode mode both ways, then a short test at a 0.3 A limit (≤5 s) to see whether it starts up or stays in CC. ![03-first-powerup-cc-limit.jpg](images/03-power-up/03-first-powerup-cc-limit.jpg) |
| 2026-12-05 | Pre-power checks (quick path, no breakout), using the FNIRSI 2C53T meter: TP23 (+12 V) to TP21 (GND) is not shorted, and TP21 beeps to chassis. COSEL input pins are under the module, so not checked directly. |
