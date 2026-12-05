# Step 2 — Unpowered board inspection and pinout map

**Status:** 🟨 in progress · **Time:** 3–5 h · **Cost:** $25–40 (breakout)

[← Guide index](README.md)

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
5. Fill in `hardware/pinout.md` (mark unknowns `?`) and the Board ICs table.

### QM-353 quick path: map from the board side (no breakout)
Power off. Meter on continuity. The 36-pin Honda connector's pins are reachable from the solder side or by touching the contacts inside the shell with a fine probe.

1. Find **pin 1** on the Honda connector (a triangle or "1" on the shell or silkscreen; CN2 is printed next to it). Number the pins along each row as printed on the shell. Write the numbering down with a photo before you start.
2. **GND pins:** TP21 → each connector pin. Mark every pin that beeps.
3. **+12 V pin(s):** TP23 → each connector pin. This is where the board was originally powered from the PC.
4. **+5 V:** TP22 → each pin (usually none).
5. **Signal pins:** for each 26C31 chip (U17, U18, U19), touch the output pins **2, 3, 5, 6, 10, 11, 13, 14** and find which connector pin each one reaches (through the FL filter arrays it's still continuity). Output pairs (+/−): 2/3 = driver 1, 6/5 = driver 2, 10/11 = driver 3, 14/13 = driver 4. Pin 16 = Vcc (5 V), pin 8 = GND.
6. Any connector pin left over: check it against CN10 (probe, TF) and CN100.
7. Fill in the Pinout Log as you go: pin, net (e.g. "U17 pin 2"), suspected function. Which channel is X/Y/Z gets confirmed later with the scope.

## OpenCMM check
Compare with Ryan's friend's open-source retrofit; see [OpenCMM Review](../opencmm-review.md).

- Map the pins with OpenCMM's inputs in mind: **A and B for each axis plus the probe** are all it needs (Pico GP2/3 = X, GP6/7 = Y, GP10/11 = Z, GP14 = probe). Find both the + and − line of each RS-422 pair: we'll use AM26C32 receivers rather than OpenCMM's single-ended A+/B+ wiring.
- Note whether a Z (index/reference) line exists. OpenCMM ignores reference marks, but we'll want them for homing and any error map.
- Find how the probe (CN10, TF) reaches the cable, and whether it's a plain contact or driven by a 26C31. OpenCMM expects a normally closed contact to GND.

## Record
- Every IC part number near the connectors
- Pin → net map in `hardware/pinout.md`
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
| 2026-12-05 | From the Step 0 photos: the three chips beside the PC cable connector (U17, U18, U19, behind filters FL28–FL36) are **TI 26C31 (AM26C31) RS-422 line drivers**, so the board most likely sends RS-422 differential quadrature to the PC (best case). Three drivers × 4 channels = 12 differential pairs: enough for A/B/Z on 3 axes plus probe/status lines. Still to confirm with continuity (this step) and a scope (Step 4). ![02-line-drivers-26c31.jpg](images/02-pinout/02-line-drivers-26c31.jpg) |
