# Step 2 — Unpowered board inspection and pinout map

**Status:** 🟨 in progress · **Time:** 3–5 h · **Cost:** $25–40 (breakout)

[← Guide index](README.md)

## Goal
Find out what the 50-pin cable carries without powering anything. The ICs near the connector tell you the signal type.

## Tools and parts
- 50-pin SCSI screw-terminal breakout that matches the port on the case (high-density/half-pitch vs Centronics: check before buying)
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
