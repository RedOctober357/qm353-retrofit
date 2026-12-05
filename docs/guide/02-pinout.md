---
tags: [cmm, step]
type: step
step: 2
status: in-progress
updated: 2026-12-05
---
# Step 2 — Unpowered board inspection and pinout map

**Status:** 🟨 in progress · **Time:** 3–5 h · **Cost:** $25–40 (breakout)

[← 01 Mechanical and Air](01-mechanical-air.md) · [Overview](../../README.md) · [Current State](../current-state.md) · [03 Power-Up →](03-power-up.md)

## Goal
Find out what the 36-pin cable carries without powering anything. The ICs near the connector tell you the signal type.

## Tools and parts
- 36-pin half-pitch screw-terminal breakout to mate with the Honda PCS-E36 connector (check fit before buying)
- DMM with continuity beep
- Magnifier, camera

## Safety
- Machine unplugged. Nothing powered.
- ESD care when touching the board.

## Procedure
1. Remove the main board cover and photograph the whole board.
2. Record IC part numbers near the cable connector and the scale connectors:
   - 26LS31 / AM26C31 / 26LS32 → RS-422 differential square wave (best case)
   - Op-amps or interpolator chips near the scale inputs → analog 1 Vpp
   - MCU / UART → serial protocol, not raw quadrature
3. Look for an onboard power source (transformer, inlet, regulators). On the QM-353's SIC-1 board there's no inlet, only a COSEL ZUS3 1205 DC-DC (12 V in → 5 V out), so +12 V most likely comes over the cable.
4. Plug the breakout into the cable. With the DMM on continuity, map each terminal:
   - GND → chassis / copper pour
   - Vcc → line driver Vcc (pin 16 on 26LS31/32) or a regulator input
   - Scale lines → X / Y / Z read-head connectors
   - Probe line → probe connector
5. Fill in [Pinout Log](../../hardware/pinout.md) (mark unknowns `?`) and the Board ICs table.

### QM-353 quick path: map from the board side (no breakout)
Power off. Meter on continuity. The 36-pin Honda connector's pins are reachable from the solder side or by touching the contacts inside the shell with a fine probe.

