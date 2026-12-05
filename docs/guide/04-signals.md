---
tags: [cmm, step]
type: step
step: 4
status: done
updated: 2026-12-05
---
# Step 4 — Signal characterization

**Status:** ✅ done · **Time:** 2–4 h · **Cost:** $100–500 (scope) + $15 (logic analyzer)

[← 03 Power-Up](03-power-up.md) · [Overview](../../README.md) · [Current State](../current-state.md) · [05 Counter and DRO →](05-counter-dro.md)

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
0. **Map test points to axes first:** CH1 on TP11, then TP17 (TP5 is X); move Y only, then Z only, and note which axis makes each one swing.
1. Scope CH1 on X A+, CH2 on X A−. Move X slowly. Record waveform shape (square/sine), levels, single-ended vs differential (math CH1 − CH2), A/B phase and direction.
2. **Scale heads vs board output.** With the SIC-1 powered, scope a head's own signals on its A/B test points (TP4/TP5 = X; TP10/TP11 and TP16/TP17 = Y/Z, not yet mapped) and on the CN1/CN4/CN7 pins (find the power pins first in Step 2). Sine waves = analog heads (a Pico needs an interpolator front end to replace the SIC-1); square waves = digital heads (a Pico 2 + receivers can replace the SIC-1, as in OpenCMM). Also measure the head supply voltage and current on CN1.
3. Find the Z (index/reference) pulse.
4. Repeat for Y and Z axes.
5. Probe line: deflect the stylus; record trigger edge, levels, and any chatter on trigger and reseat.
6. Connect the logic analyzer to all A/B lines + probe. Use PulseView's quadrature decoder to check direction and count continuity.
7. Resolution: move a known distance; decoded counts (4×) ÷ distance = counts/mm. Expect ~0.5 µm/count — confirm with Mitutoyo's answer from Step 0.
8. Save scope screenshots to `docs/guide/images/04-signals/` and captures to `logs/`.

### QM-353 quick scope check (2-channel handheld, no breakout)
For a 2-channel battery scope such as the FNIRSI 2C53T. The SIC-1 is powered as in Step 3's quick path.

**Air must be on before any axis moves.** If there's no filtered air yet, do only step 4 below (static levels) and stop.

1. **Scope setup:** probes on ×10 (and the scope set to ×10), **DC** coupling, auto trigger, rising edge on CH1. **Prove it first on TP22**: it must show a flat line at 5 V. Then for the A/B test points use 500 mV/div and a **fast timebase (5–10 ms/div, down to 1–2 ms/div for brisk moves)** while moving the axis steadily in one direction, and press **RUN/STOP** to freeze the trace (or use Normal/Single trigger at ~2.5 V). A slow timebase (100+ ms/div) aliases: steady motion looks flat and only stops or taps show waves. Expected frequency = speed ÷ grating pitch (e.g. 5 mm/s on 20 µm ≈ 250 Hz). Both ground clips on **TP21 (GND)**. Keep the scope on battery, not on its USB charger.
2. **CH1 → TP5 (A), CH2 → TP4 (B).** These are **X's** A/B test points (TP5 confirmed as X on 2026-12-05). TP10/11 and TP16/17 are Y and Z in some order: map them by moving one axis at a time.
3. With air on, **creep that axis slowly by hand** (fine feed if it has one).
4. **Static first:** with the axis still, note each channel's DC level. Then move a little and see if it changes.
5. **Read the waveform:**
   - **Sine:** smooth, rounded waves sitting on a DC offset (often ~2.5 V, about 0.5–1 Vpp), A and B 90° apart. → **analog heads**: the SIC-1 is interpolating.
   - **Square:** sharp 0 → 5 V (or 0 → 3.3 V) steps, A and B a quarter period apart. → digital heads.
   - The frequency should rise as you move faster, and the A/B order should flip when you reverse.
