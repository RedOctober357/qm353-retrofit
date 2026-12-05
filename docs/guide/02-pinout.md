# Step 2 — Unpowered board inspection and pinout map

**Status:** ⬜ not started · **Time:** 3–5 h · **Cost:** $25–40 (breakout)

[← Guide index](README.md)

## Goal
Find out what the 50-pin cable carries without powering anything. The ICs near the connector tell you the signal type.

## Tools and parts
- 50-pin Centronics (SCSI-1) screw-terminal breakout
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
3. Look for an onboard power source (transformer, inlet, regulators). None found so far → power likely comes over the cable.
4. Plug the breakout into the cable. With the DMM on continuity, map each terminal:
   - GND → chassis / copper pour
   - Vcc → line driver Vcc (pin 16 on 26LS31/32) or a regulator input
   - Scale lines → X / Y / Z read-head connectors
   - Probe line → probe connector
5. Fill in `hardware/pinout.md` (mark unknowns `?`) and the Board ICs table.

## Record
- Every IC part number near the connectors
- Pin → net map in `hardware/pinout.md`
- Suspected supply rail(s)

## Pass criteria
- [ ] Vcc and GND pins identified
- [ ] A/B (and Z) lines found for each axis
- [ ] Probe line found
- [ ] Signal type hypothesis from the ICs

## Results
_Fill in when the step is done: date, what was found, measured values, problems and fixes. Add photos to `docs/guide/images/02-pinout/` as `02-<description>.jpg` and link them here._

| Date | Notes |
|---|---|
| | |
