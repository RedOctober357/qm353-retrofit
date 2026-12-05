# Step 4 — Signal characterization

**Status:** ⬜ not started · **Time:** 2–4 h · **Cost:** $100–500 (scope) + $15 (logic analyzer)

[← Guide index](README.md)

**Read first:** [Scale Interface Options](../scale-interface-options.md) and [OpenCMM Review](../opencmm-review.md). This step decides whether a Pico can read the scales directly (as OpenCMM does with digital scales) or must read the SIC-1's RS-422 output.

## Goal
Confirm the scale signal type, resolution and probe trigger. This decides DIY vs buy.

## Tools and parts
- Oscilloscope 2–4 ch, 20 MHz+
- USB logic analyzer (8 ch, 24 MHz) + PulseView
- Gauge block or known reference length

## Safety
- Air on before moving any axis.
- Bench supply output is floating: clip the scope ground to the GND terminal only (scope ground = earth).

## Procedure
1. Scope CH1 on X A+, CH2 on X A−. Move X slowly. Record waveform shape (square/sine), levels, single-ended vs differential (math CH1 − CH2), A/B phase and direction.
2. **Scale heads vs board output.** With the SIC-1 powered, scope the X head's own signals on test points TP4/TP5 and on the CN1 pins (find the power pins first in Step 2). Sine waves = analog heads (a Pico needs an interpolator front end to replace the SIC-1); square waves = digital heads (a Pico 2 + receivers can replace the SIC-1, as in OpenCMM). Also measure the head supply voltage and current on CN1.
3. Find the Z (index/reference) pulse.
4. Repeat for Y and Z axes.
5. Probe line: deflect the stylus; record trigger edge, levels, and any chatter on trigger and reseat.
6. Connect the logic analyzer to all A/B lines + probe. Use PulseView's quadrature decoder to check direction and count continuity.
7. Resolution: move a known distance; decoded counts (4×) ÷ distance = counts/mm. Expect ~0.5 µm/count — confirm with Mitutoyo's answer from Step 0.
8. Save scope screenshots to `docs/guide/images/04-signals/` and captures to `logs/`.

## OpenCMM check
Compare with Ryan's friend's open-source retrofit; see [OpenCMM Review](../opencmm-review.md).

- Confirm the counts per mm against OpenCMM's 0.0005 mm/count (4× decoding). If it differs, the machine package and firmware scale must change.
- Check the A/B edge rate at the fastest hand move. OpenCMM's PIO decoder samples continuously, so it has plenty of margin, but record the number.
- Record the probe signal's idle level and trigger edge, so it can be matched to OpenCMM's probe input (idle closed, trigger = open).

## Record
- Signal type per axis (TTL / RS-422 / 1 Vpp / serial)
- Counts per mm per axis
- Probe trigger polarity and level
- Screenshots

## Pass criteria
- [ ] **Decision gate, signal half:** quadrature (TTL or RS-422) on all 3 axes and a readable probe trigger → continue to Step 5. Analog 1 Vpp → price an interpolator vs the $5k retrofit. Serial/proprietary → buy CMM-Manager or the original card.

## Results
_Fill in when the step is done: date, what was found, measured values, problems and fixes. Add photos to `docs/guide/images/04-signals/` as `04-<description>.jpg` and link them here._

| Date | Notes |
|---|---|
| | |