1. Find **pin 1** on the Honda connector (a triangle or "1" on the shell or silkscreen; CN2 is printed next to it). Number the pins along each row as printed on the shell. Write the numbering down with a photo before you start.
2. **GND pins:** TP21 → each connector pin. Mark every pin that beeps.
3. **+12 V pin(s):** TP23 → each connector pin. This is where the board was originally powered from the PC.
4. **+5 V:** TP22 → each pin (usually none).
5. **Signal pins:** for each 26C31 chip (U17, U18, U19), touch the output pins **2, 3, 5, 6, 10, 11, 13, 14** and find which connector pin each one reaches (through the FL filter arrays it's still continuity). Output pairs (+/−): 2/3 = driver 1, 6/5 = driver 2, 10/11 = driver 3, 14/13 = driver 4. Pin 16 = Vcc (5 V), pin 8 = GND.
6. Any connector pin left over: check it against CN10 (probe, TF) and CN100.
7. Fill in the Pinout Log as you go: pin, net (e.g. "U17 pin 2"), suspected function. Which channel is X/Y/Z gets confirmed later with the scope.

### Probing the original PC cable plug (cover off)
Ryan's photo (2026-12-05) shows the original cable's **Honda PCS-E36FA** with the cover off. It is an **insulation-displacement (IDC) plug**: each wire is pressed into a gold slot, and the tops of those 36 gold contacts are exposed in two rows of 18. You probe on those gold contacts. Tools: Klein MM450 (continuity and DC volts), FNIRSI 2C53T (one probe is enough), SPS-3010 bench supply.

![02-cable-plug-open.jpg](images/02-pinout/02-cable-plug-open.jpg)

**Before you start**
1. **Fine tips.** The contacts are 1.27 mm apart. Use needle tips, or tape a sewing pin to the meter probe. Never let a tip bridge two contacts when powered. A short between a 26C31 output and GND or 12 V can kill that driver.
2. **Number the pins.** Look for tiny molded numbers at the ends of the black insulator (Honda marks 1, 18, 19, 36). If there are none, call the row nearest the cable the bottom row, and number the top row 1–18 left to right and the bottom row 19–36 left to right, with the plug held as in the photo. Write that down and take a photo so the numbering never changes.
3. **Log the wires.** For every contact, write whether it has a wire and its color and any stripe or dot marks (this cable uses pastel colors with printed marks; pairs share a color). Put it in the cable plug table in [Pinout Log](../../hardware/pinout.md).

**A. Power off: map with continuity (does most of the work)**
Plug the cable into the SIC-1 (cover still off). Board unpowered. Meter on continuity (beep).
1. **GND:** one lead on **TP21**, touch every populated contact. Mark each beep as GND.
2. **+12 V in:** one lead on **TP23**, touch every contact. Mark beeps as +12 V.
3. **+5 V:** **TP22** to every contact (expect none).
4. **Signals:** for each line-driver chip U17, U18, U19 (find pin 1 by the dot or notch), put one lead on chip pin **2, 3, 5, 6, 10, 11, 13, 14** in turn and find the contact that beeps. Pins **2, 6, 10, 14 are the + outputs** and **3, 5, 11, 13 are the − outputs**. Pairs: 2/3, 6/5, 10/11, 14/13. The board's small filter parts sit in between, so if there's no beep, try the meter's resistance range (a few ohms to ~100 Ω still counts).
5. Anything left: check it against the CN10 (TF, probe) connector pins.

**B. Power on: name the axes (scope)**
1. Supply set to **12.00 V, 1.0 A limit**, on TP23 (+) and TP21 (−) as in Step 3. Check 12 V and ~0.24 A.
2. Scope ground clip on a GND contact (or TP21). DC coupling, 2 V/div, 1 ms/div, trigger on rising edge at ~1.5 V.
3. Touch one + contact from each driver pair. Move **X** by hand slowly: a contact that shows a square wave (0 to ~4 V) while X moves and stops when X stops is an X line. Repeat for Y and Z. Each axis should give two pairs (A and B). A pair that only blips once in the travel is that axis's **reference mark**.
4. **+ vs −:** if the continuity map in A worked, it already tells you. Otherwise: stop the axis, read both contacts of a pair with the MM450 (DC volts to GND). One is high (~3–4 V), the other low (~0–0.5 V); nudge the axis until they swap. Either one can be called +; if it's the wrong one, the count just runs backwards and you swap the wires.
5. **A vs B:** with one probe you can't see the phase, and you don't need to. Wire them, and if the axis counts backwards, swap A and B.

**C. Probe line**
With power on, put the scope (or the meter on DC volts) on each contact not yet named, and deflect the stylus by hand. The probe line changes level while the stylus is deflected and returns when it reseats. If no contact on the 36-pin plug changes, the probe isn't passed through and goes straight to the Pico from CN10 (see Step 5).

Fill in every row before moving on. That table is all Step 5 needs to wire the receivers.

## OpenCMM check
Compare with Ryan's friend's open-source retrofit; see [OpenCMM Review](../opencmm-review.md).

- Map the pins with OpenCMM's inputs in mind: **A and B for each axis plus the probe** are all it needs (Pico GP2/3 = X, GP6/7 = Y, GP10/11 = Z, GP14 = probe). Find both the + and − line of each RS-422 pair: we'll use AM26C32 receivers rather than OpenCMM's single-ended A+/B+ wiring.
- Note whether a Z (index/reference) line exists. OpenCMM ignores reference marks, but we'll want them for homing and any error map.
- Find how the probe (CN10, TF) reaches the cable, and whether it's a plain contact or driven by a 26C31. OpenCMM expects a normally closed contact to GND.

## Record
- Every IC part number near the connectors
- Pin → net map in [Pinout Log](../../hardware/pinout.md)
- Suspected supply rail(s)

## Pass criteria
- [ ] Vcc and GND pins identified
- [ ] A/B (and Z) lines found for each axis
- [ ] Probe line found
- [x] Signal type hypothesis from the ICs (RS-422, 26C31 drivers)

## Results
_Fill in when the step is done: date, what was found, measured values, problems and fixes. Add photos to `docs/guide/images/02-pinout/` as `02-<description>.jpg` and link them here._

| Date | Notes |
|---|---|
| 2026-12-05 | Original PC cable plug opened (photo above): Honda **PCS-E36FA, IDC type** (not solder cups), two rows of 18 with most contacts populated, shielded cable with the braid clamped to the shell. Added the cable probing procedure above. Mapping not done yet. |
| 2026-12-05 | From the Step 0 photos: the three chips beside the PC cable connector (U17, U18, U19, behind filters FL28–FL36) are **TI 26C31 (AM26C31) RS-422 line drivers**, so the board most likely sends RS-422 differential quadrature to the PC (best case). Three drivers × 4 channels = 12 differential pairs: enough for A/B/Z on 3 axes plus probe/status lines. Still to confirm with continuity (this step) and a scope (Step 4). ![02-line-drivers-26c31.jpg](images/02-pinout/02-line-drivers-26c31.jpg) |