6. Repeat on the other axes: **TP10/TP11** and **TP16/TP17** (B/A). Note which axis each pair belongs to.
7. **Raw head wires (optional, careful):** at CN1 (X), back-probe one wire at a time with a sharp probe tip; don't bridge pins. First measure each pin's DC level with the meter and mark which are +5 V and GND. Then scope the others while creeping X.
8. **Record:** for each axis, the test-point pair, shape (sine/square), amplitude, DC offset, A/B phase and direction. Photograph or save a screenshot of each. Note the axis speed if you can.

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
| 2026-12-05 | **Correction (Ryan):** the TP5 captures above were taken while moving the **Y axis**, not X. The test-point-to-axis mapping (TP4/5, TP10/11, TP16/17) is **unconfirmed**. Next session, first move one axis at a time with the probe on TP5, TP11 and TP17 to map them. |
| 2026-12-05 | TP5, axis unlocked and moving (1 V/div, 5 ms/div, frozen): a **smooth, rounded excursion of ~840 mVpp** around the ~2.5 V rest level, with no square edges. **Strong evidence the heads are analog sin/cos** (a full clean sine period still to capture). **Next session:** TP4 on CH2 for the 90° quadrature partner, then Y and Z test points (TP10/11, TP16/17). ![04-scope-tp5-moving-5ms.jpg](images/04-signals/04-scope-tp5-moving-5ms.jpg) |
| 2026-12-05 | TP5 at rest, axis lock still screwed down (1 V/div, 1 ms/div, frozen with RUN/STOP): flat line at about 2–2.5 V DC with ~150 mVpp noise. This is the rest level, consistent with an analog sin/cos offset. **Next session:** unlock the axis, 500 mV–1 V/div at **5–10 ms/div**, and freeze with RUN/STOP during brisk steady motion, or set the trigger to Normal/Single at ~2.5 V on a rising edge so it catches the wave. Then CH2 on TP4 for the 90° shift, then the other axes. ![04-scope-tp5-rest-level.jpg](images/04-signals/04-scope-tp5-rest-level.jpg) |
| 2026-12-05 | TP5 while Ryan screwed down the axis lock (1 V/div, 200 ms/div, DC): ~1.68 Vpp oscillation around ~2 V (17 Hz on screen). The small carriage movement from tightening the lock shows up as signal, which supports a real scale signal, likely analog. ![04-scope-tp5-axis-lock.jpg](images/04-signals/04-scope-tp5-axis-lock.jpg) |
| 2026-12-05 | TP5 follow-up (Ryan): during **steady motion the trace is relatively flat**; big waves appear only when coming to a stop or when tapped. Most likely **aliasing** at 200 ms/div: the scope samples too slowly to show the real signal at normal speed (e.g. 5 mm/s on a ~20 µm grating ≈ 250 Hz), so only very slow motion (stopping, taps) shows up. This fits a real scale signal, not a loose connection. **Next session:** TP5 at **1–2 ms/div**, 500 mV/div, DC, steady one-way motion, press **RUN/STOP** to freeze a clean sine; then CH2 on TP4 for the 90° shift; then the other axes. |
| 2026-12-05 | **TP5, likely analog (not yet confirmed).** With the 2C53T working (CH1, ×10, DC, 500 mV/div, 200 ms/div), TP5 showed sine-like waves, **~1.58 Vpp on a ~2 V offset** (7 Hz on screen). Ryan: the results seem random, and tapping the CMM makes the trace jump. That could be real micro-motion of the air-bearing carriage (a few µm is a visible part of a grating period) or a loose probe/ground. **Next test:** (1) everything still: the trace should be flat; (2) tap the probe cable vs tap the granite: a jump only on the cable = connection problem, a jump on the granite = real motion; (3) slow, steady, one-direction motion should give an even, constant-amplitude sine. Then CH2 on TP4 for the 90° shift. ![04-scope-sine-ab.jpg](images/04-signals/04-scope-sine-ab.jpg) |
| 2026-12-05 | First scope attempt (FNIRSI 2C53T), board powered at 12 V: flat 0 V on TP5/TP4 **and also on TP22**, which the meter reads as 5 V. So the scope setup or probe contact was wrong (possibly the probe in CH2 while viewing CH1, AC coupling, or the tip not touching), not the signals. **Analog vs digital is still open.** Next time: first prove the scope on TP22 (must show a flat 5 V line), then TP5/TP4, TP10/11, TP16/17 at DC, 100–500 mV/div, 100 ms/div while creeping each axis. Alternative: meter on DC V at TP5 while creeping X very slowly; a reading that swings smoothly up and down means sine (analog), one that jumps between ~0 and ~5 V means digital. |
