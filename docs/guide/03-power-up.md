# Step 3 — Controlled power-up

**Status:** ⬜ not started · **Time:** 1 h · **Cost:** $60–100 (bench supply)

[← Guide index](README.md)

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

## OpenCMM check
Compare with Ryan's friend's open-source retrofit; see [OpenCMM Review](../opencmm-review.md).

- OpenCMM powers its scales from USB 5 V. **That won't work here:** the SIC-1 needs +12 V (it makes its own 5 V), so it gets a separate current-limited supply. Share only GND with the Pico.

## Record
- Rail voltage(s) and pins
- Steady current
- Any hot components

## Pass criteria
- [ ] Logic ICs see 4.75–5.25 V
- [ ] Current in the expected range
- [ ] Nothing gets hot

## Results
_Fill in when the step is done: date, what was found, measured values, problems and fixes. Add photos to `docs/guide/images/03-power-up/` as `03-<description>.jpg` and link them here._

| Date | Notes |
|---|---|
| | |
